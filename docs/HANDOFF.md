# Handoff da Sessão 60 (para a Sessão 61)

## SEÇÃO 0 — LEIA PRIMEIRO (contexto operacional)

Regra de ouro (S21–S60, inalterada): Você não tem acesso ao disco do usuário. Toda informação chega por Get-Content -Encoding UTF8 ou saída de comando. Nunca inventar caminho. Nunca reescrever arquivo não recebido. Se precisar, pedir e esperar.

Acordos mantidos (S21–S60):
1. Seguir as recomendações do assistente como plano padrão. Se recomendar A em vez de B, o plano é A. Para B, o usuário diz explicitamente. Reforçado na S60: "sempre vamos fazer o que você recomendar".
2. Código sempre completo, mesmo em alteração parcial. Nada de diff parcial, nada de "… (resto igual)". Regra S47a mantida: não reconstruir arquivo a partir de pedaço.
3. Handoff completo ao chegar em 70–80% do contexto. Não esperar 90%.
4. Percentual de prontidão ao final do chat, depois do handoff (acordo 4).
5. Aviso de limite do chat (mensurável) + declaração de que o limite do site/IA NÃO é mensurável. Registrado na S59 e reforçado na S60: o limite do chat é mensurável (dispara handoff em 70–80%); o limite do site/IA não é mensurável pelo assistente; a mitigação é commit a cada etapa validada, para que nada se perca se o site cortar.

Regras críticas mantidas (S47–S59): S47a–g, S48a–e, S49a–d, S50a–e (Get-Content -Skip no Select-Object, nunca no Get-Content), S51a–f, S52a–g, S53a–f, S54a–g, S55a–g, S56a–e, S57a–f, S58a–i, S59a–h.

Adições S60 (NOVAS):
- S60a — POC 3D de capacidade (_poc_3d_test.dart): testou MapController.moveAndRotate no flutter_map 8.3.2 no Redmi. Resultado: rotaciona (bearing OK), NÃO inclina (pitch não existe). Confirmado na doc: flutter_map não tem pitch; pitch é do maplibre. O "inclinou um pouco" (primeiro teste, OSM) era ilusão de perspectiva; com satélite (Esri) ficou claro que não há pitch. 3D real não é viável só com flutter_map.
- S60b — Decisão do usuário: aceitar o bearing (mapa girando acompanhando a rota) como o que dá para entregar sem trocar o pacote de mapas. Registrado que para o mercado o ideal seria 3D real (Haylou/Strava têm), mas isso exige migrar para flutter_map_maplibre — backlog pós-release, mudança de escopo maior.
- S60c — activity_replay.dart com "Seguir direção" (bearing dinâmico): código completo entregue na S60 (import dart:math, MapController, _followBearing, botão explore/explore_off no topo esquerdo, cálculo de bearing por segmento no AnimatedBuilder). NÃO validado no Redmi ainda — pendência nº 1 da S61.
- S60d — Remoção do POC temporário: _poc_3d_test.dart apagado, main.dart e feed_page.dart restaurados sem o POC (código completo entregue na S60). Confirmar na S61 se a remoção foi aplicada (git status).
- S60e — Backup do .jks CONFIRMADO: o usuário confirmou que tem cópia do rumo-release.jks na nuvem. Item S59f FECHADO.
- S60f — Ponto fixo São Paulo confirmado para o POC 3D (já consumido — POC removido).

## SEÇÃO 1 — TL;DR para quem chega agora

Estado do repo no fim da S60: HEAD == a3559c4 (handoff S59), origin/main == a3559c4 (sincronizado). Working tree pode ter modificações não commitadas (remoção do POC + activity_replay.dart novo) — verificar com git status na S61.

O que a S60 fez:
1. Commitou o handoff da S59 (a3559c4) + push.
2. Testou 3D no flutter_map 8.3.2 (POC) → só bearing, sem pitch.
3. Decidiu: aceitar bearing (2.5D) como entrega; 3D real = backlog pós-release (maplibre).
4. Escreveu activity_replay.dart com "Seguir direção" (bearing dinâmico) — não validado.
5. Removeu o POC temporário (_poc_3d_test.dart, rota /poc3d, botão no FeedPage).
6. Confirmou backup do .jks (nuvem) — item S59f fechado.

