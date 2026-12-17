HANDOFF — SESSÃO 57 (para a Sessão 58)
SEÇÃO 0 — LEIA PRIMEIRO (contexto operacional)

Regra de ouro (S21–S57, inalterada): Você não tem acesso ao disco do usuário. Toda informação chega por Get-Content -Encoding UTF8 ou saída de comando. Nunca inventar caminho. Nunca reescrever arquivo não recebido. Se precisar, pedir e esperar.
Acordos da Sessão 57 (registrados no início e mantidos)

    Seguir as recomendações do assistente como plano padrão. Se recomendar A em vez de B, o plano é A. Para B, o usuário diz explicitamente. O usuário reforçou na S57: "sempre faremos o que você recomendar".

    Código sempre completo, mesmo em alteração parcial. Nada de diff parcial, nada de "… (resto igual)". Regra S47a continua: não reconstruir arquivo a partir de pedaço.

    Handoff completo ao chegar em 70–80% do contexto. Não esperar 90%. Na S57, o handoff foi feito em ~75%.

    Percentual de prontidão ao final do chat, depois do handoff (Seção 10).

    Aviso de limite do chat (mensurável) + declaração de que o limite do site/IA NÃO é mensurável. O que garante: aviso de contexto alto + commits pequenos a cada etapa validada. O usuário pediu explicitamente na S57 que o assistente avise se o chat for acabar no meio do código, não só pelo limite do chat, mas pelo limite do site. Resposta registrada: o limite do chat é mensurável (dispara handoff em 70–80%); o limite do site/IA não é mensurável pelo assistente; a mitigação é commit a cada etapa validada, para que nada se perca se o site cortar.

Regras críticas mantidas (S47–S56)

S47a–g (auth, pytest, Docker, ApiException, AuthService); S48a–e (leitura em partes, friendlyErrorMessage, verificar antes de assumir); S49a–d; S50a–e (Get-Content -Skip no Select-Object, nunca no Get-Content); S51a–f; S52a–g; S53a–f; S54a–g; S55a–g (keystore, file_picker removido, Flutter 3.50.1, AGP 9); S56a–e (replay inline validado, line_animator descartado, correção do IgnorePointer, warning material.dart, tela cheia solicitada).
Adições S57 (NOVAS — esta sessão)

    S57a — Tela cheia do replay implementada e validada no Redmi. O pedido da S56e foi executado: ActivityReplayPage (novo), ActivityReplay aceita borderRadius (tela cheia passa 0), activity_detail_page.dart navega via Navigator.push em vez de inline. Validado no Redmi: "melhorou, já está na tela todos". A tela cheia está fechada.

    S57b — Novos pedidos do usuário (em aberto para a S58): (1) visualização satélite; (2) tempo decorrido (o replay "só marcava o km"); (3) pace e "entre outras" (pace médio, velocidade média); (4) ajuste visual do rodapé ("muito na extremidade do lado direito e esquerdo"). O usuário autorizou o assistente a completar as ideias.

    S57c — Decisão do satélite: Esri World Imagery. Gratuito, sem chave, sem cartão, com atribuição obrigatória. Pendência registrada: Esri é gratuito para apps sem receita e <1M tiles/mês; antes de monetizar o Rumo, revisar a licença do Esri ou trocar de provedor. A atribuição mínima usada é Esri, Maxar, Earthstar Geographics (OSM: © OpenStreetMap contributors). A URL do Esri usa {z}/{y}/{x} (ordem diferente do OSM, {z}/{x}/{y}) — não é bug.

    S57d — Etapa 2.1 commitada (6231e35): ActivityReplay ganhou (a) toggle OSM ↔ Esri (botão no topo direito + atribuição no canto inferior direito), (b) _formatElapsed com fallback por avgSpeedMps (se totalDuration null ou zero), (c) rodapé com 3 métricas (tempo · pace/velocidade · distância) em spaceEvenly com padding lateral 16, (d) novos params paceLabel (String?) e avgSpeedMps (double?). Retrocompatível: a página de detalhe e a tela cheia ainda não passam esses params, então pace/velocidade mostra — e o fallback de tempo não dispara — mas nada quebrou.

    S57e — PENDENTE para a S58 (prioridade 1): etapas 2.2 e 2.3 (repassar paceLabel e avgSpeedMps da Activity para o ActivityReplay através da ActivityReplayPage e do Navigator.push do detalhe), build release e validação no Redmi. Sem 2.2/2.3, o toggle de satélite funciona, mas pace/velocidade e o fallback de tempo não chegam na tela.

    S57f — Backlog da S58 detalhado na Seção 8.2.

