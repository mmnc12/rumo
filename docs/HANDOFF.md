HANDOFF — SESSÃO 58 (para a Sessão 59)
SEÇÃO 0 — LEIA PRIMEIRO (contexto operacional)

Regra de ouro (S21–S58, inalterada): Você não tem acesso ao disco do usuário. Toda informação chega por Get-Content -Encoding UTF8 ou saída de comando. Nunca inventar caminho. Nunca reescrever arquivo não recebido. Se precisar, pedir e esperar.
Acordos da Sessão 58 (registrados no início e mantidos)

    Seguir as recomendações do assistente como plano padrão. Se recomendar A em vez de B, o plano é A. Para B, o usuário diz explicitamente. Reforçado na S58: "sempre faremos o que você recomendar".

    Código sempre completo, mesmo em alteração parcial. Nada de diff parcial, nada de "… (resto igual)". Regra S47a continua: não reconstruir arquivo a partir de pedaço.

    Handoff completo ao chegar em 70–80% do contexto. Não esperar 90%. Na S58, o handoff foi feito em ~75%.

    Percentual de prontidão ao final do chat, depois do handoff (Seção 10).

    Aviso de limite do chat (mensurável) + declaração de que o limite do site/IA NÃO é mensurável. O usuário pediu explicitamente na S57 que o assistente avise se o chat for acabar no meio do código. Resposta registrada na S58: o limite do chat é mensurável (dispara handoff em 70–80%); o limite do site/IA não é mensurável pelo assistente; a mitigação é commit a cada etapa validada, para que nada se perca se o site cortar.

Regras críticas mantidas (S47–S57)

S47a–g (auth, pytest, Docker, ApiException, AuthService); S48a–e (leitura em partes, friendlyErrorMessage, verificar antes de assumir); S49a–d; S50a–e (Get-Content -Skip no Select-Object, nunca no Get-Content); S51a–f; S52a–g; S53a–f; S54a–g; S55a–g (keystore, file_picker removido, Flutter 3.50.1, AGP 9); S56a–e (replay inline validado, line_animator descartado, correção do IgnorePointer, warning material.dart, tela cheia solicitada); S57a–f (tela cheia validada, toggle satélite/tempo/pace commitados, etapas 2.2/2.3 pendentes).
Adições S58 (NOVAS — esta sessão)

    S58a — Etapa 2.2 commitada (b8698ab): ActivityReplayPage (activity_replay_page.dart) ganhou os params paceLabel (String?) e avgSpeedMps (double?) no construtor e repassa os dois ao ActivityReplay. Retrocompatível (ambos opcionais, default null).

    S58b — Etapa 2.3 commitada (dddf099): activity_detail_page.dart — o Navigator.push do botão "▶ Reproduzir" (dentro do _buildTrackSection) passou a passar paceLabel: _activity?.paceLabel e avgSpeedMps: _activity?.avgSpeedMps ao ActivityReplayPage. Comentário [Sessão 58] adicionado acima do if (track.hasPolyline).

    S58c — Validação no Redmi (S58): OK. "Tudo aconteceu como esperado em 2D fixo" — toggle satélite, tempo com fallback, pace/velocidade, layout spaceEvenly. A feature de satélite/tempo/pace está FECHADA e VALIDADA.

    S58d — Push dos 7 commits da S57/S58 (dc92de0 → dddf099) para origin/main. Confirmado: d4d7040..dddf099 main -> main. origin/main agora está em dddf099.

    S58e — Atribuição completa OSM/Esri commitada (b765f2a): activity_replay.dart — a atribuição mínima (Text 9px no canto inferior direito, S57d) foi substituída por RichAttributionWidget (do flutter_map, sem import novo) dentro do FlutterMap.children, com alignment: AttributionAlignment.bottomRight, showFlutterMapAttribution: false, attributions: [TextSourceAttribution(_satellite ? _esriAttribution : _osmAttribution)]. Um único widget que troca o conteúdo conforme o modo OSM/Esri (recomendação registrada na S58). onTap (abrir licença do provedor) ficou de fora para não introduzir url_launcher sem confirmar o pubspec.yaml.

    S58f — PENDENTE para a S59 (prioridade 1): build release + validação no Redmi da atribuição completa (commit b765f2a) + push do commit b765f2a (NÃO pushado ainda — o usuário disse "ainda não fiz o push"). Roteiro: ⓘ no canto inferior direito, expande ao tocar, mostra "© OpenStreetMap contributors" (OSM) ou "Esri, Maxar, Earthstar Geographics" (Esri), sem crédito "flutter_map", não briga com toggle/X/rodapé. Se validar → git push (sobe b765f2a + o commit do handoff S58).

    S58g — Esclarecimento sobre o 3D/Flyover do Strava: o efeito "360 graus" é o Flyover 3D do Strava (câmera com pitch/bearing dinâmicos, sobrevoo da rota), exclusivo do app Strava, exige assinatura paga (Strava Premium), em beta. O Rumo em 2D funciona do mesmo jeito (replay animado, marcador, tempo, pace, distância, satélite, atribuição). O Rumo PODE implementar 3D no flutter_map SEM PAGAR NADA (o 3D do Strava é pago para o Strava, não para o Rumo). É feature nova (~1–2 sessões, risco médio), não ajuste.

    S58i — PEDIDO ATIVO DO USUÁRIO (S58): Rumo em 3D estilo Strava Flyover. Registrado após o usuário testar no Redmi e confirmar que "ainda está 2D": "tem como colocar o Rumo em 3D semelhante ao Strava". Tecnicamente possível no flutter_map (pitch/bearing/animateCamera), sem pagar nada. Feature nova (~1–2 sessões, risco médio). Backlog pós-release (Seção 8.2). NÃO é bloqueador. Decidir na S59 se prioriza antes ou depois do release.

    S58h — Backlog da S59 detalhado na Seção 8.2.

