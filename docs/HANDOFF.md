Handoff da Sessão 62 (para a Sessão 63)
SEÇÃO 0 — LEIA PRIMEIRO (contexto operacional)

Regra de ouro (S21–S62, inalterada): Você não tem acesso ao disco do usuário. Toda informação chega por Get-Content -Encoding UTF8 ou saída de comando. Nunca inventar caminho. Nunca reescrever arquivo não recebido. Se precisar, pedir e esperar.

Acordos mantidos (S21–S62):

    Seguir as recomendações do assistente como plano padrão. Se recomendar A em vez de B, o plano é A. Para B, o usuário diz explicitamente. Reforçado na S60: "sempre vamos fazer o que você recomendar".

    Código sempre completo, mesmo em alteração parcial. Nada de diff parcial, nada de "… (resto igual)". Regra S47a mantida: não reconstruir arquivo a partir de pedaço.

    Handoff completo ao chegar em 70–80% do contexto. Não esperar 90%.

    Percentual de prontidão ao final do chat, depois do handoff (acordo 4).

    Aviso de limite do chat (mensurável) + declaração de que o limite do site/IA NÃO é mensurável. Registrado na S59, reforçado na S60. O limite do chat é mensurável (dispara handoff em 70–80%); o limite do site/IA não é mensurável pelo assistente; a mitigação é commit a cada etapa validada, para que nada se perca se o site cortar.

    [S61] Quando o comando for PowerShell, colocar no bloco powershell, não em text. Usuário pediu explicitamente na S61.

    [S62] Aviso preventivo antes de bloco grande de código (S62a): todo bloco que pode ser cortado pelo limite do chat deve ser anunciado antes ("vai ser grande; se o contexto apertar, faça o handoff antes"). Isso evita o "chat acabou no meio do código" (pedido explícito do usuário na S62). Reforçada a separação: limite do chat (mensurável, aviso) vs limite do site/IA (não mensurável, mitigado por commit a cada etapa validada).

Regras críticas mantidas (S47–S61): S47a–g, S48a–e, S49a–d, S50a–e (Get-Content -Skip no Select-Object, nunca no Get-Content), S51a–f, S52a–g, S53a–f, S54a–g, S55a–g, S56a–e, S57a–f, S58a–i, S59a–h, S60a–f, S61a–e.

Adições S62 (NOVAS):

    S62a — Aviso preventivo antes de bloco grande de código + separação explícita entre limite do chat (mensurável) e limite do site/IA (não mensurável). Pedido do usuário: "ontem o chat acabou no meio do código; gostaria que você avisasse se caso isso for ocorrer, não estou falando apenas do limite do chat, mas sim o limite do site (IA)". Resposta registrada: o limite do chat é mensurável e eu aviso; o limite do site/IA não é mensurável e eu não consigo avisar — mitigação é commit a cada etapa validada. Compromisso: anunciar antes de bloco grande.

    S62b — http: ^1.6.0 já está no pubspec.yaml (linha 15). S61e resolvido. Não precisa adicionar nem rodar pub get por causa disso.

    S62c — Solução definitiva do satélite Esri implementada e VALIDADA no Redmi: _EsriFallbackTileProvider + _EsriFallbackImageProvider + _cropAndScale com recorte real (ui.Image + Canvas + drawImageRect), detecção de placeholder por 2521 bytes, fallback ancestral até 8 níveis, cache LRU de 64 entradas, transparente 1×1 quando nenhum ancestral tem dados. O cinza "Map data not yet available" sumiu no replay (tela cheia). Atenção: o mapa do detalhe da atividade (activity_detail_page.dart) ainda usa o TileLayer padrão (NetworkTileProvider) — o cinza continua lá no detalhe. O TileProvider personalizado só foi plugado no ActivityReplay. Se o usuário quiser o cinza sumindo também no detalhe, é uma pendência para a S63 (pluggar o provider no TileLayer do detalhe ou extrair o provider para um arquivo compartilhado).

    S62d — Diagnóstico do bearing (rotação 2D): o botão explore estava escondido atrás do X da ActivityReplayPage (mesma posição top: 8, left: 8); movido para top: 56, left: 8 e ficou visível. O _toggleFollowBearing só chamava moveAndRotate ao desligar, não ao ligar — corrigido. O moveAndRotate(point, 15, bearing) forçava zoom 15 e o roteiro diminuía; tentativa A1b (centro no centro do percurso, zoom atual, só rotaciona) + suavização (interpolação angular 0.12, delta normalizado, alvo a cada 5 m/200 ms, média móvel de 3 pontos) foi implementada e testada. Resultado: a experiência de rotação em 2D ficou ruim mesmo com suavização. Decisão do usuário: abandonar o bearing/rotação em 2D. "Só ficaria legal em 3D; em 2D não tem motivo para rotacionar." O bearing 2D foi removido completamente do activity_replay.dart (código, botão explore, _mapController, _syncCamera, _currentBearing, _shortestAngleDelta, _smoothBearing, _boundsCenter, _lastBearingPoint, _lastBearingUpdate, _computeBoundsCenter, constantes de suavização). O flyover 3D (pitch + heading) continua no backlog pós-release (flutter_map_maplibre), como já estava.

    S62e — activity_replay.dart final da S62 (limpo): replay 2D validado na S59 + TileProvider Esri (S62c). Sem bearing, sem botão explore, sem MapController. import 'dart:math' as math; removido (só era usado pelo bearing). Validado no Redmi pelo usuário: "funcionando como esperado". O arquivo está no disco, modificado, ainda não commitado.

    S62f — Estado do repo no fim da S62: HEAD == 8dd852e (handoff S60, só docs), origin/main == 8dd852e. Working tree com M docs/HANDOFF.md (handoff S61 copiado, não commitado) e M mobile/lib/widgets/activity_replay.dart (S62e, não commitado). Nada commitado na S62 — o commit do handoff S61 + activity_replay.dart final + este handoff S62 fica para a S63.

