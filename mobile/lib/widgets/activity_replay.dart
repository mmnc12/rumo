import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import '../models/activity_track.dart';

/// [Sessão 61/62] TileProvider personalizado para Esri World Imagery.
///
/// O Esri, em áreas sem dados de alta resolução, retorna HTTP 200 com um
/// JPEG cinza de 2521 bytes ("Map data not yet available"). O flutter_map
/// trata isso como tile válido e renderiza o cinza. `maxNativeZoom` não
/// resolve porque o servidor não retorna erro.
///
/// Este provider detecta o placeholder pelo tamanho (2521 bytes) e faz
/// fallback para o tile ancestral do nível superior: busca o ancestral,
/// recorta o quadrante correspondente e amplia para 256x256.
class _EsriFallbackTileProvider extends TileProvider {
  _EsriFallbackTileProvider();

  static const int _placeholderBytes = 2521;
  static const int _maxFallbackLevels = 8;
  static const int _ancestorCacheMax = 64;

  final Map<String, Uint8List?> _ancestorCache = {};
  final List<String> _ancestorCacheOrder = [];

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) {
    return _EsriFallbackImageProvider(
      coordinates: coordinates,
      options: options,
      cache: _ancestorCache,
      cacheOrder: _ancestorCacheOrder,
    );
  }
}

class _EsriFallbackImageProvider
    extends ImageProvider<_EsriFallbackImageProvider> {
  _EsriFallbackImageProvider({
    required this.coordinates,
    required this.options,
    required this.cache,
    required this.cacheOrder,
  });

  final TileCoordinates coordinates;
  final TileLayer options;
  final Map<String, Uint8List?> cache;
  final List<String> cacheOrder;

  @override
  Future<_EsriFallbackImageProvider> obtainKey(
      ImageConfiguration configuration) {
    return SynchronousFuture<_EsriFallbackImageProvider>(this);
  }

  @override
  ImageStreamCompleter loadImage(
    _EsriFallbackImageProvider key,
    ImageDecoderCallback decode,
  ) {
    return MultiFrameImageStreamCompleter(
      codec: _loadAsync(decode),
      scale: 1.0,
    );
  }

  Future<ui.Codec> _loadAsync(ImageDecoderCallback decode) async {
    final httpClient = http.Client();
    try {
      // 1. Buscar o tile atual.
      final currentUrl = _buildUrl(coordinates.z, coordinates.x, coordinates.y);
      final currentBytes = await _fetchBytes(httpClient, currentUrl);

      // 2. Se não for placeholder, usar diretamente.
      if (currentBytes != null && !_isPlaceholder(currentBytes)) {
        final buffer = await ui.ImmutableBuffer.fromUint8List(currentBytes);
        return await decode(buffer);
      }

      // 3. É placeholder ou falhou: buscar ancestral e recortar.
      final fallbackBytes = await _findAncestorBytes(httpClient);
      if (fallbackBytes != null) {
        final buffer = await ui.ImmutableBuffer.fromUint8List(fallbackBytes);
        return await decode(buffer);
      }

      // 4. Nenhum ancestral com dados: retornar tile vazio (transparente).
      final buffer = await ui.ImmutableBuffer.fromUint8List(_transparentPng);
      return await decode(buffer);
    } finally {
      httpClient.close();
    }
  }

  Future<Uint8List?> _findAncestorBytes(http.Client client) async {
    int z = coordinates.z;
    int x = coordinates.x;
    int y = coordinates.y;

    for (int level = 1;
        level <= _EsriFallbackTileProvider._maxFallbackLevels;
        level++) {
      z -= 1;
      x = x ~/ 2;
      y = y ~/ 2;
      if (z < 0) break;

      final cacheKey = '$z/$x/$y';
      if (cache.containsKey(cacheKey)) {
        final cached = cache[cacheKey];
        if (cached != null) {
          return await _cropAndScale(
              cached, coordinates.x, coordinates.y, level);
        }
        continue;
      }

      final url = _buildUrl(z, x, y);
      final bytes = await _fetchBytes(client, url);
      if (bytes != null && !_isPlaceholder(bytes)) {
        cache[cacheKey] = bytes;
        cacheOrder.add(cacheKey);
        if (cacheOrder.length >
            _EsriFallbackTileProvider._ancestorCacheMax) {
          final oldest = cacheOrder.removeAt(0);
          cache.remove(oldest);
        }
        return await _cropAndScale(
            bytes, coordinates.x, coordinates.y, level);
      }
      cache[cacheKey] = null;
    }
    return null;
  }

  /// Recorta a sub-região correspondente do tile ancestral e amplia para
  /// 256x256. O tile filho `(targetX, targetY)` no nível `z` corresponde ao
  /// quadrante `(targetX % 2^level, targetY % 2^level)` do ancestral em
  /// `z - level`, cujo tamanho é `256 / 2^level`.
  Future<Uint8List> _cropAndScale(
    Uint8List ancestorBytes,
    int targetX,
    int targetY,
    int level,
  ) async {
    final buffer = await ui.ImmutableBuffer.fromUint8List(ancestorBytes);
    final descriptor = await ui.ImageDescriptor.encoded(buffer);
    final codec = await descriptor.instantiateCodec();
    final frame = await codec.getNextFrame();
    final ui.Image ancestor = frame.image;

    final int tilesPerSide = 1 << level; // 2^level
    final double qSize = 256.0 / tilesPerSide;
    final int qx = targetX % tilesPerSide;
    final int qy = targetY % tilesPerSide;
    final double srcX = qx * qSize;
    final double srcY = qy * qSize;

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final dstRect = const Rect.fromLTWH(0, 0, 256, 256);
    final srcRect = Rect.fromLTWH(srcX, srcY, qSize, qSize);
    final paint = Paint()..filterQuality = FilterQuality.medium;
    canvas.drawImageRect(ancestor, srcRect, dstRect, paint);
    final picture = recorder.endRecording();
    final ui.Image cropped = await picture.toImage(256, 256);
    final byteData = await cropped.toByteData(format: ui.ImageByteFormat.png);

    ancestor.dispose();
    cropped.dispose();
    picture.dispose();

    if (byteData == null) {
      return ancestorBytes;
    }
    return byteData.buffer.asUint8List();
  }

  String _buildUrl(int z, int x, int y) {
    return options.urlTemplate!
        .replaceAll('{z}', '$z')
        .replaceAll('{x}', '$x')
        .replaceAll('{y}', '$y');
  }

  Future<Uint8List?> _fetchBytes(http.Client client, String url) async {
    try {
      final response = await client.get(Uri.parse(url));
      if (response.statusCode == 200) return response.bodyBytes;
      return null;
    } catch (_) {
      return null;
    }
  }

  bool _isPlaceholder(Uint8List bytes) {
    return bytes.length == _EsriFallbackTileProvider._placeholderBytes;
  }

  static final Uint8List _transparentPng = Uint8List.fromList([
    0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A,
    0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52,
    0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
    0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4,
    0x89, 0x00, 0x00, 0x00, 0x0A, 0x49, 0x44, 0x41,
    0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
    0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00,
    0x00, 0x00, 0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE,
    0x42, 0x60, 0x82,
  ]);
}