SEÇÃO 1 — TL;DR para quem chega agora

Estado do repo no fim da S58: HEAD == b765f2a (atribuição completa). Working tree limpo. origin/main está em dddf099 — o commit b765f2a (atribuição) ainda NÃO foi pushado (o usuário disse "ainda não fiz o push"). O commit do handoff S58 (este arquivo) também não foi commitado ainda — vai ser commitado na S59, junto com o push da atribuição.

O que a S58 fez

    Confirmou o estado do repo (6231e35, origin/main d4d7040, docs/HANDOFF.md modificado). O handoff da S57 foi commitado (66d091f).

    Leu activity_replay_page.dart (68 linhas, 1 parte).

    Etapa 2.2 — commit b8698ab: ActivityReplayPage ganhou paceLabel (String?) e avgSpeedMps (double?) no construtor e repassa ao ActivityReplay.

    Leu activity_detail_page.dart (676 linhas, 3 partes).

    Etapa 2.3 — commit dddf099: activity_detail_page.dart — Navigator.push do botão "▶ Reproduzir" passa paceLabel e avgSpeedMps ao ActivityReplayPage.

    Validou no Redmi (S58c): "tudo aconteceu como esperado em 2D fixo". Feature de satélite/tempo/pace FECHADA e VALIDADA.

    Push dos 7 commits (dc92de0 → dddf099) para origin/main (S58d). Confirmado.

    Leu activity_replay.dart (503 linhas, 2 partes).

    Atribuição completa — commit b765f2a: RichAttributionWidget substitui a atribuição mínima (Text 9px). Um único widget que troca OSM/Esri conforme o modo.

    Registrou o pedido ativo do 3D (S58i) após o usuário testar no Redmi e confirmar que "ainda está 2D".

    Handoff (esta sessão): feito em ~78% de contexto, antes de partir para o build+validação da atribuição, para não morrer no meio do código (acordo 3).

O que a S58 NÃO fez (fica para a S59)

    Build release + validação no Redmi da atribuição completa (b765f2a). ⚠️ PRIORIDADE 1.

    Push do commit b765f2a (atribuição) — NÃO pushado. Recomendação: depois de validar no Redmi.

    Commit do handoff S58 (este arquivo) — vai ser commitado na S59, junto com o push.

    Decidir se o 3D (S58i) é priorizado antes ou depois do release. Recomendação: depois.

    Teste de restauração do .jks — pendente.

    Review final do release — pendente.

    Backlog pós-release: Flyover 3D (S58i — PEDIDO ATIVO), replay fiel com pace variável (Opção B), replay no web, marcador com seta, file_picker (AGP 9), material.dart → material_ui.dart (S56d).