SEÇÃO 1 — TL;DR para quem chega agora

Estado do repo no fim da S62: HEAD == 8dd852e (handoff S60, só docs), origin/main == 8dd852e. Working tree com 2 modificações não commitadas: M docs/HANDOFF.md (handoff S61) e M mobile/lib/widgets/activity_replay.dart (S62e — replay 2D limpo + TileProvider Esri, validado no Redmi).

O que a S62 fez:

    Confirmou estado do repo (S48e) e http: ^1.6.0 no pubspec (S62b).

    Leu o activity_replay.dart do disco (versão S61b + esboço do TileProvider S61d com _cropAndScale stub).

    Implementou o recorte real do TileProvider Esri (S62c): _cropAndScale virou Future<Uint8List>, decodifica o ancestral com ui.Image, recorta o quadrante correto com Canvas + drawImageRect, encoda PNG. Validado no Redmi: o cinza sumiu no replay.

    Diagnosticou e tentou corrigir o bearing 2D (S62d): botão explore escondido atrás do X → movido para top: 56, left: 8; _toggleFollowBearing não girava ao ligar → corrigido; zoom 15 forçado diminuía o roteiro → tentativa A1b (centro no percurso, zoom atual, só rotaciona) + suavização. A experiência de rotação em 2D ficou ruim mesmo assim. Decisão do usuário: abandonar o bearing 2D.

    Removeu completamente o bearing do activity_replay.dart (S62e): replay 2D validado na S59 + TileProvider Esri. Validado no Redmi: "funcionando como esperado".

O que a S62 NÃO fez (fica para a S63):

    Commit + push do handoff S61 (docs/HANDOFF.md), do activity_replay.dart final (S62e) e deste handoff S62. Prioridade nº 1 da S63.

    Colar este handoff S62 em docs/HANDOFF.md (substituindo o handoff S61 que está lá) e commitar.

    (Opcional, se o usuário quiser) Pluggar o TileProvider Esri no mapa do detalhe da atividade (activity_detail_page.dart) — o cinza "Map data not yet available" ainda aparece no detalhe (o provider só está no replay). Ver S62c.

    3D real (pitch) — backlog pós-release (flutter_map_maplibre).

    Warnings de build (S59h) — dívida técnica de médio/longo prazo.

    Licença Esri — bloqueador não-código para monetização.

Ação imediata da S63:
powershell

cd D:\Rumo
git --no-pager log --oneline -5
git status --short --untracked-files=all

