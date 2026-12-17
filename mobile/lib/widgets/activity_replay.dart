import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/activity_track.dart';

/// Replay animado do percurso (estilo Flyby/Relive).
///
/// Opção A da Sessão 56: velocidade constante (progresso por distância),
/// sem tocar no backend/contrato. O `ActivityTrack` não tem timestamp por
/// ponto, então a animação percorre a polyline em ritmo uniforme.
///
/// - Mapa FIXO no MVP (sem `MapController`, sem "mapa persegue").
/// - Interpolação manual por distância acumulada (sem `line_animator`).
/// - `totalDuration` opcional: se fornecido e > 0, mostra tempo decorrido
///   real (`totalDuration * progresso`). Se null ou zero, tenta estimar
///   por `avgSpeedMps` (prefixo `~`); se também null, mostra `—`.
/// - [Sessão 57] Toggle OSM ↔ Esri World Imagery (satélite).
///   Esri é gratuito para apps sem receita e <1M tiles/mês; revisar
///   licença antes de monetizar o Rumo.
/// - [Sessão 58] Atribuição completa via `RichAttributionWidget` (um só
///   widget que troca o conteúdo conforme o modo OSM/Esri). Substitui a
///   atribuição mínima da S57 (Text 9px). `showFlutterMapAttribution:
///   false` esconde o crédito padrão ao pacote (não queremos).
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

  /// Raio dos cantos do mapa e do rodapé de controles.
  ///
  /// Padrão 12 (uso inline no detalhe da atividade). Na tela cheia
  /// (Sessão 57), passar `0` para o mapa colar nas bordas.
  final double borderRadius;

  /// Rótulo de pace médio já formatado (ex.: `5:30 /km`).
  /// Vem de `Activity.paceLabel`. Se null, cai para velocidade média.
  final String? paceLabel;

  /// Velocidade média em m/s. Usada (a) como fallback do tempo decorrido
  /// quando `totalDuration` é null/zero e (b) como métrica no rodapé
  /// quando `paceLabel` é null.
  final double? avgSpeedMps;

  @override
  State<ActivityReplay> createState() => _ActivityReplayState();
}

class _ActivityReplayState extends State<ActivityReplay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<double> _cumulativeDistances;
  late final double _totalDistanceM;

  /// Velocidades disponíveis (multiplicador do tempo base).
  static const List<double> _speedOptions = [1, 2, 10, 60];

  double _speed = 1;
  bool _isPlaying = false;

  /// [Sessão 57] Modo satélite (Esri World Imagery) vs. OSM padrão.
  bool _satellite = false;

  /// Duração base do replay em velocidade 1×.
  static const Duration _baseDuration = Duration(seconds: 10);

  // [Sessão 57] URLs dos tiles. Atenção: o Esri usa {z}/{y}/{x} (ordem
  // diferente do OSM, que é {z}/{x}/{y}). O `flutter_map` aceita qualquer
  // ordem nos placeholders — não é bug.
  static const String _osmUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
  static const String _esriUrl =
      'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}';
  static const String _osmAttribution = '© OpenStreetMap contributors';
  static const String _esriAttribution =
      'Esri, Maxar, Earthstar Geographics';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _baseDuration,
    )..addStatusListener(_onStatusChanged);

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
      if (_controller.value >= 1.0) {
        _controller.value = 0.0;
      }
      _controller.forward();
      setState(() => _isPlaying = true);
    }
  }

  void _onSpeedChanged(double newSpeed) {
    setState(() {
      _speed = newSpeed;
      _controller.duration = _baseDuration * (1 / newSpeed);
    });
    if (_isPlaying) {
      _controller.forward();
    }
  }

  void _onSliderChanged(double value) {
    _controller.value = value;
    if (_controller.value >= 1.0 && _isPlaying) {
      setState(() => _isPlaying = false);
    }
  }

  void _toggleSatellite() {
    setState(() => _satellite = !_satellite);
  }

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
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.none,
        ),
      ),
      children: [
        TileLayer(
          urlTemplate: _satellite ? _esriUrl : _osmUrl,
          userAgentPackageName: 'com.rumo.mobile',
        ),
        // Polyline restante (cinza) — o trajeto inteiro como fundo.
        PolylineLayer(
          polylines: [
            Polyline(
              points: widget.track.points,
              strokeWidth: 4,
              color: Colors.grey.withValues(alpha: 0.4),
            ),
          ],
        ),
        // Polyline percorrida (colorida) — recortada até o progresso.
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
        // Marcador animado.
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
        // [Sessão 58] Atribuição completa (obrigatória por ToS).
        // Um único `RichAttributionWidget` que troca o conteúdo conforme o
        // modo OSM/Esri (recomendação registrada na S58: menos código
        // duplicado, menos estado). Ele se posiciona sozinho no canto
        // inferior direito (via Align interno) — não precisa de Positioned
        // externo. `showFlutterMapAttribution: false` esconde o crédito
        // padrão ao pacote flutter_map (não queremos).
        //
        // `onTap` (abrir a licença do provedor) fica de fora nesta etapa
        // para não introduzir dependência nova (`url_launcher`) sem
        // confirmar o pubspec.yaml. A atribuição em texto já cumpre o ToS
        // (crédito visível, não necessariamente clicável). Se quiser o
        // link, confirmar se `url_launcher` já está no pubspec e adicionar
        // numa etapa seguinte.
        RichAttributionWidget(
          alignment: AttributionAlignment.bottomRight,
          showFlutterMapAttribution: false,
          attributions: [
            TextSourceAttribution(
              _satellite ? _esriAttribution : _osmAttribution,
            ),
          ],
        ),
        // [Sessão 57] Botão de toggle OSM ↔ Satélite (topo direito).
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
              tooltip: _satellite
                  ? 'Ver mapa (OSM)'
                  : 'Ver satélite (Esri)',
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
                  child: Slider(
                    value: progress,
                    onChanged: _onSliderChanged,
                  ),
                ),
                const SizedBox(width: 8),
                _buildSpeedChips(theme),
              ],
            ),
            const SizedBox(height: 4),
            // [Sessão 57] Rodapé com 3 métricas: tempo · pace/vel · distância.
            // `spaceEvenly` distribui sem colar nas bordas (ajuste pedido
            // pelo usuário: "muito na extremidade do lado direito e esquerdo").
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

  /// [Sessão 57] Pequeno widget de métrica (ícone + texto) para o rodapé.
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

  /// [Sessão 57] Tempo decorrido com fallback.
  ///
  /// 1. `totalDuration != null && > 0` → tempo real (`totalDuration * progresso`).
  /// 2. Senão, `avgSpeedMps != null && > 0` → estima por distância percorrida.
  /// 3. Senão → `—`.
  String _formatElapsed(_ReplaySnapshot snapshot) {
    final total = widget.totalDuration;
    if (total != null && total > Duration.zero) {
      final elapsed = total * snapshot.progress;
      final h = elapsed.inHours;
      final m = elapsed.inMinutes.remainder(60);
      final s = elapsed.inSeconds.remainder(60);
      if (h > 0) {
        return '${h}h ${m.toString().padLeft(2, '0')}min';
      }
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

  /// [Sessão 57] Pace médio (se disponível) ou velocidade média.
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

  /// Calcula o ponto atual e a polyline recortada para um progresso `t`.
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
    // Encontra o segmento atual.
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

    final traveled = <LatLng>[
      for (int k = 0; k < i; k++) points[k],
      interp,
    ];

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