SEÇÃO 1 — TL;DR para quem chega agora

Estado do repo no fim da S57: HEAD == 6231e35. Working tree limpo. origin/main está em d4d7040 — os 4 commits da S57 ainda NÃO foram pushados (dc92de0, 8de1aa8, 0bf9254, 6231e35). Decidir na S58 se pusha antes ou depois de validar no Redmi (recomendação: depois de validar, para não empurrar algo que pode precisar de fix).
O que a S57 fez

    Confirmou o estado do repo (d4d7040, árvore limpa) e a prioridade (tela cheia, S56e).

    Leu activity_replay.dart (391 linhas, 2 partes) — base da etapa 1.1.

    Etapa 1.1 — commit dc92de0: ActivityReplay ganhou final double borderRadius (default 12; tela cheia passa 0). ClipRRect e o rodapé dos controles passaram a usar widget.borderRadius.

    Leu activity_detail_page.dart (676 linhas, 3 partes) e activity_track.dart (46 linhas, 1 parte) — para a etapa 1.2 não inventar contrato.

    Etapa 1.2 — commit 8de1aa8: criou mobile/lib/pages/activity_replay_page.dart (novo, camada mobile): Scaffold preto + SafeArea + Stack com ActivityReplay(height: tela inteira, borderRadius: 0) + botão X (Navigator.pop) + título opcional.

    Etapa 1.3 — commit 0bf9254: activity_detail_page.dart — o botão "▶ Reproduzir" virou Navigator.push(ActivityReplayPage(...)); o estado _replaying e a condicional inline saíram; o SizedBox(height: 280) voltou a ser sempre ActivityMap. Import do activity_replay.dart saiu, entrou activity_replay_page.dart.

    Validou no Redmi (S57a): tela cheia funcionando, mapa ocupando a tela, X, controles no rodapé. "Melhorou, já está na tela todos."

    Etapa 2.1 — commit 6231e35: activity_replay.dart ganhou toggle OSM ↔ Esri (S57c), fallback de tempo por avgSpeedMps, rodapé com 3 métricas (tempo · pace/vel · distância) em spaceEvenly, padding lateral 16, e os novos params paceLabel/avgSpeedMps.

    Handoff (esta sessão): feito em ~75% de contexto, antes de partir para a 2.2/2.3, para não morrer no meio do código (pedido explícito do usuário).

O que a S57 NÃO fez (fica para a S58)

    Etapa 2.2 — activity_replay_page.dart repassar paceLabel e avgSpeedMps da Activity para o ActivityReplay. ~2 linhas.

    Etapa 2.3 — activity_detail_page.dart passar paceLabel: _activity?.paceLabel e avgSpeedMps: _activity?.avgSpeedMps no Navigator.push. ~2 linhas.

    Build release + validação no Redmi das 3 etapas juntas (2.1 + 2.2 + 2.3). Só faz sentido depois de 2.2/2.3.

    Atribuição OSM completa (S53d) — antes do release. O Esri já tem atribuição mínima (S57c), mas o OSM completo (RichAttributionWidget) e a atribuição Esri completa ficam para a S58.

    Teste de restauração do .jks — pendente.

    Review final do release.

    Push dos 4 commits da S57 para origin/main.

Ação imediata da S58
powershell

cd D:\Rumo
git log --oneline -5
git status --short --untracked-files=all

Esperado: HEAD == 6231e35, origin/main == d4d7040 (4 commits da S57 à frente), working tree limpo. Confirmar com o usuário se pusha antes ou depois de validar (recomendação: depois). Depois, seguir a Seção 8.2 para a etapa 2.2.
SEÇÃO 2 — PRODUÇÃO E AMBIENTE

    Backend: https://rumo-api-5s0b.onrender.com

    Frontend Web: https://rumo-wheat.vercel.app

    Repo local: D:\Rumo

    Flutter: 3.50.1 / Dart 3.14.0 (C:\Users\nasci\flutter). Usar & "C:\Users\nasci\flutter\bin\flutter.bat" (nunca dart.exe).

    SO: Windows 11 (26H2), PowerShell 5.1

    Python: 3.13.7 (venv em D:\Rumo\backend\venv)

    Android SDK: C:\Users\nasci\AppData\Local\Android\Sdk (SDK 36.0.0, NDK 27.0)

    Java: 17.0.5 LTS

    Celular de teste: Redmi Note 8 (Android 10, API 29, arm64). adb NÃO funciona (S54e). Instalação manual do APK (build → copiar para o celular → instalar).