Ação imediata da S59
powershell

cd D:\Rumo
git log --oneline -5
git status --short --untracked-files=all

Esperado: HEAD == b765f2a, origin/main == dddf099 (1 commit à frente: b765f2a atribuição), working tree limpo (ou com docs/HANDOFF.md modificado se o handoff S58 não foi commitado ainda — nesse caso, commitar primeiro). Depois, seguir a Seção 8.2 para o build+validação da atribuição.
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

Git ao fim da S58
text

b765f2a (HEAD -> main) feat(mobile): atribuicao completa OSM/Esri via RichAttributionWidget (Sessao 58)
dddf099 (origin/main) feat(mobile): detalhe passa paceLabel e avgSpeedMps ao ActivityReplayPage (Sessao 58)
b8698ab feat(mobile): ActivityReplayPage repassa paceLabel e avgSpeedMps ao ActivityReplay (Sessao 58)
66d091f docs: handoff da Sessao 57 (tela cheia validada, toggle satelite/tempo/pace commitados, etapas 2.2/2.3 pendentes)
6231e35 feat(mobile): replay com toggle satelite (Esri), tempo com fallback e pace/velocidade no rodape (Sessao 57)
0bf9254 feat(mobile): botao Reproduzir abre ActivityReplayPage em tela cheia (remove inline) (Sessao 57)
8de1aa8 feat(mobile): ActivityReplayPage (tela cheia do replay estilo Strava) (Sessao 57)
dc92de0 feat(mobile): ActivityReplay aceita borderRadius (tela cheia passa 0) (Sessao 57)
d4d7040 (origin/main antes do push da S58) docs: handoff da Sessao 56

Atenção: origin/main está em dddf099. O commit b765f2a (atribuição) NÃO foi pushado. Push pendente para a S59, após validação no Redmi da atribuição. O commit do handoff S58 (este arquivo) também está pendente (será feito na S59).
SEÇÃO 3 — O QUE FOI FEITO NA SESSÃO 58 (detalhado)
3.1 Commit do handoff da S57 (66d091f)

Arquivo: docs/HANDOFF.md. O handoff da S57 estava modificado no working tree (não commitado). Commitado no início da S58:

powershell
git add docs/HANDOFF.md
git commit -m "docs: handoff da Sessao 57 (tela cheia validada, toggle satelite/tempo/pace commitados, etapas 2.2/2.3 pendentes)"

3.2 Etapa 2.2 — activity_replay_page.dart (b8698ab)

Arquivo: mobile/lib/pages/activity_replay_page.dart (68 → 88 linhas, editado).

Mudanças:

    Novos campos: final String? paceLabel; e final double? avgSpeedMps; no construtor (opcionais, default null — retrocompatível).

    ActivityReplay(...) no build passou a receber paceLabel: paceLabel, e avgSpeedMps: avgSpeedMps,.

    Doc comment da classe ganhou parágrafo [Sessão 58] explicando o repasse.

Retrocompatível: os dois params são opcionais, então o uso atual (que não passa nada) continua compilando e funcionando igual. O detalhe (etapa 2.3) é quem passa os valores.
3.3 Etapa 2.3 — activity_detail_page.dart (dddf099)

Arquivo: mobile/lib/pages/activity_detail_page.dart (676 linhas, editado, 7 inserções / 2 deleções).

Mudança cirúrgica: no _buildTrackSection, dentro do TextButton.icon(onPressed: ...) do botão "▶ Reproduzir", o Navigator.push passou a passar:

dart
paceLabel: _activity?.paceLabel,
avgSpeedMps: _activity?.avgSpeedMps,

logo abaixo do title:. Comentário [Sessão 58] Repassa paceLabel e avgSpeedMps (etapa 2.3)... adicionado acima do if (track.hasPolyline). Nada mais foi tocado.
3.4 Validação no Redmi (S58c)

Build a partir de dddf099 (antes da atribuição). APK em android\app\build\outputs\apk\release\app-release.apk (copiado manualmente — S56). Instalação manual no Redmi.