O que a S60 NÃO fez (fica para a S61):
- Validar o activity_replay.dart com bearing no Redmi (pendência nº 1).
- Commitar o activity_replay.dart + remoção do POC (depois de validar).
- Atualizar o handoff no repo (este arquivo) — commit + push na S61.
- 3D real (pitch) — backlog pós-release (migrar para flutter_map_maplibre).
- Warnings de build (S59h) — dívida técnica de médio/longo prazo.
- Licença Esri — bloqueador não-código para monetização.

Ação imediata da S61:
    cd D:\Rumo
    git log --oneline -5
    git status --short --untracked-files=all
Esperado: HEAD == a3559c4, origin/main == a3559c4. Working tree pode mostrar M lib/widgets/activity_replay.dart, M lib/main.dart, M lib/pages/feed_page.dart, D lib/widgets/_poc_3d_test.dart (se a remoção do POC e o novo activity_replay.dart ainda não foram commitados). Se sim, o primeiro passo da S61 é validar o bearing no Redmi e commitar.

## SEÇÃO 2 — PRODUÇÃO E AMBIENTE

- Backend: https://rumo-api-5s0b.onrender.com
- Frontend Web: https://rumo-wheat.vercel.app
- Repo local: D:\Rumo
- Flutter: 3.50.1 / Dart 3.14.0 (C:\Users\nasci\flutter). Usar & "C:\Users\nasci\flutter\bin\flutter.bat" (nunca dart.exe).
- SO: Windows 11 (26H2), PowerShell 5.1
- Python: 3.13.7 (venv em D:\Rumo\backend\venv)
- Android SDK: C:\Users\nasci\AppData\Local\Android\Sdk (SDK 36.0.0, NDK 27.0)
- Java: 17.0.5 LTS
- Celular de teste: Redmi Note 8 (Android 10, API 29, arm64). adb NÃO funciona (S54e). Instalação manual do APK.
- Keystore: D:\Rumo\keys\rumo-release.jks (apontado por D:\Rumo\mobile\android\key.properties, alias rumo, SHA256 81:C8:...). Senha trocada na S59 (S59d). Backup na nuvem confirmado na S60 (S60e).
- flutter_map: ^8.3.2 (pubspec.yaml). Não tem pitch — só bearing (S60a).
- latlong2: ^0.10.1.

Git ao fim da S60 (esperado):
    a3559c4 (HEAD -> main, origin/main) docs: handoff da Sessao 59 (...)
    396a04b docs: handoff da Sessao 58 (...)
    b765f2a feat(mobile): atribuicao completa OSM/Esri via RichAttributionWidget (Sessao 58)
    dddf099 feat(mobile): detalhe passa paceLabel e avgSpeedMps ao ActivityReplayPage (Sessao 58)
    b8698ab feat(mobile): ActivityReplayPage repassa paceLabel e avgSpeedMps ao ActivityReplay (Sessao 58)

Atenção: o commit do handoff S60 (este arquivo) e o commit do activity_replay.dart + remoção do POC ainda não foram feitos — serão commitados na S61, depois de validar o bearing no Redmi.

## SEÇÃO 3 — O QUE FOI FEITO NA SESSÃO 60 (detalhado)

3.1 Verificação de estado (S48e) e commit do handoff S59: git log/git status → HEAD 396a04b, origin/main 396a04b, M docs/HANDOFF.md. Commit a3559c4 + push 396a04b..a3559c4 main -> main.

3.2 POC de capacidade 3D (S60a): criado lib/widgets/_poc_3d_test.dart (FlutterMap com MapController, ponto fixo São Paulo -23.5505, -46.6333, zoom 15, InteractiveFlag.none, FAB que alterna 2D/3D com moveAndRotate(center, zoom, 45)). Rota /poc3d no main.dart + botão threed_rotation no AppBar do FeedPage. Build APK release → rumo-poc3d-test.apk → instalado no Redmi. Resultado: primeiro com OSM — "rotacionou e inclinou um pouco" (ilusão de perspectiva). Depois com satélite (Esri) — confirmado: rotaciona, mas NÃO inclina. Tentativa de pitch via botões "+"/"-" → não surtiu efeito (o MapController do flutter_map não tem pitch). Confirmado na doc: "flutter_map's camera has no pitch, so neither mode tilts the map"; pitch é do maplibre.

3.3 Decisão do usuário (S60b): "Vamos ter que nos contentar com dessa forma em 2D" — aceitar o bearing (mapa girando acompanhando a rota) como entrega. Registrado: para o mercado o ideal seria 3D real (Haylou/Strava têm), mas isso exige migrar para flutter_map_maplibre — backlog pós-release, mudança de escopo maior.