Git ao fim da S57
text

6231e35 (HEAD -> main) feat(mobile): replay com toggle satelite (Esri), tempo com fallback e pace/velocidade no rodape (Sessao 57)
0bf9254 feat(mobile): botao Reproduzir abre ActivityReplayPage em tela cheia (remove inline) (Sessao 57)
8de1aa8 feat(mobile): ActivityReplayPage (tela cheia do replay estilo Strava) (Sessao 57)
dc92de0 feat(mobile): ActivityReplay aceita borderRadius (tela cheia passa 0) (Sessao 57)
d4d7040 (origin/main) docs: handoff da Sessao 56 (replay animado inline validado, tela cheia como proxima prioridade)
529a717 feat(mobile): integra replay animado no detalhe da atividade (botao Reproduzir/Parar) (Sessao 56)

Atenção: origin/main está em d4d7040. Os 4 commits da S57 não foram pushados. Push pendente para a S58 (após validação no Redmi).
SEÇÃO 3 — O QUE FOI FEITO NA SESSÃO 57 (detalhado)
3.1 Etapa 1.1 — activity_replay.dart aceita borderRadius (dc92de0)

Arquivo: mobile/lib/widgets/activity_replay.dart (camada mobile, existente, editado).

Mudanças:

    Novo campo final double borderRadius; no construtor, default 12.

    ClipRRect(borderRadius: BorderRadius.circular(12)) → BorderRadius.circular(widget.borderRadius).

    O Container dos controles usava BorderRadius.vertical(bottom: Radius.circular(12)) fixo; trocado para Radius.circular(widget.borderRadius) (senão o rodapé fica com canto arredondado "solto" na tela cheia).

Por que: a tela cheia precisa de borderRadius: 0 (mapa colado nas bordas). Sem isso, o ClipRRect externo arredondaria os cantos da tela inteira.

Retrocompatível: o uso inline (que ainda existia na S56 e foi removido na 1.3) e a ActivityReplayPage passam o default 12 quando não especificam.
3.2 Etapa 1.2 — activity_replay_page.dart (novo, 8de1aa8)

Arquivo: mobile/lib/pages/activity_replay_page.dart (camada mobile, novo).

Estrutura:

    ActivityReplayPage (StatelessWidget) recebendo ActivityTrack track, Duration? totalDuration, String? title.

    Scaffold(backgroundColor: Colors.black) + SafeArea + Stack:

        Positioned.fill com ActivityReplay(track:, totalDuration:, height: MediaQuery.sizeOf(context).height, borderRadius: 0).

        Positioned(top: 8, left: 8) com Material circular preto semitransparente + IconButton(Icons.close, onPressed: () => Navigator.of(context).pop()).

        Título opcional em Positioned(top: 16, left: 64, right: 16) com IgnorePointer (não captura toque) + sombra para legibilidade sobre tiles claros/escuros.

    SafeArea envolvendo o Stack mitiga o risco da barra de navegação/gestos do Android (apontado na Seção 8.4 da S56).

Decisões:

    backgroundColor: Colors.black evita flash branco enquanto os tiles carregam (padrão do Strava).

    Sem MapController (mapa fixo, decisão do MVP).

    O mapa já tem InteractiveFlag.none no ActivityReplay, então não há gesto de mapa para brigar com o X.

3.3 Etapa 1.3 — activity_detail_page.dart navega em vez de inline (0bf9254)

Arquivo: mobile/lib/pages/activity_detail_page.dart (camada mobile, existente, editado).

Mudanças cirúrgicas:

    Import: ../widgets/activity_replay.dart saiu; ../pages/activity_replay_page.dart entrou.

    Estado bool _replaying = false; removido.

    Botão "▶ Reproduzir" no cabeçalho "Rota": setState(() => _replaying = !_replaying) → Navigator.of(context).push(MaterialPageRoute(builder: (_) => ActivityReplayPage(track: track, totalDuration: _activity?.durationS != null ? Duration(seconds: _activity!.durationS!) : null, title: _activity?.title ?? _activity?.typeLabel))). Ícone sempre play_arrow, label sempre "Reproduzir" (não alterna mais para "Parar").

    SizedBox(height: 280): condicional _replaying ? ActivityReplay : ActivityMap → sempre ActivityMap(track: track).