Resultado: "tudo aconteceu como esperado em 2D fixo". Toggle satélite OK, tempo com fallback OK, pace/velocidade OK, layout spaceEvenly OK. A feature de satélite/tempo/pace está FECHADA e VALIDADA.
3.5 Push dos 7 commits (S58d)

git push → d4d7040..dddf099 main -> main. 40 objetos, 18.40 KiB. Confirmado: origin/main agora em dddf099. Os 7 commits da S57/S58 subiram juntos (dc92de0, 8de1aa8, 0bf9254, 6231e35, 66d091f, b8698ab, dddf099).
3.6 Atribuição completa OSM/Esri (b765f2a)

Arquivo: mobile/lib/widgets/activity_replay.dart (503 linhas, editado, 25 inserções / 22 deleções).

Mudança: no _buildMap, o bloco Positioned(right: 4, bottom: 4, ...) da atribuição mínima (Text 9px, S57d) foi REMOVIDO e substituído por RichAttributionWidget (do flutter_map, sem import novo) dentro do FlutterMap.children, antes do Positioned do toggle:

dart
RichAttributionWidget(
  alignment: AttributionAlignment.bottomRight,
  showFlutterMapAttribution: false,
  attributions: [
    TextSourceAttribution(
      _satellite ? _esriAttribution : _osmAttribution,
    ),
  ],
),

Decisões:

    Um único RichAttributionWidget que troca o conteúdo conforme o modo OSM/Esri (recomendação registrada na S58: menos código duplicado, menos estado).

    showFlutterMapAttribution: false esconde o crédito padrão ao pacote flutter_map (não queremos).

    alignment: AttributionAlignment.bottomRight mantém o canto inferior direito (mesmo lugar da atribuição mínima, não briga com toggle no topo direito nem com X no topo esquerdo).

    onTap (abrir licença do provedor) ficou de fora para não introduzir url_launcher sem confirmar o pubspec.yaml. A atribuição em texto já cumpre o ToS (crédito visível, não necessariamente clicável). Se quiser o link, confirmar se url_launcher já está no pubspec e adicionar numa etapa seguinte.

    O RichAttributionWidget se posiciona sozinho no canto inferior direito (via Align interno) — não precisa de Positioned externo.

As constantes _osmAttribution e _esriAttribution continuam (são usadas pelo RichAttributionWidget). O resto do arquivo — initState, _computeDistances, _onStatusChanged, dispose, _togglePlay, _onSpeedChanged, _onSliderChanged, _toggleSatellite, build, _buildControls, _buildMetric, _buildSpeedChips, _formatElapsed, _formatPaceOrSpeed, _formatDistance, _buildSnapshot, _ReplaySnapshot, e o Positioned do toggle — idêntico ao arquivo da S57.
SEÇÃO 4 — CONTRATOS DO BACKEND (INALTERADOS)

Nenhuma mudança no backend desde S39. 180 testes passando. Contratos: POST /auth/register (público, 3/hour), PUT /users/me, ApiException.message, 401 sem revogação.

O replay não tocou no backend. A Opção A (velocidade constante) usa só a geometria que o TrackResponse já devolve. O ActivityTrack continua sem timestamp por ponto. A Opção B (pace variável, timestamp por ponto) fica no backlog pós-release (exigiria mudar parser GPX/FIT + TrackResponse + ActivityTrack.fromJson + o replay — ~2–3 sessões, risco médio em prod).