Esperado: HEAD == 8dd852e, origin/main == 8dd852e, working tree com M docs/HANDOFF.md e M mobile/lib/widgets/activity_replay.dart.
SEÇÃO 2 — PRODUÇÃO E AMBIENTE

    Backend: https://rumo-api-5s0b.onrender.com

    Frontend Web: https://rumo-wheat.vercel.app

    Repo local: D:\Rumo

    Flutter: 3.50.1 / Dart 3.14.0 (C:\Users\nasci\flutter). Usar & "C:\Users\nasci\flutter\bin\flutter.bat" (nunca dart.exe).

    SO: Windows 11 (26H2), PowerShell 5.1

    Python: 3.13.7 (venv em D:\Rumo\backend\venv)

    Android SDK: C:\Users\nasci\AppData\Local\Android\Sdk (SDK 36.0.0, NDK 27.0)

    Java: 17.0.5 LTS

    Celular de teste: Redmi Note 8 (Android 10, API 29, arm64). adb NÃO funciona (S54e). Instalação manual do APK.

    Keystore: D:\Rumo\keys\rumo-release.jks (apontado por D:\Rumo\mobile\android\key.properties, alias rumo, SHA256 81:C8:...). Senha trocada na S59 (S59d). Backup na nuvem confirmado na S60 (S60e).

    flutter_map: ^8.3.2 (pubspec.yaml). Não tem pitch — só bearing (S60a). O bearing 2D foi abandonado na S62 (S62d).

    latlong2: ^0.10.1.

    http: ^1.6.0 (confirmado no pubspec.yaml linha 15, S62b).

Git ao fim da S62 (esperado):
text

8dd852e (HEAD -> main, origin/main) docs: handoff da Sessao 60 (...)
a3559c4 docs: handoff da Sessao 59 (...)
396a04b docs: handoff da Sessao 58 (...)
b765f2a feat(mobile): atribuicao completa OSM/Esri via RichAttributionWidget (Sessao 58)
dddf099 feat(mobile): detalhe passa paceLabel e avgSpeedMps ao ActivityReplayPage (Sessao 58)

Atenção: o commit do handoff S61 + activity_replay.dart final (S62e) + handoff S62 ainda não foi feito — será na S63.
SEÇÃO 3 — O QUE FOI FEITO NA SESSÃO 62 (detalhado)

3.1 Estado do repo e http (S62b): git log → HEAD 8dd852e, origin/main 8dd852e. git status → M docs/HANDOFF.md (handoff S61) e M mobile/lib/widgets/activity_replay.dart (S61b + esboço TileProvider S61d). Select-String -Path pubspec.yaml -Pattern "http" → http: ^1.6.0 na linha 15. S61e resolvido.

3.2 Leitura do activity_replay.dart (S62): arquivo lido em 2 partes (First 300 + Skip 300). Confirmado: bearing S61b presente (botão explore em top: 8, left: 8, _toggleFollowBearing, _syncCamera, _currentBearing), TileProvider S61d presente mas com _cropAndScale stub (retornava o ancestral inteiro, sem recorte). InteractiveFlag.none na linha 436.

3.3 TileProvider Esri com recorte real (S62c): _cropAndScale virou Future<Uint8List>; decodifica o ancestral com ui.ImmutableBuffer + ui.ImageDescriptor.encoded + instantiateCodec + getNextFrame; calcula tilesPerSide = 1 << level, qSize = 256 / tilesPerSide, qx = targetX % tilesPerSide, qy = targetY % tilesPerSide, srcX = qx * qSize, srcY = qy * qSize; desenha com Canvas + drawImageRect num canvas 256×256 (FilterQuality.medium); encoda PNG (toByteData(format: ui.ImageByteFormat.png)); dispose de ancestor, cropped, picture. _findAncestorBytes passou a await _cropAndScale(...). Cache LRU continua guardando os bytes do ancestral (não o recorte). Validado no Redmi: o cinza "Map data not yet available" sumiu no replay (tela cheia).