O que NÃO mudou: _load, _loadComments, _loadTrack, _export, _onLikeChanged, _submitComment, _deleteComment, _showError, build, _buildBody, _buildCommentsSection, _CommentTile, _StatCard. O dispose da página continua só com _commentController.dispose() (o ActivityReplayPage cria e descarta o próprio AnimationController).
3.4 Validação no Redmi (S57a)

Build: a partir de 0bf9254 (antes da 2.1). APK em android\app\build\outputs\apk\release\app-release.apk (copiado manualmente — S56). Instalação manual no Redmi.

Resultado: "instalei rodei, melhorou, já esta na tela todos". Tela cheia funcionando: mapa ocupando a tela, X, controles no rodapé. Testes B/C/D (barra de navegação, regressão, back) não foram reportados explicitamente — o usuário confirmou o caminho feliz.
3.5 Etapa 2.1 — toggle satélite + tempo com fallback + pace/velocidade (6231e35)

Arquivo: mobile/lib/widgets/activity_replay.dart (camada mobile, existente, editado, 391 → ~470 linhas).

Mudanças:

    Novos params: final String? paceLabel; e final double? avgSpeedMps; no construtor (default null — retrocompatível).

    Estado bool _satellite = false; — modo OSM padrão.

    Constantes: _osmUrl, _esriUrl (atenção: {z}/{y}/{x}), _osmAttribution (© OpenStreetMap contributors), _esriAttribution (Esri, Maxar, Earthstar Geographics).

    _toggleSatellite() — alterna o estado.

    TileLayer trocável: urlTemplate: _satellite ? _esriUrl : _osmUrl.

    Botão toggle no topo direito (Positioned(top: 8, right: 8)) com Material circular preto semitransparente + IconButton(Icons.satellite_alt / Icons.map_outlined).

    Atribuição no canto inferior direito (Positioned(right: 4, bottom: 4)) com IgnorePointer + fundo preto semitransparente + texto 9px.

    _formatElapsed com fallback:

        totalDuration != null && > Duration.zero → tempo real (comportamento anterior).

        avgSpeedMps != null && > 0 → estima: snapshot.traveledM / speed segundos, prefixo ~.

        Senão → —.

    Rodapé com 3 métricas: _buildMetric helper (ícone + texto) para tempo · pace/velocidade · distância. Row(mainAxisAlignment: spaceEvenly) + padding lateral 16 (era 12 com spaceBetween — ajuste pedido pelo usuário: "muito na extremidade do lado direito e esquerdo").

    _formatPaceOrSpeed(): se paceLabel != null → usa; senão se avgSpeedMps != null → (speed * 3.6).toStringAsFixed(1) km/h; senão —.

Retrocompatibilidade: a ActivityReplayPage e o Navigator.push do detalhe ainda não passam paceLabel/avgSpeedMps. Então, neste commit:

    O toggle de satélite funciona (é interno ao widget).

    O tempo com fallback não dispara (precisa de avgSpeedMps), mas o tempo real continua igual.

    O pace/velocidade mostra — (precisa de paceLabel ou avgSpeedMps).

    Nada quebrou.

Etapas 2.2 e 2.3 (S58) fecham isso.
SEÇÃO 4 — CONTRATOS DO BACKEND (INALTERADOS)

Nenhuma mudança no backend desde S39. 180 testes passando. Contratos: POST /auth/register (público, 3/hour), PUT /users/me, ApiException.message, 401 sem revogação.

O replay não tocou no backend. A Opção A (velocidade constante) usa só a geometria que o TrackResponse já devolve. O ActivityTrack continua sem timestamp por ponto. A Opção B (pace variável, timestamp por ponto) fica no backlog pós-release (exigiria mudar parser GPX/FIT + TrackResponse + ActivityTrack.fromJson + o replay — ~2–3 sessões, risco médio em prod).