O Activity (mobile) expõe durationS, distanceM, elevationGainM, calories, avgPaceSPerKm, avgSpeedMps, bbox, e getters paceLabel, durationLabel, distanceLabel, caloriesLabel, startedAtLabel. Confirmado na S57 (activity.dart, 189 linhas).
SEÇÃO 5 — TESTE MANUAL — STATUS NA S58
#	Fluxo	Status
7.1–7.10	Item 7 completo (S53)	✅ Validado
—	Fix toque no mapa (S54a)	✅ Validado no Redmi (mecanismo real: activity_card.dart, não IgnorePointer — S56c)
—	Item 8 (ícone + splash)	✅ Validado visualmente
—	Item 10 (build release assinado)	✅ Validado no Redmi (faixa DEBUG sumiu)
—	Upload de GPX/FIT	⚠️ Indisponível (file_picker removido, S55d)
—	Replay animado inline (S56a)	✅ Validado no Redmi (S56) — código removido na S57
—	Replay em tela cheia (S57a)	✅ Validado no Redmi (S57)
—	Toggle OSM ↔ Esri (S57d)	✅ Validado no Redmi (S58c)
—	Tempo com fallback (S57d)	✅ Validado no Redmi (S58c)
—	Pace/velocidade no rodapé (S57d)	✅ Validado no Redmi (S58c)
—	Ajuste visual do rodapé (S57d)	✅ Validado no Redmi (S58c)
—	Atribuição OSM/Esri completa (S58e)	⚠️ Commitado (b765f2a), NÃO validado no Redmi (S59)
—	Push do commit b765f2a (atribuição)	❌ Pendente (S59, após validação)
—	Flyover 3D (S58i)	❌ Pedido ativo registrado, backlog pós-release (S60+)
—	Teste de restauração do .jks	❌ Pendente (S59)
—	Review final do release	❌ Pendente (S59)
SEÇÃO 6 — COMMITS PENDENTES / ESTADO DO REPO

Estado no início da S59:
powershell

cd D:\Rumo
git log --oneline -5
git status --short --untracked-files=all

Esperado: HEAD == b765f2a (atribuição), origin/main == dddf099 (1 commit à frente: b765f2a), working tree limpo (ou docs/HANDOFF.md modificado se o handoff S58 não foi commitado ainda).

Commit deste handoff (quando colar em docs/HANDOFF.md, na S59):
powershell

cd D:\Rumo
git add docs/HANDOFF.md
git commit -m "docs: handoff da Sessao 58 (atribuicao completa commitada, etapas 2.2/2.3 validadas e pushadas, 3D como pedido ativo)"
git push

Atenção: o git push acima empurra b765f2a (atribuição) + o commit do handoff S58. Se quiser pushar só a atribuição antes do handoff, use git push origin b765f2a:main (ou faça o push depois de validar a atribuição no Redmi, como recomendado).

Push do commit b765f2a (atribuição) — após validação no Redmi na S59:
powershell

cd D:\Rumo
git push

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
# Esperado: 1 issue (deprecated_member_use do material.dart, conhecido — S56d)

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
Copy-Item "D:\Rumo\mobile\android\app\build\outputs\apk\release\app-release.apk" "$env:USERPROFILE\Desktop\rumo-atribuicao-test.apk" -Force
# Depois: arrastar o APK da Área de Trabalho para o celular e instalar manualmente

Leitura de arquivos: <250 linhas: Get-Content <arquivo> -Encoding UTF8; 250–600: 2 partes (| Select-Object -First 250 e | Select-Object -Skip 250); 600+: 3 partes. NUNCA Get-Content arquivo -Skip N (S50a).
SEÇÃO 8 — DÍVIDAS TÉCNICAS E BACKLOG DETALHADO
8.1 Fechadas na S58

    Etapa 2.2 (b8698ab) — ActivityReplayPage repassa paceLabel/avgSpeedMps. ✅

    Etapa 2.3 (dddf099) — detalhe passa paceLabel/avgSpeedMps no Navigator.push. ✅

    Validação no Redmi das 3 etapas (2.1 + 2.2 + 2.3) — toggle satélite, tempo com fallback, pace/velocidade, layout. ✅ "Tudo aconteceu como esperado em 2D fixo".

    Push dos 7 commits da S57/S58 (dc92de0 → dddf099) para origin/main. ✅

    Atribuição completa OSM/Esri (b765f2a) — RichAttributionWidget substitui a atribuição mínima. ✅ Commitado (validação pendente na S59).

    Handoff feito em ~78% de contexto. ✅

8.2 Abertas / pendentes (S59)