3.4 Diagnóstico e tentativa de correção do bearing 2D (S62d):

    Botão explore escondido atrás do X da ActivityReplayPage (mesma posição top: 8, left: 8) → movido para top: 56, left: 8. Botão apareceu (screenshot do usuário).

    _toggleFollowBearing só chamava moveAndRotate ao desligar (if (!_followBearing)), não ao ligar → corrigido para chamar _syncCamera ao ligar (gira mesmo com replay parado).

    moveAndRotate(point, 15, bearing) forçava zoom 15 e o roteiro diminuía → tentativa A1b: centro no centro do percurso (_boundsCenter), zoom atual (_mapController.camera.zoom), só rotaciona. O roteiro inteiro fica visível.

    Giro "horrível" (rápido/chicote) → suavização: interpolação angular com fator 0.12 por frame, delta normalizado para o caminho mais curto (_shortestAngleDelta), alvo atualizado a cada 5 m ou 200 ms, média móvel de 3 segmentos no _currentBearing (via atan2 de soma de senos/cossenos).

    Resultado: a experiência de rotação em 2D ficou ruim mesmo com A1b + suavização. Decisão do usuário: abandonar o bearing 2D. "Só ficaria legal em 3D; em 2D não tem motivo para rotacionar."

3.5 Remoção completa do bearing (S62e): activity_replay.dart final = replay 2D validado na S59 + TileProvider Esri (S62c). Removidos: import 'dart:math' as math;, MapController _mapController, _followBearing, _lastBearingPoint, _lastBearingUpdate, _smoothBearing, _boundsCenter, _toggleFollowBearing, _syncCamera, _currentBearing, _shortestAngleDelta, _computeBoundsCenter, constantes de suavização (_bearingSmoothingPoints, _bearingLerpFactor, _bearingMinMeters, _bearingMinMs), botão explore (top: 56, left: 8), mapController: _mapController no FlutterMap, _mapController.dispose() no dispose. Mantidos: TileProvider Esri completo, TileLayer do satélite com _esriTileProvider + maxNativeZoom: 19, MapOptions com CameraFit.bounds + initialCenter + initialZoom: 15 + maxZoom: 18 + InteractiveFlag.none, botão satélite (top: 8, right: 8), PolylineLayer (rota completa cinza + percorrida primária), MarkerLayer (círculo atual), RichAttributionWidget, controles (play/pause, slider, speed chips, tempo/pace/distância com fallback), _ReplaySnapshot, _buildSnapshot, _formatElapsed, _formatPaceOrSpeed, _formatDistance. Validado no Redmi: "funcionando como esperado".

3.6 Observação sobre o detalhe da atividade (S62c): o mapa do detalhe (activity_detail_page.dart) ainda usa o TileLayer padrão (NetworkTileProvider) — o cinza "Map data not yet available" continua lá no detalhe. O TileProvider personalizado só foi plugado no ActivityReplay. A screenshot do detalhe da S62 mostra isso (mapa cinza com "Map data not yet available"). Se o usuário quiser o cinza sumindo também no detalhe, é pendência para a S63 (pluggar o provider no TileLayer do detalhe ou extrair o provider para um arquivo compartilhado, ex.: lib/widgets/esri_fallback_tile_provider.dart).
SEÇÃO 4 — CONTRATOS DO BACKEND (INALTERADOS)