O Activity (mobile) expõe durationS, distanceM, elevationGainM, calories, avgPaceSPerKm, avgSpeedMps, bbox, e getters paceLabel, durationLabel, distanceLabel, caloriesLabel, startedAtLabel. Confirmado nesta sessão (activity.dart, 189 linhas).
SEÇÃO 5 — TESTE MANUAL — STATUS NA S57
#	Fluxo	Status
7.1–7.10	Item 7 completo (S53)	✅ Validado
—	Fix toque no mapa (S54a)	✅ Validado no Redmi (mecanismo real: activity_card.dart, não IgnorePointer — S56c)
—	Item 8 (ícone + splash)	✅ Validado visualmente
—	Item 10 (build release assinado)	✅ Validado no Redmi (faixa DEBUG sumiu)
—	Upload de GPX/FIT	⚠️ Indisponível (file_picker removido, S55d)
—	Replay animado inline (S56a)	✅ Validado no Redmi (S56) — código removido na S57
—	Replay em tela cheia (S57a)	✅ Validado no Redmi (S57)
—	Toggle OSM ↔ Esri (S57d)	⚠️ Commitado, não validado no Redmi (build só na S58 com 2.2/2.3)
—	Tempo com fallback (S57d)	⚠️ Commitado, não validado (precisa de avgSpeedMps, que só chega na 2.2/2.3)
—	Pace/velocidade no rodapé (S57d)	⚠️ Commitado, não validado (precisa de paceLabel/avgSpeedMps, que só chegam na 2.2/2.3)
—	Ajuste visual do rodapé (S57d)	⚠️ Commitado, não validado no Redmi
—	Atribuição OSM completa (S53d)	❌ Pendente (S58; Esri já tem atribuição mínima)
—	Push dos 4 commits da S57	❌ Pendente (S58, após validação)
SEÇÃO 6 — COMMITS PENDENTES / ESTADO DO REPO

Estado no início da S58:
powershell

cd D:\Rumo
git log --oneline -5
git status --short --untracked-files=all

Esperado: HEAD == 6231e35, origin/main == d4d7040 (4 commits à frente), working tree limpo.

Commit deste handoff (quando colar em docs/HANDOFF.md):
powershell

cd D:\Rumo
git add docs/HANDOFF.md
git commit -m "docs: handoff da Sessao 57 (tela cheia validada, toggle satelite/tempo/pace commitados, etapas 2.2/2.3 pendentes)"
git push

Push dos 4 commits de código da S57 (após validação no Redmi na S58):
powershell

cd D:\Rumo
git push

Atenção: o git push acima empurra tudo que está à frente do origin/main — incluindo o commit do handoff. Se quiser pushar só o código antes, use git push origin 6231e35:main (ou faça o push depois de validar, como recomendado).
SEÇÃO 7 — SCRIPTS ÚTEIS

Backend (inalterado):
powershell

cd D:\Rumo\backend
docker compose -f docker-compose.test.yml up -d
.\venv\Scripts\Activate.ps1
python -m pytest -q          # Esperado: 180 passed
ruff check .                 # Esperado: All checks passed!

Flutter analyze (arquivo específico):
powershell

cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" analyze lib\widgets\activity_replay.dart
& "C:\Users\nasci\flutter\bin\flutter.bat" analyze lib\pages\activity_replay_page.dart
& "C:\Users\nasci\flutter\bin\flutter.bat" analyze lib\pages\activity_detail_page.dart
# Esperado: 1 issue por arquivo (deprecated_member_use do material.dart, conhecido — S56d)

Build APK release (com workaround S55e):
powershell

cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" clean
& "C:\Users\nasci\flutter\bin\flutter.bat" pub get
& "C:\Users\nasci\flutter\bin\flutter.bat" build apk --release
# APK gerado em: android\app\build\outputs\apk\release\app-release.apk
# NÃO é copiado automaticamente para build\app\outputs\flutter-apk\ (bug Flutter CLI + AGP 9)
# Copiar manualmente (conferir Test-Path antes — regra S56):
Test-Path "D:\Rumo\mobile\android\app\build\outputs\apk\release\app-release.apk"
Copy-Item "D:\Rumo\mobile\android\app\build\outputs\apk\release\app-release.apk" "$env:USERPROFILE\Desktop\rumo-replay-sat-test.apk" -Force
# Depois: arrastar o APK da Área de Trabalho para o celular e instalar manualmente

Leitura de arquivos: <250 linhas: Get-Content <arquivo> -Encoding UTF8; 250–600: 2 partes (| Select-Object -First 250 e | Select-Object -Skip 250); 600+: 3 partes. NUNCA Get-Content arquivo -Skip N (S50a).
SEÇÃO 8 — DÍVIDAS TÉCNICAS E BACKLOG DETALHADO
8.1 Fechadas na S57

    Tela cheia do replay implementada e validada no Redmi (S57a). ✅

    Toggle OSM ↔ Esri, tempo com fallback, pace/velocidade, ajuste visual — commitados (S57d). ⚠️ Validação no Redmi pendente (S58).

    Decisão do satélite (Esri, gratuito, com atribuição) registrada (S57c). ✅

    Handoff feito em ~75% de contexto, antes de morrer no meio do código. ✅

8.2 Abertas / pendentes (S58)