/// Replay animado do percurso (estilo Flyby/Relive).
class ActivityReplay extends StatefulWidget {
  const ActivityReplay({
    super.key,
    required this.track,
    this.totalDuration,
    this.height = 280,
    this.borderRadius = 12,
    this.paceLabel,
    this.avgSpeedMps,
  });

  final ActivityTrack track;
  final Duration? totalDuration;
  final double height;
  final double borderRadius;
  final String? paceLabel;
  final double? avgSpeedMps;

  @override
  State<ActivityReplay> createState() => _ActivityReplayState();
}

class _ActivityReplayState extends State<ActivityReplay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<double> _cumulativeDistances;
  late final double _totalDistanceM;

  final _EsriFallbackTileProvider _esriTileProvider =
      _EsriFallbackTileProvider();

  static const List<double> _speedOptions = [1, 2, 10, 60];
  double _speed = 1;
  bool _isPlaying = false;
  bool _satellite = false;

  static const Duration _baseDuration = Duration(seconds: 10);
  static const String _osmUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
  static const String _esriUrl =
      'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}';
  static const String _osmAttribution = '© OpenStreetMap contributors';
  static const String _esriAttribution = 'Esri, Maxar, Earthstar Geographics';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _baseDuration)
      ..addStatusListener(_onStatusChanged);
    _computeDistances();
  }

  void _computeDistances() {
    final points = widget.track.points;
    final dist = const Distance();
    final cum = <double>[0];
    double total = 0;
    for (int i = 1; i < points.length; i++) {
      total += dist.as(LengthUnit.Meter, points[i - 1], points[i]);
      cum.add(total);
    }
    _cumulativeDistances = cum;
    _totalDistanceM = total;
  }

  void _onStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) {
      setState(() => _isPlaying = false);
    }
  }

  @override
  void dispose() {
    _controller
      ..removeStatusListener(_onStatusChanged)
      ..dispose();
    super.dispose();
  }

  void _togglePlay() {
    if (_isPlaying) {
      _controller.stop();
      setState(() => _isPlaying = false);
    } else {
      if (_controller.value >= 1.0) _controller.value = 0.0;
      _controller.forward();
      setState(() => _isPlaying = true);
    }
  }

  void _onSpeedChanged(double newSpeed) {
    setState(() {
      _speed = newSpeed;
      _controller.duration = _baseDuration * (1 / newSpeed);
    });
    if (_isPlaying) _controller.forward();
  }

  void _onSliderChanged(double value) {
    _controller.value = value;
    if (_controller.value >= 1.0 && _isPlaying) {
      setState(() => _isPlaying = false);
    }
  }

  void _toggleSatellite() => setState(() => _satellite = !_satellite);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: double.infinity,
      height: widget.height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final progress = _controller.value;
            final snapshot = _buildSnapshot(progress);
            return Stack(
              children: [
                _buildMap(context, snapshot, theme),
                _buildControls(context, theme, progress, snapshot),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildMap(
    BuildContext context,
    _ReplaySnapshot snapshot,
    ThemeData theme,
  ) {
    final bbox = widget.track.bbox;
    return FlutterMap(
      options: MapOptions(
        initialCameraFit: bbox.length >= 4
            ? CameraFit.bounds(
                bounds: LatLngBounds(
                  LatLng(bbox[1], bbox[0]),
                  LatLng(bbox[3], bbox[2]),
                ),
                padding: const EdgeInsets.all(24),
              )
            : null,
        initialCenter: widget.track.points.isNotEmpty
            ? widget.track.points.first
            : const LatLng(0, 0),
        initialZoom: 15,
        maxZoom: 18,
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.none,
        ),
      ),
      children: [
        TileLayer(
          urlTemplate: _satellite ? _esriUrl : _osmUrl,
          userAgentPackageName: 'com.rumo.mobile',
          maxNativeZoom: 19,
          tileProvider: _satellite ? _esriTileProvider : NetworkTileProvider(),
        ),
        PolylineLayer(
          polylines: [
            Polyline(
              points: widget.track.points,
              strokeWidth: 4,
              color: Colors.grey.withValues(alpha: 0.4),
            ),
          ],
        ),
        if (snapshot.traveledPoints.length >= 2)
          PolylineLayer(
            polylines: [
              Polyline(
                points: snapshot.traveledPoints,
                strokeWidth: 5,
                color: theme.colorScheme.primary,
              ),
            ],
          ),
        if (snapshot.currentPoint != null)
          MarkerLayer(
            markers: [
              Marker(
                point: snapshot.currentPoint!,
                width: 22,
                height: 22,
                child: Container(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        RichAttributionWidget(
          alignment: AttributionAlignment.bottomRight,
          showFlutterMapAttribution: false,
          attributions: [
            TextSourceAttribution(
              _satellite ? _esriAttribution : _osmAttribution,
            ),
          ],
        ),
        Positioned(
          top: 8,
          right: 8,
          child: Material(
            color: Colors.black.withValues(alpha: 0.55),
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: IconButton(
              icon: Icon(
                _satellite ? Icons.map_outlined : Icons.satellite_alt,
                color: Colors.white,
              ),
              tooltip: _satellite ? 'Ver mapa (OSM)' : 'Ver satélite (Esri)',
              onPressed: _toggleSatellite,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildControls(
    BuildContext context,
    ThemeData theme,
    double progress,
    _ReplaySnapshot snapshot,
  ) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface.withValues(alpha: 0.92),
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(widget.borderRadius),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                  onPressed: _togglePlay,
                  tooltip: _isPlaying ? 'Pausar' : 'Reproduzir',
                ),
                Expanded(
                  child: Slider(value: progress, onChanged: _onSliderChanged),
                ),
                const SizedBox(width: 8),
                _buildSpeedChips(theme),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildMetric(
                  theme,
                  icon: Icons.timer_outlined,
                  value: _formatElapsed(snapshot),
                ),
                _buildMetric(
                  theme,
                  icon: Icons.speed,
                  value: _formatPaceOrSpeed(),
                ),
                _buildMetric(
                  theme,
                  icon: Icons.straighten,
                  value: _formatDistance(snapshot),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetric(
    ThemeData theme, {
    required IconData icon,
    required String value,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: theme.colorScheme.primary),
        const SizedBox(width: 4),
        Text(value, style: theme.textTheme.bodySmall),
      ],
    );
  }

  Widget _buildSpeedChips(ThemeData theme) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: _speedOptions.map((s) {
        final selected = _speed == s;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: ChoiceChip(
            label: Text('${s.toInt()}×', style: const TextStyle(fontSize: 11)),
            selected: selected,
            onSelected: (_) => _onSpeedChanged(s),
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        );
      }).toList(),
    );
  }

  String _formatElapsed(_ReplaySnapshot snapshot) {
    final total = widget.totalDuration;
    if (total != null && total > Duration.zero) {
      final elapsed = total * snapshot.progress;
      final h = elapsed.inHours;
      final m = elapsed.inMinutes.remainder(60);
      final s = elapsed.inSeconds.remainder(60);
      if (h > 0) return '${h}h ${m.toString().padLeft(2, '0')}min';
      return '${m}min ${s.toString().padLeft(2, '0')}s';
    }
    final speed = widget.avgSpeedMps;
    if (speed != null && speed > 0) {
      final estimatedS = snapshot.traveledM / speed;
      final m = (estimatedS ~/ 60);
      final s = (estimatedS % 60).round();
      return '~${m}min ${s.toString().padLeft(2, '0')}s';
    }
    return '—';
  }

  String _formatPaceOrSpeed() {
    final pace = widget.paceLabel;
    if (pace != null && pace.isNotEmpty) return pace;
    final speed = widget.avgSpeedMps;
    if (speed != null && speed > 0) {
      return '${(speed * 3.6).toStringAsFixed(1)} km/h';
    }
    return '—';
  }

  String _formatDistance(_ReplaySnapshot snapshot) {
    final km = snapshot.traveledM / 1000;
    return '${km.toStringAsFixed(2)} / ${(_totalDistanceM / 1000).toStringAsFixed(2)} km';
  }

  _ReplaySnapshot _buildSnapshot(double t) {
    final points = widget.track.points;
    if (points.isEmpty) {
      return const _ReplaySnapshot(
        progress: 0,
        traveledM: 0,
        currentPoint: null,
        traveledPoints: [],
      );
    }
    if (points.length == 1) {
      return _ReplaySnapshot(
        progress: t,
        traveledM: 0,
        currentPoint: points.first,
        traveledPoints: [points.first],
      );
    }

    final targetDist = _totalDistanceM * t;
    int i = 1;
    while (i < _cumulativeDistances.length &&
        _cumulativeDistances[i] < targetDist) {
      i++;
    }
    if (i >= points.length) {
      return _ReplaySnapshot(
        progress: t,
        traveledM: _totalDistanceM,
        currentPoint: points.last,
        traveledPoints: List<LatLng>.from(points),
      );
    }

    final prevCum = _cumulativeDistances[i - 1];
    final segmentLen = _cumulativeDistances[i] - prevCum;
    final localT = segmentLen > 0
        ? ((targetDist - prevCum) / segmentLen).clamp(0.0, 1.0)
        : 0.0;

    final a = points[i - 1];
    final b = points[i];
    final interp = LatLng(
      a.latitude + (b.latitude - a.latitude) * localT,
      a.longitude + (b.longitude - a.longitude) * localT,
    );

    final traveled = <LatLng>[for (int k = 0; k < i; k++) points[k], interp];

    return _ReplaySnapshot(
      progress: t,
      traveledM: targetDist,
      currentPoint: interp,
      traveledPoints: traveled,
    );
  }
}

class _ReplaySnapshot {
  const _ReplaySnapshot({
    required this.progress,
    required this.traveledM,
    required this.currentPoint,
    required this.traveledPoints,
  });

  final double progress;
  final double traveledM;
  final LatLng? currentPoint;
  final List<LatLng> traveledPoints;
}