Nenhuma mudança no backend desde S39. 180 testes passando. Contratos: POST /auth/register (público, 3/hour), PUT /users/me, ApiException.message, 401 sem revogação. O replay não tocou no backend. O Activity (mobile) expõe durationS, distanceM, elevationGainM, calories, avgPaceSPerKm, avgSpeedMps, bbox, e getters paceLabel, durationLabel, distanceLabel, caloriesLabel, startedAtLabel.
SEÇÃO 5 — TESTE MANUAL — STATUS NA S62
#	Fluxo	Status
7.1–7.10	Item 7 completo (S53)	✅ Validado
—	Fix toque no mapa (S54a)	✅ Validado no Redmi
—	Item 8 (ícone + splash)	✅ Validado visualmente
—	Item 10 (build release assinado)	✅ Validado no Redmi
—	Upload de GPX/FIT	⚠️ Indisponível (file_picker removido, S55d)
—	Replay em tela cheia (S57a)	✅ Validado no Redmi
—	Toggle OSM ↔ Esri (S57d)	✅ Validado no Redmi (S58c)
—	Tempo com fallback (S57d)	✅ Validado no Redmi (S58c)
—	Pace/velocidade no rodapé (S57d)	✅ Validado no Redmi (S58c)
—	Ajuste visual do rodapé (S57d)	✅ Validado no Redmi (S58c)
—	Atribuição OSM/Esri completa (S58e)	✅ Validado no Redmi (S59a)
—	Push do commit b765f2a (atribuição)	✅ Pushado (S59b)
—	Teste de restauração do .jks	✅ OK — SHA256 confere (S59c)
—	Senha do .jks trocada	✅ Feito (S59d)
—	Review final do release (Blocos A–E)	✅ OK (S59e)
—	Backup do .jks em lugar seguro	✅ Confirmado (nuvem) — S60e
—	POC 3D de capacidade (pitch/bearing)	✅ Concluído — só bearing, sem pitch (S60a)
—	Remoção do POC temporário	✅ Já efetiva (POC não existe)
—	Satélite Esri sem "Map data not yet available" no replay	✅ Validado no Redmi (S62c) — TileProvider com recorte real
—	Satélite Esri sem "Map data not yet available" no detalhe	❌ NÃO resolvido — detalhe ainda usa NetworkTileProvider (S62c) — pendência S63
—	Bearing / rotação 2D ("Seguir direção")	❌ Abandonado (S62d) — experiência ruim em 2D; removido do código (S62e)
—	Replay 2D limpo + TileProvider Esri	✅ Validado no Redmi (S62e) — "funcionando como esperado"
—	Flyover 3D real (pitch)	❌ Inviável só com flutter_map — backlog pós-release (flutter_map_maplibre)
SEÇÃO 6 — COMMITS PENDENTES / ESTADO DO REPO

Estado no início da S63:
powershell

cd D:\Rumo
git --no-pager log --oneline -5
git status --short --untracked-files=all

Esperado: HEAD == 8dd852e, origin/main == 8dd852e, working tree com M docs/HANDOFF.md e M mobile/lib/widgets/activity_replay.dart.

Commit do handoff S62 (quando colar em docs/HANDOFF.md, na S63) + activity_replay.dart final (S62e):
powershell

cd D:\Rumo
git add docs/HANDOFF.md mobile/lib/widgets/activity_replay.dart
git commit -m "feat(mobile): replay 2D limpo + TileProvider Esri com fallback e recorte real (Sessao 62); docs: handoff S61 e S62; bearing 2D abandonado"
git push

Observação: o docs/HANDOFF.md no disco é o handoff S61 (copiado na S62, não commitado). Na S63, colar este handoff S62 em docs/HANDOFF.md (substituindo o S61) antes do commit — ou commitar o S61 primeiro e depois o S62. Recomendo: colar o S62 em docs/HANDOFF.md, commitar junto com o activity_replay.dart em um único commit (como acima), e pushar. O histórico do handoff S61 fica no commit anterior (8dd852e é o S60; o S61 nunca foi commitado — se quiser preservar o S61 no histórico, commitar o S61 antes; se não, o S62 substitui). Plano padrão: commitar o S61 primeiro (preserva o histórico), depois o S62 + activity_replay.dart. Comandos:
powershell

cd D:\Rumo
# 1. Commitar o handoff S61 (que está no disco)
git add docs/HANDOFF.md
git commit -m "docs: handoff da Sessao 61 (codigo S60 perdido; bearing reescrito nao validado; satelite Esri: placeholder 2521 bytes, maxNativeZoom/maxZoom nao resolvem; TileProvider personalizado com recorte real fica para S62)"
# 2. Colar o handoff S62 em docs/HANDOFF.md, depois:
git add docs/HANDOFF.md mobile/lib/widgets/activity_replay.dart
git commit -m "feat(mobile): replay 2D limpo + TileProvider Esri com fallback e recorte real (Sessao 62); docs: handoff S62; bearing 2D abandonado"
git push

Atenção: o passo 1 commita o S61 que está no disco; o passo 2 exige que o usuário cole o S62 em docs/HANDOFF.md antes. Se preferir um commit só, pular o passo 1 e colar o S62 direto. Plano padrão = dois commits (preserva o S61 no histórico).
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
# Copiar manualmente (conferir Test-Path antes — regra S56):
Test-Path "D:\Rumo\mobile\android\app\build\outputs\apk\release\app-release.apk"
Copy-Item "D:\Rumo\mobile\android\app\build\outputs\apk\release\app-release.apk" "$env:USERPROFILE\Desktop\rumo-s63-test.apk" -Force