Prioridade 1 — Fechar a feature de satélite/tempo/pace (etapas 2.2 e 2.3). ~0,2 sessão.

    Etapa 2.2 — mobile/lib/pages/activity_replay_page.dart: adicionar final String? paceLabel; e final double? avgSpeedMps; no construtor da ActivityReplayPage; repassar para o ActivityReplay (paceLabel: paceLabel, avgSpeedMps: avgSpeedMps). Código completo, analyze, commit.

    Etapa 2.3 — mobile/lib/pages/activity_detail_page.dart: no Navigator.push, adicionar paceLabel: _activity?.paceLabel e avgSpeedMps: _activity?.avgSpeedMps. Código completo, analyze, commit.

    Build release + validação no Redmi das 3 etapas juntas (2.1 + 2.2 + 2.3): toggle satélite, tempo com fallback (testar com atividade de teste de duração 0 — deve mostrar ~Xmin se avgSpeedMps existir, ou — se não), pace/velocidade no rodapé, layout com spaceEvenly (conferir se os textos não estão mais colados nas bordas).

    Push dos 4 commits de código + o commit do handoff.

Prioridade 2 — Atribuição OSM completa (S53d) + atribuição Esri completa. ~0,1 sessão. Antes do release. Usar RichAttributionWidget dentro do Stack do ActivityReplay (não attributionBuilder no TileLayer — S53d). A atribuição mínima já está no ActivityReplay (S57d); a completa (lista de provedores Esri) entra aqui. Decidir se o OSM e o Esri compartilham o mesmo RichAttributionWidget (recomendado) ou se cada modo tem o seu.

Prioridade 3 — Teste de restauração do .jks. ~0,1 sessão. Extrair do .rar, rodar keytool -list -v, confirmar SHA256 81:C8:....