Prioridade 1 — Fechar a atribuição completa. ~0,1 sessão.

    Build release + validação no Redmi do commit b765f2a. Roteiro: ⓘ no canto inferior direito (RichAttributionWidget), expande ao tocar, mostra "© OpenStreetMap contributors" (OSM) ou "Esri, Maxar, Earthstar Geographics" (Esri), sem crédito "flutter_map" (showFlutterMapAttribution: false), não briga com toggle (topo direito), X (topo esquerdo) nem rodapé de controles. Regressão rápida: toggle, tempo, pace, layout continuam iguais. Ponto de atenção: o RichAttributionWidget por padrão mostra ⓘ expansível (não texto sempre visível) — é o comportamento esperado do flutter_map, não é bug. Se o usuário achar que "some demais", ajustar para texto sempre visível (popupInitialDisplayDuration ou TextSourceAttribution direto) numa etapa seguinte.

    Se validar: git push (sobe b765f2a + commit do handoff S58). Se falhar: fix (código completo, S47a) → commit → rebuild → validação → push.

Prioridade 2 — Decidir sobre o 3D (S58i). O usuário pediu explicitamente ("tem como colocar o Rumo em 3D semelhante ao Strava"). Recomendação do assistente: registrar como backlog pós-release e NÃO priorizar antes do release. Motivo: o release está a ~0,7 sessão de fechar; o 3D é feature nova, risco médio, mexe no ActivityReplay já validado; o 2D já entrega o valor. Se o usuário quiser 3D ANTES do release, ele precisa dizer explicitamente na S59 (o plano muda, custo ~1–2 sessões de adiamento). Decisão fica para a S59.

Prioridade 3 — Teste de restauração do .jks. ~0,1 sessão. Extrair do .rar, rodar keytool -list -v, confirmar SHA256 81:C8:....

Prioridade 4 — Review final do release. ~0,5 sessão. Build release + teste no Redmi.