Leitura de arquivos: <250 linhas: Get-Content <arquivo> -Encoding UTF8; 250–600: 2 partes (| Select-Object -First 250 e | Select-Object -Skip 250); 600+: 3 partes. NUNCA Get-Content arquivo -Skip N (S50a).
SEÇÃO 8 — DÍVIDAS TÉCNICAS E BACKLOG DETALHADO

8.1 Fechadas na S62

    http: ^1.6.0 confirmado no pubspec (S62b). ✅

    TileProvider Esri com recorte real (S62c) — validado no Redmi. ✅

    Bearing 2D diagnosticado e abandonado (S62d) — removido do código (S62e). ✅

    activity_replay.dart final (replay 2D + TileProvider Esri) validado no Redmi (S62e). ✅

8.2 Abertas / pendentes (S63)

Prioridade 1 — Commit + push do handoff S61, do activity_replay.dart final (S62e) e do handoff S62 (Seção 6). O release está pronto; o que falta é commitar o que foi validado na S62.

Prioridade 2 — (Opcional, se o usuário quiser) Pluggar o TileProvider Esri no mapa do detalhe da atividade (activity_detail_page.dart). O cinza "Map data not yet available" ainda aparece no detalhe (S62c). Opções:

    (a) Extrair _EsriFallbackTileProvider + _EsriFallbackImageProvider para um arquivo compartilhado (ex.: lib/widgets/esri_fallback_tile_provider.dart) e usar no TileLayer do detalhe e do replay.

    (b) Duplicar o provider no detalhe (pior — código duplicado).

    Recomendo (a) — extrair para arquivo compartilhado. É uma mudança média (mover ~180 linhas, ajustar imports no activity_replay.dart e no activity_detail_page.dart). Validar no Redmi: o cinza some no detalhe também. Perguntar ao usuário se quer isso agora ou se fica para depois do release.

Prioridade 3 — 3D real (pitch) — BACKLOG PÓS-RELEASE. O flutter_map 8.3.2 não tem pitch. Para 3D real (estilo Strava/Haylou), migrar para flutter_map_maplibre (tem pitch nativo). Mudança de escopo maior — sessão dedicada futura, pós-release. O bearing 2D foi abandonado (S62d); o flyover 3D (pitch + heading) continua no backlog.

Prioridade 4 — Warnings de build (S59h). Gradle 9.3.1 (quer ≥ 9.5.0), AGP 9.1.1 (quer ≥ 9.3.1), Kotlin 2.4.10 (quer ≥ 2.4.20), "migrate to Built-in Kotlin". Dívida técnica de médio/longo prazo. Não mexer agora.