3.4 activity_replay.dart com "Seguir direção" (S60c): código completo entregue: import 'dart:math' as math; MapController _mapController; dispose; bool _followBearing = false; botão Icons.explore/Icons.explore_off no topo esquerdo; cálculo de bearing por segmento (_currentBearing) no AnimatedBuilder (chama _mapController.moveAndRotate(currentPoint, 15, bearing) quando ligado). Modo 2D (padrão) idêntico ao validado nas S57–S59. NÃO validado no Redmi ainda.

3.5 Remoção do POC temporário (S60d): _poc_3d_test.dart apagado; main.dart (sem import, sem rota /poc3d) e feed_page.dart (sem IconButton(threed_rotation)) restaurados — código completo entregue na S60. Confirmar na S61 via git status se foi aplicado.

3.6 Backup do .jks (S60e): usuário confirmou cópia na nuvem. Item S59f FECHADO.

## SEÇÃO 4 — CONTRATOS DO BACKEND (INALTERADOS)

Nenhuma mudança no backend desde S39. 180 testes passando. Contratos: POST /auth/register (público, 3/hour), PUT /users/me, ApiException.message, 401 sem revogação. O replay não tocou no backend. O Activity (mobile) expõe durationS, distanceM, elevationGainM, calories, avgPaceSPerKm, avgSpeedMps, bbox, e getters paceLabel, durationLabel, distanceLabel, caloriesLabel, startedAtLabel.

## SEÇÃO 5 — TESTE MANUAL — STATUS NA S60

| # | Fluxo | Status |
|---|---|---|
| 7.1–7.10 | Item 7 completo (S53) | ✅ Validado |
| — | Fix toque no mapa (S54a) | ✅ Validado no Redmi |
| — | Item 8 (ícone + splash) | ✅ Validado visualmente |
| — | Item 10 (build release assinado) | ✅ Validado no Redmi |
| — | Upload de GPX/FIT | ⚠️ Indisponível (file_picker removido, S55d) |
| — | Replay em tela cheia (S57a) | ✅ Validado no Redmi |
| — | Toggle OSM ↔ Esri (S57d) | ✅ Validado no Redmi (S58c) |
| — | Tempo com fallback (S57d) | ✅ Validado no Redmi (S58c) |
| — | Pace/velocidade no rodapé (S57d) | ✅ Validado no Redmi (S58c) |
| — | Ajuste visual do rodapé (S57d) | ✅ Validado no Redmi (S58c) |
| — | Atribuição OSM/Esri completa (S58e) | ✅ Validado no Redmi (S59a) |
| — | Push do commit b765f2a (atribuição) | ✅ Pushado (S59b) |
| — | Teste de restauração do .jks | ✅ OK — SHA256 confere (S59c) |
| — | Senha do .jks trocada | ✅ Feito (S59d) |
| — | Review final do release (Blocos A–E) | ✅ OK (S59e) |
| — | Backup do .jks em lugar seguro | ✅ Confirmado (nuvem) — S60e |
| — | POC 3D de capacidade (pitch/bearing) | ✅ Concluído — só bearing, sem pitch (S60a) |
| — | activity_replay.dart com "Seguir direção" (bearing) | ⚠️ Escrito, NÃO validado no Redmi — pendência S61 |
| — | Remoção do POC temporário | ⚠️ Aplicado na S60, confirmar no git status da S61 |
| — | Flyover 3D real (pitch) | ❌ Inviável só com flutter_map — backlog pós-release (flutter_map_maplibre) |

## SEÇÃO 6 — COMMITS PENDENTES / ESTADO DO REPO

Estado no início da S61:
    cd D:\Rumo
    git log --oneline -5
    git status --short --untracked-files=all
Esperado: HEAD == a3559c4, origin/main == a3559c4. Working tree pode mostrar M lib/widgets/activity_replay.dart, M lib/main.dart, M lib/pages/feed_page.dart, D lib/widgets/_poc_3d_test.dart, M docs/HANDOFF.md.

Se sim: o primeiro passo da S61 é validar o bearing no Redmi (build APK → instalar → testar "Seguir direção" + regressão). Depois, commitar tudo.

Commit do handoff S60 (quando colar em docs/HANDOFF.md, na S61):
    cd D:\Rumo
    git add docs/HANDOFF.md
    git commit -m "docs: handoff da Sessao 60 (POC 3D: so bearing, sem pitch; decisao 2D+bearing; activity_replay com Seguir direcao nao validado; POC temporario removido; backup do .jks confirmado)"
    git push