Prioridade 5 — Reativar o file_picker quando o ecossistema Flutter/plugin migrar para AGP 9 (issue flutter/flutter#180137). Restaurar file_picker: ^13.3.3 no pubspec e o upload_page.dart original (commit c0ce0dd).

Prioridade 6 — Migração material.dart → material_ui.dart (S56d). Dívida do ecossistema. Só quando o Flutter estabilizar a API do material_ui. Não fazer agora.

Backlog pós-release — Flyover 3D (estilo Strava Flyover). PEDIDO ATIVO DO USUÁRIO (S58i), registrado após teste no Redmi ("ainda está 2D"): "tem como colocar o Rumo em 3D semelhante ao Strava". Câmera com pitch (inclinação) e bearing (rotação) dinâmicos, sobrevoo da rota acompanhando o rumo. O flutter_map suporta tilt/bearing e animateCamera/easeTo — tecnicamente possível SEM PAGAR NADA (o 3D do Strava é pago para o Strava, não para o Rumo; o Rumo pode implementar 3D de graça). ~1–2 sessões, risco médio (mexe no ActivityReplay já validado — cuidado para não regredir o 2D). NÃO é bloqueador do release. Decidir na S59 se entra no roadmap pós-release ou se é priorizado antes do release (recomendação: pós-release).

Backlog pós-release — Replay fiel com pace variável (Opção B). Exige timestamp por ponto no ActivityTrack + parser GPX/FIT + TrackResponse. ~2–3 sessões, risco médio em prod.

Backlog pós-release — Replay no web. Sessão separada. O ActivityReplay é puro Dart (sem código nativo), então deve funcionar no web, mas precisa validar o flutter_map web.

Backlog pós-release — Marcador com seta orientada pelo heading (em vez de círculo). Refinamento visual.

Backlog pós-release — Licença Esri. Antes de monetizar o Rumo, revisar a licença do Esri World Imagery (uso gratuito só para apps sem receita e <1M tiles/mês) ou trocar de provedor (MapTiler/Mapbox com chave gratuita). Registrar como bloqueador não-código para o lançamento comercial.
8.3 (Histórico) Replay animado — visão técnica da S55/S56

A Opção A (velocidade constante) foi executada nas S56 (inline), S57 (tela cheia + satélite + tempo + pace) e S58 (etapas 2.2/2.3 + atribuição completa). A Opção B (pace variável) permanece no backlog pós-release.
8.4 Visão técnica do build + validação da atribuição (para a S59)

Build release (Seção 7). Roteiro de teste no Redmi:

1. Modo OSM (padrão): abrir o replay em tela cheia → no canto inferior direito deve aparecer o ⓘ do RichAttributionWidget. Ao tocar, expande e mostra "© OpenStreetMap contributors".

2. Modo Esri (toggle): tocar no botão do topo direito (satélite) → o ⓘ deve mostrar "Esri, Maxar, Earthstar Geographics" ao expandir.

3. Sem crédito "flutter_map": o ⓘ expandido NÃO deve mostrar a linha padrão do pacote flutter_map.

4. Posição: o ⓘ não deve brigar com o toggle (topo direito), com o X (topo esquerdo) nem com o rodapé de controles. Deve ficar no canto inferior direito, acima do rodapé de controles.

5. Regressão rápida: toggle satélite, tempo, pace/velocidade, layout do rodapé continuam iguais.

Ponto de atenção — comportamento esperado do RichAttributionWidget:

    Por padrão, o RichAttributionWidget mostra o ⓘ que expande ao tocar (não é texto sempre visível). Isso é o comportamento padrão do flutter_map e o que a maioria dos apps faz. NÃO é bug se o usuário não ver o texto de atribuição sem tocar no ⓘ.

    Se o usuário achar que o ⓘ "some demais" (usuário não percebe que há atribuição), ajustar para texto sempre visível numa etapa seguinte (popupInitialDisplayDuration ou TextSourceAttribution direto).

SEÇÃO 9 — PEDIDO EXPLÍCITO DO USUÁRIO (histórico + S58)

    S21–S57: acordos mantidos. S57 — tela cheia executada e validada (S57a). S57b — pedido de satélite/tempo/pace/ajuste visual, executado na 2.1 (S57d), fechado nas 2.2/2.3 (S58a/S58b) e validado no Redmi (S58c). ✅

    S58 — pedido executado: etapas 2.2 e 2.3 + validação no Redmi + push. ✅

    S58 — pedido novo (S58i): o usuário indagou sobre o Flyover 3D do Strava e, após testar no Redmi ("ainda está 2D"), pediu explicitamente: "tem como colocar o Rumo em 3D semelhante ao Strava". Resposta registrada: SIM, tecnicamente possível no flutter_map (pitch/bearing/animateCamera), SEM PAGAR NADA — o 3D do Strava é pago para o Strava, não para o Rumo. É feature nova (~1–2 sessões, risco médio), não ajuste. Registrado como PEDIDO ATIVO no backlog pós-release (Seção 8.2). NÃO é bloqueador do release. Decidir na S59 se prioriza antes ou depois do release (recomendação: depois).

    S58 — pedido de status do limite + handoff: ao perceber o contexto em ~78%, o assistente parou o build+validação da atribuição e escreveu este handoff (acordo 3). O usuário disse "ainda não fiz o push" — o push do commit b765f2a (atribuição) fica para a S59, após validação no Redmi.

    S58 — reforço de acordo: "sempre faremos o que você recomendar". Acordo permanente mantido.

SEÇÃO 10 — PERCENTUAL DE PRONTIDÃO DO PROJETO (fim da Sessão 58)
Área	%	Observação
Backend	~95%	inalterado (180 testes, ruff; prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,7%	subiu em relação à S57 (~99,5%): satélite/tempo/pace validados no Redmi (S58c) e atribuição completa commitada (S58e). Upload de GPX/FIT continua indisponível (file_picker removido). Falta validação da atribuição no Redmi (S59).
Bloqueadores não-código	~20%	inalterado em relação à S57: licença Esri (bloqueador para monetização futura), contas Google Play/Apple e keystore OK.
MVP consolidado	~96%	subiu em relação à S57 (~95%): satélite/tempo/pace validados + atribuição completa commitada. Falta validação da atribuição no Redmi (S59) + teste .jks + review final.

Estimativa até "pronto para submeter":

    Build + validação da atribuição no Redmi + push: ~0,1 sessão.

    Teste de restauração do .jks: ~0,1 sessão.

    Review final (build release + teste no Redmi): ~0,5 sessão.

    Total: ~0,7 sessão.

Bloqueadores não-código para o lançamento comercial (além dos já conhecidos):

    Licença Esri World Imagery (S57c/S57f) — revisar antes de monetizar ou trocar de provedor.
SEÇÃO 11 — BACKLOG DA SESSÃO 59 (planejamento)

Base: repo em b765f2a. Working tree limpo (ou com docs/HANDOFF.md modificado se o handoff S58 não foi commitado). origin/main em dddf099 (1 commit atrás: b765f2a atribuição não pushado).

Ordem sugerida:

    Verificar git status (S48e): git log --oneline -5 + git status --short --untracked-files=all. Esperado: HEAD == b765f2a, origin/main == dddf099, working tree limpo (ou docs/HANDOFF.md modificado — se sim, commitar o handoff S58 primeiro: git add docs/HANDOFF.md + git commit -m "docs: handoff da Sessao 58 (...)").

    Build release + validação no Redmi da atribuição completa (b765f2a). Roteiro da Seção 8.4. Testar: ⓘ no canto inferior direito, expande ao tocar, mostra OSM ou Esri conforme o modo, sem crédito "flutter_map", não briga com toggle/X/rodapé. Regressão rápida.

    Se validar: git push (sobe b765f2a + commit do handoff S58). Atualizar prontidão. Se falhar: fix (código completo, S47a) → commit → rebuild → validação → push.

    Decidir com o usuário sobre o 3D (S58i): priorizar antes ou depois do release? Recomendação: depois. Se o usuário quiser antes, planejar sessão dedicada (~1–2 sessões, risco médio).

    Depois: teste de restauração do .jks, review final.

Não esquecer:

    Licença Esri (S57c/S57f) — bloqueador não-código para monetização.

    Flyover 3D — PEDIDO ATIVO do usuário (S58i). Backlog pós-release, NÃO bloqueador. Decidir na S59 se prioriza.

    file_picker — reativar quando o ecossistema migrar para AGP 9 (flutter/flutter#180137).

    material.dart → material_ui.dart — dívida do ecossistema (S56d).

SEÇÃO 12 — RESUMO EXECUTIVO PARA A S59

Primeiro: git status (S48e). Esperado: limpo em b765f2a, origin/main em dddf099 (1 commit à frente). Se docs/HANDOFF.md estiver modificado, commitar o handoff S58 primeiro.

Segundo: build release + validação no Redmi da atribuição completa (b765f2a). Roteiro da Seção 8.4: ⓘ no canto inferior direito, expande ao tocar, mostra OSM/Esri conforme o modo, sem crédito "flutter_map", não briga com toggle/X/rodapé. Se validar → push (sobe b765f2a + handoff S58).

Terceiro: decidir com o usuário sobre o 3D (S58i — pedido ativo). Recomendação: pós-release. Se o usuário quiser antes, planejar sessão dedicada.

Quarto: teste do .jks, review final.

Não esquecer:

    Licença Esri (S57c/S57f).

    Flyover 3D — PEDIDO ATIVO do usuário (S58i), NÃO bloqueador. Decidir na S59.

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

    Pushar o commit b765f2a (atribuição) antes de validar no Redmi (recomendação: depois).

    Introduzir url_launcher sem confirmar o pubspec.yaml (S58e — onTap da atribuição ficou de fora por isso).

    Priorizar o 3D (S58i) antes de fechar o release sem o usuário pedir explicitamente (recomendação: pós-release).

Regra de ouro: não tenho acesso ao disco. Pedir Get-Content inteiro. Nunca inventar caminho. Nunca reescrever arquivo não recebido.
Percentual de prontidão (acordo 4 — entrega após o handoff)
Área	% atual	Estimativa até "pronto para submeter"
Backend	~95%	inalterado (180 testes, ruff, prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,7%	subiu em relação à S57 (~99,5%): satélite/tempo/pace validados no Redmi (S58c); atribuição completa commitada (S58e). Upload GPX/FIT indisponível. Falta validação da atribuição no Redmi (S59).
Bloqueadores não-código	~20%	inalterado: licença Esri (monetização), contas Google Play/Apple e keystore OK.
MVP consolidado	~96%	subiu em relação à S57 (~95%): satélite/tempo/pace validados + atribuição completa commitada. Falta validação da atribuição no Redmi (S59) + teste .jks + review final.

Estimativa até "pronto para submeter": ~0,7 sessão (build+validação da atribuição ~0,1; .jks ~0,1; review final ~0,5). Bloqueador não-código para monetização: licença Esri (S57c/S57f).