Prioridade 5 — Reativar o file_picker quando o ecossistema migrar para AGP 9 (flutter/flutter#180137). Restaurar file_picker: ^13.3.3 no pubspec e o upload_page.dart original (commit c0ce0dd).

Prioridade 6 — Migração material.dart → material_ui.dart (S56d). Dívida do ecossistema. Só quando o Flutter estabilizar a API do material_ui. Não fazer agora.

Backlog pós-release — Flyover 3D real (estilo Strava Flyover). PEDIDO ATIVO DO USUÁRIO (S58i), reavaliado na S60 e S62: inviável só com flutter_map; exige flutter_map_maplibre. ~1–2 sessões, risco médio (substituir pacote de mapas). O bearing 2D foi abandonado (S62d) — o efeito "seguir direção" só faz sentido em 3D.

Backlog pós-release — Replay fiel com pace variável (Opção B). Exige timestamp por ponto no ActivityTrack + parser GPX/FIT + TrackResponse. ~2–3 sessões, risco médio em prod.

Backlog pós-release — Replay no web. Sessão separada. O ActivityReplay é puro Dart (sem código nativo), então deve funcionar no web, mas precisa validar o flutter_map web. Atenção: o TileProvider Esri usa dart:ui (ui.Image, Canvas, drawImageRect, toByteData) — isso funciona no web? dart:ui no web tem suporte parcial; toByteData pode não funcionar igual. Validar na sessão do replay web.

Backlog pós-release — Marcador com seta orientada pelo heading (em vez de círculo). Refinamento visual. (Com o bearing 2D abandonado, isso perde relevância — só faria sentido no flyover 3D.)

Backlog pós-release — Licença Esri. Antes de monetizar o Rumo, revisar a licença do Esri World Imagery (uso gratuito só para apps sem receita e <1M tiles/mês) ou trocar de provedor (MapTiler/Mapbox com chave gratuita). Bloqueador não-código para o lançamento comercial.
SEÇÃO 9 — PEDIDO EXPLÍCITO DO USUÁRIO (histórico + S62)

    S21–S60: acordos mantidos. S57 — tela cheia executada e validada. S58 — etapas 2.2/2.3 + validação + push; atribuição completa commitada; 3D registrado como pedido ativo (S58i). S59 — validação da atribuição + push + teste do .jks + senha trocada + review final A–E; release FECHADO. S60 — POC 3D (só bearing, sem pitch); decisão 2D+bearing; activity_replay com bearing não validado; POC removido; backup do .jks confirmado. S61 — diagnóstico do repo (código S60 perdido); bearing reescrito; problema do satélite Esri diagnosticado (placeholder 2521 bytes); solução definitiva esboçada; handoff.

    S62 — pedidos: (1) confirmar acordos + avisar antes de o chat acabar no meio do código (limite do chat mensurável vs limite do site/IA não mensurável) — S62a; (2) implementar a solução definitiva do satélite Esri (TileProvider com recorte real) — S62c, validado; (3) validar o bearing 2D — testado, experiência ruim, abandonado (S62d); (4) remover o bearing e deixar o replay 2D limpo + TileProvider Esri — S62e, validado ("funcionando como esperado"); (5) fazer o handoff — este arquivo.

SEÇÃO 10 — PERCENTUAL DE PRONTIDÃO DO PROJETO (fim da Sessão 62)
Área	%	Observação
Backend	~95%	inalterado (180 testes, ruff; prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,5%	subiu vs. S61 (~99%): o TileProvider Esri com recorte real resolveu o cinza no replay (S62c); o replay 2D limpo + TileProvider Esri foi validado no Redmi ("funcionando como esperado", S62e); o bearing 2D foi abandonado (S62d) — decisão de produto, não regressão. Pendências: (a) o detalhe da atividade ainda mostra o cinza Esri (S62c — opcional, S63); (b) upload GPX/FIT indisponível (file_picker/AGP 9); (c) warnings de build (S59h).
Bloqueadores não-código	~20%	inalterado: licença Esri (monetização), contas Google Play/Apple e keystore OK. Backup do .jks confirmado (S60e).
MVP consolidado	~98%	subiu vs. S61 (~97%): o satélite Esri no replay está resolvido (S62c) e o replay 2D está validado (S62e); o bearing 2D foi abandonado conscientemente (S62d). Pendência principal: commit + push do que foi validado na S62 (S63, Prioridade 1). O detalhe da atividade com cinza Esri é polimento opcional (S63, Prioridade 2).

Estimativa até "pronto para submeter": ~0,5 sessão (S63) — commit + push do handoff S61 + activity_replay.dart final + handoff S62. O release em si está pronto; o que resta é commitar o que foi validado na S62. O detalhe da atividade com cinza Esri é polimento opcional (não bloqueia o release).

Bloqueador não-código para monetização: licença Esri World Imagery (S57c/S57f/S62) — revisar antes de monetizar ou trocar de provedor.
SEÇÃO 11 — BACKLOG DA SESSÃO 63 (planejamento)

Base: repo em 8dd852e (origin sincronizado). Working tree com M docs/HANDOFF.md (handoff S61) e M mobile/lib/widgets/activity_replay.dart (S62e, validado no Redmi).

Ordem sugerida:

    Verificar git status (S48e): git --no-pager log --oneline -5 + git status --short --untracked-files=all. Esperado: HEAD == 8dd852e, origin/main == 8dd852e, M docs/HANDOFF.md + M mobile/lib/widgets/activity_replay.dart.

    Commitar o handoff S61 (que está no disco) — preserva o histórico (Seção 6, passo 1).

    Colar este handoff S62 em docs/HANDOFF.md (substituindo o S61).

    Commitar o handoff S62 + activity_replay.dart final (S62e) — Seção 6, passo 2. Push.

    (Opcional — perguntar ao usuário) Pluggar o TileProvider Esri no mapa do detalhe da atividade (activity_detail_page.dart) — extrair o provider para arquivo compartilhado (lib/widgets/esri_fallback_tile_provider.dart), usar no detalhe e no replay, validar no Redmi (o cinza some no detalhe também). Se o usuário não quiser agora, deixar para depois do release.

    Warnings de build (S59h) — deixar para sessão futura de upgrade (não agora).

    3D real (pitch) — backlog pós-release (flutter_map_maplibre). Não fazer agora.

Não esquecer:

    Licença Esri (S57c/S57f/S62) — bloqueador não-código para monetização.

    3D real (pitch) — inviável só com flutter_map; backlog pós-release (flutter_map_maplibre). O bearing 2D foi abandonado (S62d).

    Upload GPX/FIT — indisponível (file_picker/AGP 9).

    Warnings de build (S59h) — dívida técnica de médio/longo prazo.

    material.dart → material_ui.dart — dívida do ecossistema (S56d).

    Detalhe da atividade ainda mostra o cinza Esri (S62c) — polimento opcional (S63, Prioridade 2).

    dart:ui no web (TileProvider Esri) — validar na sessão do replay web (backlog pós-release).

SEÇÃO 12 — RESUMO EXECUTIVO PARA A S63

Primeiro: git status (S48e). Esperado: HEAD == 8dd852e, origin/main == 8dd852e, M docs/HANDOFF.md + M mobile/lib/widgets/activity_replay.dart.

Segundo: commitar o handoff S61 (que está no disco) — preserva o histórico. Depois colar este handoff S62 em docs/HANDOFF.md, commitar junto com o activity_replay.dart final (S62e) e pushar (Seção 6).

Terceiro (opcional — perguntar ao usuário): pluggar o TileProvider Esri no mapa do detalhe da atividade (activity_detail_page.dart) — extrair o provider para arquivo compartilhado, usar no detalhe e no replay, validar no Redmi. Se o usuário não quiser agora, deixar para depois do release.

Não esquecer:

    Licença Esri (S57c/S57f/S62).

    3D real (pitch) — backlog pós-release (flutter_map_maplibre). Bearing 2D abandonado (S62d).

    Upload GPX/FIT (file_picker/AGP 9).

    Warnings de build (S59h) — dívida técnica.

    material.dart → material_ui.dart (S56d).

    Detalhe da atividade com cinza Esri (S62c) — polimento opcional.

    dart:ui no web (TileProvider Esri) — validar na sessão do replay web.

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

    Introduzir url_launcher sem confirmar o pubspec.yaml (S58e).

    Colar senha do keystore no chat (S59d — trocada; rodar keytool localmente e mandar só o SHA256).

    Mexer em Gradle/AGP/Kotlin agora (S59h — dívida técnica de médio/longo prazo, não bloquear o release).

    Regredir o 2D do replay ao implementar o bearing (S60 — cuidado ao mexer no ActivityReplay já validado).

    Assumir que o flutter_map tem pitch (S60a — não tem; só bearing). Para 3D real, flutter_map_maplibre (backlog pós-release).

    Achar que maxNativeZoom/maxZoom resolvem o placeholder do Esri (S61c — o Esri retorna HTTP 200 com JPEG cinza de 2521 bytes; maxNativeZoom/maxZoom só funcionam com erro 404).

    Entregar o _cropAndScale retornando o ancestral inteiro (S61d — causa deslocamento visual; precisa do recorte real com ui.Image + Canvas + drawImageRect).

    Colocar comando PowerShell em bloco text (S61 — acordo 6; usar bloco powershell).

    Reintroduzir o bearing/rotação 2D no activity_replay.dart (S62d — experiência ruim em 2D; abandonado conscientemente; só faz sentido em 3D com flutter_map_maplibre).

    Esquecer o aviso preventivo antes de bloco grande de código (S62a — anunciar antes; separar limite do chat do limite do site/IA).

    Achar que o TileProvider Esri já está no detalhe da atividade (S62c — só está no replay; o detalhe ainda usa NetworkTileProvider).

Regra de ouro: não tenho acesso ao disco. Pedir Get-Content inteiro. Nunca inventar caminho. Nunca reescrever arquivo não recebido.