Commit do activity_replay.dart + remoção do POC (depois de validar o bearing no Redmi):
    cd D:\Rumo
    git add lib/widgets/activity_replay.dart lib/main.dart lib/pages/feed_page.dart
    git rm lib/widgets/_poc_3d_test.dart
    git commit -m "feat(mobile): ActivityReplay com toggle Seguir direcao (bearing dinamico) + remocao do POC 3D temporario (Sessao 60)"
    git push

## SEÇÃO 7 — SCRIPTS ÚTEIS

Backend (inalterado):
    cd D:\Rumo\backend
    docker compose -f docker-compose.test.yml up -d
    .\venv\Scripts\Activate.ps1
    python -m pytest -q          # Esperado: 180 passed
    ruff check .                 # Esperado: All checks passed!

Flutter analyze (arquivo específico):
    cd D:\Rumo\mobile
    & "C:\Users\nasci\flutter\bin\flutter.bat" analyze lib\widgets\activity_replay.dart
    # Esperado: 1 issue (deprecated_member_use do material.dart, conhecido — S56d)

Build APK release (com workaround S55e):
    cd D:\Rumo\mobile
    & "C:\Users\nasci\flutter\bin\flutter.bat" clean
    & "C:\Users\nasci\flutter\bin\flutter.bat" pub get
    & "C:\Users\nasci\flutter\bin\flutter.bat" build apk --release
    # APK gerado em: android\app\build\outputs\apk\release\app-release.apk
    # Copiar manualmente (conferir Test-Path antes — regra S56):
    Test-Path "D:\Rumo\mobile\android\app\build\outputs\apk\release\app-release.apk"
    Copy-Item "D:\Rumo\mobile\android\app\build\outputs\apk\release\app-release.apk" "$env:USERPROFILE\Desktop\rumo-bearing-test.apk" -Force

Leitura de arquivos: <250 linhas: Get-Content <arquivo> -Encoding UTF8; 250–600: 2 partes (| Select-Object -First 250 e | Select-Object -Skip 250); 600+: 3 partes. NUNCA Get-Content arquivo -Skip N (S50a).

## SEÇÃO 8 — DÍVIDAS TÉCNICAS E BACKLOG DETALHADO

8.1 Fechadas na S60
- Handoff S59 commitado + push (a3559c4). ✅
- POC 3D de capacidade concluído — só bearing, sem pitch. ✅
- Decisão do usuário: aceitar bearing (2.5D). ✅
- Backup do .jks confirmado (nuvem) — S59f fechado. ✅
- Remoção do POC temporário. ✅ (confirmar no git status)

8.2 Abertas / pendentes (S61)

Prioridade 1 — Validar activity_replay.dart com "Seguir direção" (bearing) no Redmi. Build APK → instalar → abrir atividade → "▶ Reproduzir" → tela cheia → tocar no botão explore (topo esquerdo) → o mapa deve girar acompanhando a direção da rota. Tocar de novo → volta ao 2D (norte). Regressão: sem tocar no botão, o replay deve estar idêntico ao validado nas S57–S59. Se OK → commit + push (Seção 6).

Prioridade 2 — Commit do handoff S60 (este arquivo) + commit do activity_replay.dart + remoção do POC (depois de validar o bearing).

Prioridade 3 — 3D real (pitch) — BACKLOG PÓS-RELEASE. O flutter_map 8.3.2 não tem pitch. Para 3D real (estilo Strava/Haylou), migrar para flutter_map_maplibre (tem pitch nativo). Mudança de escopo maior (substituir o pacote de mapas do ActivityReplay) — sessão dedicada futura, pós-release. O usuário registrou que "para o mercado temos que levar o que tem de melhor" — mas a decisão da S60 foi aceitar o bearing por agora e deixar o 3D real no backlog. Não é bloqueador do release.

Prioridade 4 — Warnings de build (S59h). Gradle 9.3.1 (quer ≥ 9.5.0), AGP 9.1.1 (quer ≥ 9.3.1), Kotlin 2.4.10 (quer ≥ 2.4.20), "migrate to Built-in Kotlin". Dívida técnica de médio/longo prazo. Não mexer agora.