Prioridade 4 — Reativar o file_picker quando o ecossistema Flutter/plugin migrar para AGP 9 (issue flutter/flutter#180137). Restaurar file_picker: ^13.3.3 no pubspec e o upload_page.dart original (commit c0ce0dd).

Prioridade 5 — Migração material.dart → material_ui.dart (S56d). Dívida do ecossistema. Só quando o Flutter estabilizar a API do material_ui. Não fazer agora.

Backlog pós-release — Replay fiel com pace variável (Opção B). Exige timestamp por ponto no ActivityTrack + parser GPX/FIT + TrackResponse. ~2–3 sessões, risco médio em prod. Com a Opção B, o replay pode mostrar o pace atual variável (não só o médio).

Backlog pós-release — Replay no web. Sessão separada. O ActivityReplay é puro Dart (sem código nativo), então deve funcionar no web, mas precisa validar o flutter_map web.

Backlog pós-release — Marcador com seta orientada pelo heading (em vez de círculo). Refinamento visual.

Backlog pós-release — Licença Esri. Antes de monetizar o Rumo, revisar a licença do Esri World Imagery (uso gratuito só para apps sem receita e <1M tiles/mês) ou trocar de provedor (MapTiler/Mapbox com chave gratuita). Registrar como bloqueador não-código para o lançamento comercial.
8.3 (Histórico) Replay animado — visão técnica da S55/S56

A Opção A (velocidade constante) foi executada nas S56 (inline) e S57 (tela cheia + satélite + tempo + pace). A Opção B (pace variável) permanece no backlog pós-release.
8.4 Visão técnica das etapas 2.2 e 2.3 (para a S58)

Etapa 2.2 — activity_replay_page.dart:
dart

class ActivityReplayPage extends StatelessWidget {
  const ActivityReplayPage({
    super.key,
    required this.track,
    this.totalDuration,
    this.title,
    this.paceLabel,        // NOVO
    this.avgSpeedMps,      // NOVO
  });

  final ActivityTrack track;
  final Duration? totalDuration;
  final String? title;
  final String? paceLabel;   // NOVO
  final double? avgSpeedMps; // NOVO

  // ... no build:
  // ActivityReplay(
  //   track: track,
  //   totalDuration: totalDuration,
  //   height: screenHeight,
  //   borderRadius: 0,
  //   paceLabel: paceLabel,        // NOVO
  //   avgSpeedMps: avgSpeedMps,    // NOVO
  // )
}

Etapa 2.3 — activity_detail_page.dart (no Navigator.push):
dart

Navigator.of(context).push(
  MaterialPageRoute(
    builder: (_) => ActivityReplayPage(
      track: track,
      totalDuration: _activity?.durationS != null
          ? Duration(seconds: _activity!.durationS!)
          : null,
      title: _activity?.title ?? _activity?.typeLabel,
      paceLabel: _activity?.paceLabel,           // NOVO
      avgSpeedMps: _activity?.avgSpeedMps,       // NOVO
    ),
  ),
);

Ordem: 2.2 → analyze → commit; 2.3 → analyze → commit; build → validação no Redmi; push.

Teste específico do fallback de tempo (atividade de teste com duração 0):

    Se a atividade tem avgSpeedMps preenchido → deve mostrar ~Xmin XXs (estimado), não 0min 00s.

    Se não tem avgSpeedMps → deve mostrar —.

    Se tem durationS > 0 → mostra o tempo real (comportamento anterior, já validado).

Teste específico do pace/velocidade:

    Se a atividade tem avgPaceSPerKm → mostra X:XX /km.

    Senão, se tem avgSpeedMps → mostra X.X km/h.

    Senão → —.

Teste específico do layout:

    Os 3 textos (tempo, pace/vel, distância) devem estar distribuídos com spaceEvenly, não colados nas bordas. Padding lateral 16.

SEÇÃO 9 — PEDIDO EXPLÍCITO DO USUÁRIO (histórico + S57)

    S21–S56: acordos mantidos. S54/S55 — 5 pontos reforçados. S56 — tela cheia confirmada como prioridade 1 da S57. S56e — pedido de tela cheia executado na S57a. ✅

    S57 — pedido executado: tela cheia do replay (S57a). O usuário confirmou "melhorou, já está na tela todos". ✅

    S57 — pedido novo (S57b), em aberto para a S58: "vamos colocar em visualização satélite e computar o tempo, pois só está marcando o km, acho que você entendeu, vamos deixar o mais completo possível com pace, entre outras, você tem mais conhecimento, pode completar minhas ideias."

        Interpretação registrada: satélite + tempo decorrido + pace + completar com velocidade média. Ajuste visual do rodapé ("muito na extremidade do lado direito e esquerdo").

        Decisão (S57c): Esri World Imagery, gratuito, com atribuição, pendência de licença antes de monetizar.

        Executado na 2.1 (S57d): toggle + fallback de tempo + pace/vel + layout no widget.

        Pendente (S57e): 2.2 + 2.3 + build + validação.

    S57 — pedido de aviso de limite: o usuário pediu que o assistente avise se o chat for acabar no meio do código, não só pelo limite do chat, mas pelo limite do site. Resposta registrada: o limite do chat é mensurável (handoff em 70–80%); o limite do site/IA não é mensurável; a mitigação é commit a cada etapa validada.

    S57 — decisão de fechamento: ao perceber o contexto em ~75% e o usuário sinalizar "veja se já não é hora de fazer o handoff para não ficarmos na mão", o assistente parou a 2.2/2.3 e escreveu este handoff.

    S57 — reforço de acordo: "sempre faremos o que você recomendar". O assistente registra isso como acordo permanente (S57, Seção 0).

SEÇÃO 10 — PERCENTUAL DE PRONTIDÃO DO PROJETO (fim da Sessão 57)
Área	%	Observação
Backend	~95%	inalterado (180 testes, ruff; prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,5%	inalterado em relação à S56. A tela cheia é feature nova validada; o toggle satélite/tempo/pace está commitado mas ainda não validado no Redmi (S58). O upload de GPX/FIT continua indisponível (file_picker removido).
Bloqueadores não-código	~20%	piorou em relação à S56 (~25%): a licença Esri adiciona um bloqueador novo para monetização futura (S57c/S57f). As contas Google Play/Apple e o keystore continuam OK.
MVP consolidado	~95%	inalterado em relação à S56. A tela cheia soma valor; falta atribuição OSM completa (S53d) + validação do satélite/tempo/pace (S58) + review final.

Estimativa até "pronto para submeter":

    Etapas 2.2 + 2.3 + build + validação no Redmi: ~0,2 sessão.

    Atribuição OSM completa (S53d): ~0,1 sessão.

    Teste de restauração do .jks: ~0,1 sessão.

    Review final (build release + teste no Redmi): ~0,5 sessão.

    Total: ~0,9 sessão (um pouco mais que a S56 por causa da validação pendente do satélite/tempo/pace).

Bloqueadores não-código para o lançamento comercial (além dos já conhecidos):

    Licença Esri World Imagery (S57c/S57f) — revisar antes de monetizar ou trocar de provedor.

SEÇÃO 11 — BACKLOG DA SESSÃO 58 (planejamento)

Base: repo em 6231e35. Working tree limpo. origin/main em d4d7040 (4 commits da S57 não pushados).

Ordem sugerida:

    Verificar git status (S48e): git log --oneline -5 + git status --short --untracked-files=all. Esperado: HEAD == 6231e35, origin/main == d4d7040, working tree limpo.

    Confirmar com o usuário: pushar os 4 commits da S57 antes ou depois de validar no Redmi? Recomendação: depois (para não empurrar algo que pode precisar de fix). Se o usuário disser "antes", seguir explicitamente.

    Etapa 2.2 — activity_replay_page.dart: adicionar paceLabel e avgSpeedMps no construtor e repassar ao ActivityReplay. Código completo, analyze, commit.

    Etapa 2.3 — activity_detail_page.dart: passar paceLabel: _activity?.paceLabel e avgSpeedMps: _activity?.avgSpeedMps no Navigator.push. Código completo, analyze, commit.

    Build release + validação no Redmi (roteiro da S57, Seção 7). Testar: toggle satélite, tempo com fallback (atividade de teste com duração 0), pace/velocidade, layout spaceEvenly.

    Se validar: push dos commits (código + handoff). Atualizar prontidão.

    Depois: atribuição OSM completa (S53d) + atribuição Esri completa, teste .jks, review final.

Não esquecer:

    Licença Esri (S57c/S57f) — bloqueador não-código para monetização.

    file_picker — reativar quando o ecossistema migrar para AGP 9 (flutter/flutter#180137).

    material.dart → material_ui.dart — dívida do ecossistema (S56d).

SEÇÃO 12 — RESUMO EXECUTIVO PARA A S58

Primeiro: git status (S48e). Esperado: limpo em 6231e35, origin/main em d4d7040.

Segundo: confirmar com o usuário se pusha antes ou depois de validar (recomendação: depois).

Terceiro: etapas 2.2 e 2.3 (2 arquivos, ~2 linhas cada, código completo, analyze + commit a cada uma). Depois build + validação no Redmi (toggle satélite, tempo com fallback, pace/velocidade, layout). Depois push.

Não esquecer:

    Licença Esri (S57c/S57f).

    Atribuição OSM completa (S53d).

    Teste .jks.

    file_picker (AGP 9).

    material.dart → material_ui.dart (S56d).

O que NÃO fazer:

    Reconstruir arquivo a partir de Select-String (S47a).

    Assumir AuthService.instance (S47b).

    Rodar pytest sem container (S47c).

    Confiar no handoff sem git log/git status (S48e).

    Usar Get-Content -Skip no PS 5.1 (S50a).

    Usar attributionBuilder no TileLayer (S53d).

    Assumir que a faixa "DEBUG" é bug (S53e).

    Usar dart.exe com caminho completo (S54).

    Tentar adb install/adb uninstall (S54e).

    Assumir que o IgnorePointer do S54a existe no código (S56c — não existe).

    Tentar adicionar line_animator (S56b — conflito de dependência).

    Trocar material.dart por material_ui.dart agora (S56d).

    Rodar Copy-Item do APK sem conferir Test-Path (S56).

    Trocar a URL do Esri de {z}/{y}/{x} para {z}/{x}/{y} (S57c — a ordem do Esri é diferente e é intencional).

    Pushar os commits da S57 antes de validar no Redmi (recomendação: depois).

Regra de ouro: não tenho acesso ao disco. Pedir Get-Content inteiro. Nunca inventar caminho. Nunca reescrever arquivo não recebido.
Percentual de prontidão (acordo 4 — entrega após o handoff)
Área	% atual	Estimativa até "pronto para submeter"
Backend	~95%	inalterado (180 testes, ruff, prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,5%	inalterado em relação à S56. Tela cheia validada; toggle satélite/tempo/pace commitado mas não validado no Redmi (S58). Upload GPX/FIT indisponível.
Bloqueadores não-código	~20%	piorou em relação à S56 (~25%): licença Esri adiciona bloqueador novo para monetização (S57c/S57f). Contas Google Play/Apple e keystore OK.
MVP consolidado	~95%	inalterado. Falta validação do satélite/tempo/pace (S58) + atribuição OSM (S53d) + review final.

Estimativa até "pronto para submeter": ~0,9 sessão (2.2 + 2.3 + build + validação ~0,2; OSM ~0,1; .jks ~0,1; review final ~0,5). Bloqueador novo para monetização: licença Esri (S57c/S57f).