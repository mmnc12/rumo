import 'package:flutter/material.dart';

import '../models/activity_track.dart';
import '../widgets/activity_replay.dart';

/// Tela cheia do replay animado do percurso (estilo Strava Flyby).
///
/// [Sessão 57] Pedido explícito do usuário na S56e: "quero que o play
/// fique na tela e que quando aperta no play o mapa fique maior na tela,
/// semelhante ao Strava".
///
/// [Sessão 58] Repassa `paceLabel` e `avgSpeedMps` da `Activity` para o
/// `ActivityReplay` (etapa 2.2). Sem isso, o rodapé do replay mostrava
/// "—" no pace/velocidade e o fallback de tempo (por `avgSpeedMps`) não
/// disparava — os dois params já existiam no `ActivityReplay` desde a
/// S57 (commit 6231e35), mas a página de detalhe ainda não os passava.
///
/// Arquitetura:
/// - Reaproveita o `ActivityReplay` (já validado no Redmi na S56) com
///   `height` = altura da tela e `borderRadius = 0` (mapa colado nas bordas).
/// - Botão X em `SafeArea` no canto superior esquerdo (`Navigator.pop`).
/// - Os controles do `ActivityReplay` já ficam em `Positioned(bottom: 0)`;
///   envolvemos a página em `SafeArea(bottom: true)` para não colidir com
///   a barra de navegação/gestos do Android.
/// - Mapa fixo (InteractiveFlag.none no `ActivityReplay`) — sem gesto para
///   brigar com o X.
class ActivityReplayPage extends StatelessWidget {
  const ActivityReplayPage({
    super.key,
    required this.track,
    this.totalDuration,
    this.title,
    this.paceLabel,
    this.avgSpeedMps,
  });

  final ActivityTrack track;
  final Duration? totalDuration;

  /// Título opcional no topo (ex.: nome da atividade). Se null, só o X.
  final String? title;

  /// Pace formatado (ex.: "5:30 /km"), vindo de `Activity.paceLabel`.
  /// Repassado ao `ActivityReplay` para o rodapé de pace/velocidade.
  final String? paceLabel;

  /// Velocidade média em m/s, vinda de `Activity.avgSpeedMps`.
  /// Usada pelo `ActivityReplay` para (a) o fallback de tempo quando
  /// `totalDuration` é null/zero e (b) o fallback de pace/velocidade
  /// quando `paceLabel` é null (mostra "X.X km/h").
  final double? avgSpeedMps;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: ActivityReplay(
                track: track,
                totalDuration: totalDuration,
                height: screenHeight,
                borderRadius: 0,
                paceLabel: paceLabel,
                avgSpeedMps: avgSpeedMps,
              ),
            ),
            Positioned(
              top: 8,
              left: 8,
              child: Material(
                color: Colors.black.withValues(alpha: 0.55),
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  tooltip: 'Fechar',
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
            if (title != null && title!.trim().isNotEmpty)
              Positioned(
                top: 16,
                left: 64,
                right: 16,
                child: IgnorePointer(
                  child: Text(
                    title!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      shadows: [
                        Shadow(
                          color: Colors.black54,
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}