Prioridade 5 — Reativar o file_picker quando o ecossistema migrar para AGP 9 (flutter/flutter#180137). Restaurar file_picker: ^13.3.3 no pubspec e o upload_page.dart original (commit c0ce0dd).

Prioridade 6 — Migração material.dart → material_ui.dart (S56d). Dívida do ecossistema. Só quando o Flutter estabilizar a API do material_ui. Não fazer agora.

Backlog pós-release — Flyover 3D real (estilo Strava Flyover). PEDIDO ATIVO DO USUÁRIO (S58i), reavaliado na S60: inviável só com flutter_map; exige flutter_map_maplibre. ~1–2 sessões, risco médio (substituir pacote de mapas).

Backlog pós-release — Replay fiel com pace variável (Opção B). Exige timestamp por ponto no ActivityTrack + parser GPX/FIT + TrackResponse. ~2–3 sessões, risco médio em prod.

Backlog pós-release — Replay no web. Sessão separada. O ActivityReplay é puro Dart (sem código nativo), então deve funcionar no web, mas precisa validar o flutter_map web.

Backlog pós-release — Marcador com seta orientada pelo heading (em vez de círculo). Refinamento visual. (Com o bearing dinâmico da S60, isso ganha relevância — o marcador poderia girar junto.)

Backlog pós-release — Licença Esri. Antes de monetizar o Rumo, revisar a licença do Esri World Imagery (uso gratuito só para apps sem receita e <1M tiles/mês) ou trocar de provedor (MapTiler/Mapbox com chave gratuita). Bloqueador não-código para o lançamento comercial.

## SEÇÃO 9 — PEDIDO EXPLÍCITO DO USUÁRIO (histórico + S60)

- S21–S59: acordos mantidos. S57 — tela cheia executada e validada. S58 — etapas 2.2/2.3 + validação + push; atribuição completa commitada; 3D registrado como pedido ativo (S58i). S59 — validação da atribuição + push + teste do .jks + senha trocada + review final A–E; release FECHADO.
- S60 — pedido executado: testar 3D no flutter_map (POC). Resultado: só bearing, sem pitch. Decisão: aceitar bearing (2.5D); 3D real = backlog pós-release (flutter_map_maplibre).
- S60 — pedido novo: "faça o handoff bem feito para que o próximo chat fique por dentro de tudo, se possível faça naquele esquema o botão de copiar." → este handoff, com bloco de copiar no final.
- S60 — registro do usuário: "para o mercado temos que levar o que tem de melhor" (Haylou/Strava têm 3D). Registrado como motivação para o backlog de 3D real (flutter_map_maplibre), mas a decisão da S60 foi aceitar o bearing por agora.

## SEÇÃO 10 — PERCENTUAL DE PRONTIDÃO DO PROJETO (fim da Sessão 60)

| Área | % | Observação |
|---|---|---|
| Backend | ~95% | inalterado (180 testes, ruff; prod OK) |
| Web | ~99% | inalterado (prod OK) |
| Mobile | ~99,9% | inalterado vs. S59: atribuição validada, .jks íntegro, senha trocada, review final A–E OK. O bearing dinâmico foi escrito mas não validado — não conta como entregue até validação no Redmi. Upload GPX/FIT indisponível (file_picker/AGP 9). |
| Bloqueadores não-código | ~20% | inalterado: licença Esri (monetização), contas Google Play/Apple e keystore OK. Backup do .jks confirmado (S60e) — risco reduzido. |
| MVP consolidado | ~98% | inalterado vs. S59: release fechado e pronto para submeter. Falta o bearing validado (S61) e o upload GPX/FIT (dívida do ecossistema). 3D real = backlog pós-release. |

Estimativa até "pronto para submeter": ~0 sessão — o release está pronto para submeter. O bearing (S60c) é um incremento pós-release, não bloqueador. O que resta é validar o bearing (S61) e commitar.

Bloqueador não-código para monetização: licença Esri World Imagery (S57c/S57f) — revisar antes de monetizar ou trocar de provedor.

## SEÇÃO 11 — BACKLOG DA SESSÃO 61 (planejamento)

Base: repo em a3559c4 (origin sincronizado). Working tree pode ter activity_replay.dart (bearing), main.dart/feed_page.dart (remoção do POC), _poc_3d_test.dart (deletado), docs/HANDOFF.md (este handoff) — verificar com git status.

Ordem sugerida:
1. Verificar git status (S48e): git log --oneline -5 + git status --short --untracked-files=all. Esperado: HEAD == a3559c4, origin/main == a3559c4, working tree com as modificações da S60 (ver Seção 6).
2. Validar o bearing no Redmi (Prioridade 1): build APK → rumo-bearing-test.apk → instalar → abrir atividade → "▶ Reproduzir" → tela cheia → tocar no botão explore (topo esquerdo) → o mapa gira acompanhando a direção? Tocar de novo → volta ao 2D? Regressão OK (sem tocar no botão, replay idêntico ao S59)?
3. Se o bearing OK: commitar activity_replay.dart + remoção do POC (Seção 6) + commitar o handoff S60 + push.
4. Se o bearing NÃO OK: diagnosticar (o moveAndRotate pode ter comportamento diferente no replay; o AnimatedBuilder reconstrói a cada frame — pode haver conflito com o MapController.moveAndRotate síncrono no build; ajustar e revalidar). Não commitar até validar.
5. Confirmar backup do .jks — já confirmado na S60e. Nada a fazer.
6. Warnings de build (S59h) — deixar para sessão futura de upgrade (não agora).
7. 3D real (pitch) — backlog pós-release (flutter_map_maplibre). Não fazer agora.

Não esquecer:
- Licença Esri (S57c/S57f) — bloqueador não-código para monetização.
- 3D real (pitch) — inviável só com flutter_map; backlog pós-release (flutter_map_maplibre).
- Upload GPX/FIT — indisponível (file_picker/AGP 9).
- Warnings de build (S59h) — dívida técnica de médio/longo prazo.
- material.dart → material_ui.dart — dívida do ecossistema (S56d).

## SEÇÃO 12 — RESUMO EXECUTIVO PARA A S61

Primeiro: git status (S48e). Esperado: HEAD == a3559c4, origin/main == a3559c4, working tree com activity_replay.dart (bearing), main.dart/feed_page.dart (remoção do POC), _poc_3d_test.dart deletado, docs/HANDOFF.md (handoff S60).

Segundo: validar o bearing no Redmi — build APK → rumo-bearing-test.apk → instalar → abrir atividade → "▶ Reproduzir" → tela cheia → botão explore (topo esquerdo) → o mapa gira acompanhando a direção? Tocar de novo → volta ao 2D? Regressão OK?

Terceiro: se OK, commitar activity_replay.dart + remoção do POC + handoff S60 + push. Se NÃO OK, diagnosticar o bearing (conflito AnimatedBuilder × moveAndRotate síncrono no build) e revalidar — não commitar até validar.

Quarto: registrar que 3D real (pitch) é inviável só com flutter_map — backlog pós-release (flutter_map_maplibre). Confirmar backup do .jks (já confirmado na S60e).

Não esquecer:
- Licença Esri (S57c/S57f).
- 3D real (pitch) — backlog pós-release (flutter_map_maplibre).
- Upload GPX/FIT (file_picker/AGP 9).
- Warnings de build (S59h) — dívida técnica.
- material.dart → material_ui.dart (S56d).

O que NÃO fazer:
- Reconstruir arquivo a partir de Select-String (S47a).
- Assumir AuthService.instance (S47b).
- Rodar pytest sem container (S47c).
- Confiar no handoff sem git log/git status (S48e).
- Usar Get-Content -Skip no PS 5.1 (S50a).
- Usar attributionBuilder no TileLayer (S53d).
- Assumir que a faixa "DEBUG" é bug (S53e).
- Usar dart.exe com caminho completo (S54).
- Tentar adb install/adb uninstall (S54e).
- Assumir que o IgnorePointer do S54a existe no código (S56c — não existe).
- Tentar adicionar line_animator (S56b — conflito de dependência).
- Trocar material.dart por material_ui.dart agora (S56d).
- Rodar Copy-Item do APK sem conferir Test-Path (S56).
- Trocar a URL do Esri de {z}/{y}/{x} para {z}/{x}/{y} (S57c — a ordem do Esri é diferente e é intencional).
- Introduzir url_launcher sem confirmar o pubspec.yaml (S58e).
- Colar senha do keystore no chat (S59d — trocada; rodar keytool localmente e mandar só o SHA256).
- Mexer em Gradle/AGP/Kotlin agora (S59h — dívida técnica de médio/longo prazo, não bloquear o release).
- Regredir o 2D do replay ao implementar o 3D (S60 — cuidado ao mexer no ActivityReplay já validado).
- Assumir que o flutter_map tem pitch (S60a — não tem; só bearing). Para 3D real, flutter_map_maplibre (backlog pós-release).

Regra de ouro: não tenho acesso ao disco. Pedir Get-Content inteiro. Nunca inventar caminho. Nunca reescrever arquivo não recebido.