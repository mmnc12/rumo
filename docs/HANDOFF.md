Handoff da S59 — recomendação seguida

Vou escrever o handoff completo da S59 (release fechado, .jks OK, senha trocada, review final A–E OK, 3D como pedido ativo pós-release). Depois do handoff, entrego o percentual de prontidão (acordo 4).
HANDOFF — SESSÃO 59 (para a Sessão 60)
SEÇÃO 0 — LEIA PRIMEIRO (contexto operacional)

Regra de ouro (S21–S59, inalterada): Você não tem acesso ao disco do usuário. Toda informação chega por Get-Content -Encoding UTF8 ou saída de comando. Nunca inventar caminho. Nunca reescrever arquivo não recebido. Se precisar, pedir e esperar.

Acordos da Sessão 59 (reforçados no início e mantidos):

    Seguir as recomendações do assistente como plano padrão. Se recomendar A em vez de B, o plano é A. Para B, o usuário diz explicitamente. Reforçado na S59: "sempre vamos fazer o que você recomendar".

    Código sempre completo, mesmo em alteração parcial. Nada de diff parcial, nada de "… (resto igual)". Regra S47a mantida: não reconstruir arquivo a partir de pedaço.

    Handoff completo ao chegar em 70–80% do contexto. Não esperar 90%. Na S59, o handoff foi feito antes do gatilho (contexto em ~35–40%) porque o release foi fechado e o próximo passo (3D) merece sessão dedicada com contexto limpo. Recomendação registrada e seguida.

    Percentual de prontidão ao final do chat, depois do handoff (Seção 10).

    Aviso de limite do chat (mensurável) + declaração de que o limite do site/IA NÃO é mensurável. Registrado na S59: o limite do chat é mensurável (dispara handoff em 70–80%); o limite do site/IA não é mensurável pelo assistente; a mitigação é commit a cada etapa validada, para que nada se perca se o site cortar. O usuário pediu explicitamente na S58 que o assistente avise se o chat for acabar no meio do código — resposta mantida.

Regras críticas mantidas (S47–S58): S47a–g (auth, pytest, Docker, ApiException, AuthService); S48a–e (leitura em partes, friendlyErrorMessage, verificar antes de assumir); S49a–d; S50a–e (Get-Content -Skip no Select-Object, nunca no Get-Content); S51a–f; S52a–g; S53a–f; S54a–g; S55a–g (keystore, file_picker removido, Flutter 3.50.1, AGP 9); S56a–e (replay inline validado, line_animator descartado, correção do IgnorePointer, warning material.dart, tela cheia solicitada); S57a–f (tela cheia validada, toggle satélite/tempo/pace commitados, etapas 2.2/2.3 pendentes); S58a–i (etapas 2.2/2.3 commitadas, validação no Redmi, push dos 7 commits, atribuição completa via RichAttributionWidget, 3D como pedido ativo).

Adições S59 (NOVAS — esta sessão):

    S59a — Atribuição completa OSM/Esri (b765f2a) validada no Redmi (Testes 1–5 OK: ⓘ no canto inferior direito, expande ao tocar, mostra OSM ou Esri conforme o modo, sem crédito "flutter_map", não briga com toggle/X/rodapé, regressão rápida OK). Feature FECHADA e VALIDADA.

    S59b — Push de b765f2a (atribuição) + 396a04b (handoff S58) para origin/main. Confirmado: dddf099..396a04b main -> main. origin/main agora em 396a04b. Working tree limpo.

    S59c — Teste de restauração do .jks FECHADO e OK. key.properties aponta para D:\Rumo\keys\rumo-release.jks (via storeFile=../../../keys/rumo-release.jks, alias rumo). SHA256 do .jks = 81:C8:DF:AB:99:31:83:2B:EF:14:69:08:C7:CC:BC:27:E6:13:0E:DE:EE:48:6E:AD:18:69:2B:94:75:07:C9:8D — começa com 81:C8:, confere com o handoff. PrivateKeyEntry, RSA 2048, CN=Rumo, validade 29/11/2026 → 16/04/2054. É o keystore correto que assinou o APK release atual.

    S59d — Dívida de segurança FECHADA: o usuário colou a senha do keystore no chat da S59 e apagou em seguida. Trocou a senha do .jks (keytool -storepasswd + keytool -keypasswd) — registrado como resolvido. Recomendação mantida: nunca mais colar senha do keystore no chat; rodar keytool localmente e mandar só o SHA256.

    S59e — Review final do release FECHADO e OK (Blocos A–E). Auth, lista de atividades, detalhe, replay em tela cheia (play/pause, slider, chips de velocidade, toggle satélite, atribuição, X, rodapé), navegação. Nada regrediu. Bloco F (upload GPX/FIT) indisponível (file_picker removido, AGP 9) — não é regressão. Release pronto para submeter.

    S59f — Backup do .jks: o usuário não respondeu explicitamente se tem outra cópia do .jks em lugar seguro (nuvem, pendrive, outro PC). Registrado como pendente de confirmação no handoff. Recomendação: confirmar que existe pelo menos uma cópia em lugar seguro (o .jks só em D:\Rumo\keys\ é risco — se o HD morrer, perde a chave e não atualiza mais na Play Store). Não bloqueia o release atual.

    S59g — 3D (S58i) — decisão adiada para a S60. O usuário seguiu a recomendação ("sempre vamos fazer o que você recomendar"): handoff da S59 agora, 3D na S60. O 3D continua como PEDIDO ATIVO pós-release (Seção 8.2). Recomendação mantida: pós-release, sessão dedicada (~1–2 sessões, risco médio).

    S59h — Warnings de build (não-bloqueadores, dívida técnica registrada): Gradle 9.3.1 (quer ≥ 9.5.0), AGP 9.1.1 (quer ≥ 9.3.1), Kotlin 2.4.10 (quer ≥ 2.4.20), aviso de "migrate to Built-in Kotlin". Não bloquearam o build atual. Registrar como dívida técnica de médio/longo prazo (não mexer agora — mexer em Gradle/AGP/Kotlin no fechamento do release é risco desnecessário).

SEÇÃO 1 — TL;DR para quem chega agora

Estado do repo no fim da S59: HEAD == 396a04b (handoff S58), origin/main == 396a04b (sincronizado), working tree limpo. O release está FECHADO e pronto para submeter.

O que a S59 fez:

    Confirmou o estado do repo (git log/git status — S48e): HEAD 396a04b, origin/main dddf099 (2 commits atrás: b765f2a atribuição + 396a04b handoff S58).

    Build release (flutter clean → pub get → build apk --release) — APK gerado em android\app\build\outputs\apk\release\app-release.apk (bug S55e: CLI não acha, Test-Path confirma). Copiado para %USERPROFILE%\Desktop\rumo-atribuicao-test.apk.

    Validação no Redmi da atribuição completa (b765f2a) — OK (S59a). Feature FECHADA.

    Push de b765f2a + 396a04b para origin/main (S59b). Confirmado: dddf099..396a04b main -> main.

    Teste do .jks — OK (S59c). SHA256 81:C8:... confere, alias rumo, validade até 2054.

    Senha do .jks trocada (S59d) — dívida de segurança fechada.

    Review final do release (Blocos A–E) — OK (S59e). Nada regrediu. Release pronto para submeter.

    Handoff da S59 feito antes do gatilho (contexto ~35–40%) porque o release fechou e o 3D merece sessão dedicada (S59g).

O que a S59 NÃO fez (fica para a S60):

    3D (S58i) — decisão adiada para a S60. Pedido ativo pós-release. Recomendação: sessão dedicada (~1–2 sessões, risco médio).

    Confirmar backup do .jks (S59f) — pendente de confirmação do usuário.

    Upload GPX/FIT — indisponível (file_picker/AGP 9). Reativar quando o ecossistema migrar (flutter/flutter#180137).

    Warnings de build (Gradle/AGP/Kotlin) — dívida técnica de médio/longo prazo (S59h).

    Licença Esri — bloqueador não-código para monetização (S57c/S57f).

Ação imediata da S60:
powershell

cd D:\Rumo
git log --oneline -5
git status --short --untracked-files=all

Esperado: HEAD == 396a04b, origin/main == 396a04b, working tree limpo. Depois, decidir com o usuário: 3D agora (sessão dedicada) ou release já fechado + 3D pós-release? (Recomendação: 3D como próxima feature, sessão dedicada.)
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

    Keystore: D:\Rumo\keys\rumo-release.jks (apontado por D:\Rumo\mobile\android\key.properties, alias rumo, SHA256 81:C8:...). Senha trocada na S59 (S59d) — não repetir a senha antiga.

Git ao fim da S59:
text

396a04b (HEAD -> main, origin/main) docs: handoff da Sessao 58 (...)
b765f2a feat(mobile): atribuicao completa OSM/Esri via RichAttributionWidget (Sessao 58)
dddf099 feat(mobile): detalhe passa paceLabel e avgSpeedMps ao ActivityReplayPage (Sessao 58)
b8698ab feat(mobile): ActivityReplayPage repassa paceLabel e avgSpeedMps ao ActivityReplay (Sessao 58)
66d091f docs: handoff da Sessao 57 (...)

origin/main == 396a04b (sincronizado). Working tree limpo.

Atenção: o commit do handoff S59 (este arquivo) ainda não foi commitado — será commitado na S60, no início (ver Seção 6).
SEÇÃO 3 — O QUE FOI FEITO NA SESSÃO 59 (detalhado)

3.1 Verificação de estado (S48e)
git log --oneline -5 + git status --short --untracked-files=all → HEAD 396a04b, origin/main dddf099 (2 commits atrás), working tree limpo. O handoff da S58 já estava commitado (396a04b), diferente do que o handoff previa (b765f2a) — o commit do handoff entrou por cima. Tudo bem.

3.2 Build release
flutter clean → flutter pub get → flutter build apk --release. Gradle assembleRelease em 25,8s. O CLI reportou "Gradle build failed to produce an .apk file" — bug conhecido S55e (CLI + AGP 9): o APK é gerado em android\app\build\outputs\apk\release\app-release.apk, não em build\app\outputs\flutter-apk\. Test-Path confirmou True. Copy-Item para %USERPROFILE%\Desktop\rumo-atribuicao-test.apk (com Test-Path antes — regra S56). Warnings de build (Gradle 9.3.1, AGP 9.1.1, Kotlin 2.4.10, "migrate to Built-in Kotlin") — não-bloqueadores, registrados como dívida técnica (S59h).

3.3 Validação no Redmi da atribuição completa (S59a)
APK rumo-atribuicao-test.apk instalado manualmente no Redmi. Roteiro da Seção 8.4 do handoff S58 (Testes 1–5): ⓘ no canto inferior direito, expande ao tocar, mostra "© OpenStreetMap contributors" (OSM) ou "Esri, Maxar, Earthstar Geographics" (Esri), sem crédito "flutter_map", não briga com toggle/X/rodapé, regressão rápida OK. Resultado: OK. Feature FECHADA e VALIDADA.

3.4 Push (S59b)
git push → dddf099..396a04b main -> main (17 objetos, 11.50 KiB). Confirmado: origin/main == 396a04b. Working tree limpo.

3.5 Teste do .jks (S59c)
Get-Content "D:\Rumo\mobile\android\key.properties" → storeFile=../../../keys/rumo-release.jks (resolve para D:\Rumo\keys\rumo-release.jks), keyAlias=rumo. (As linhas de senha foram coladas no chat e apagadas — ver S59d.) keytool -list -v -keystore "D:\Rumo\keys\rumo-release.jks" -alias rumo → SHA256 81:C8:DF:AB:99:31:83:2B:EF:14:69:08:C7:CC:BC:27:E6:13:0E:DE:EE:48:6E:AD:18:69:2B:94:75:07:C9:8D (começa com 81:C8:, confere com o handoff). PrivateKeyEntry, RSA 2048, CN=Rumo, validade 29/11/2026 → 16/04/2054. Keystore correto. Teste FECHADO e OK.

3.6 Senha trocada (S59d)
O usuário colou a senha do keystore no chat da S59 e apagou em seguida. Trocou a senha do .jks (keytool -storepasswd + keytool -keypasswd). Dívida de segurança FECHADA. Recomendação mantida: nunca colar senha do keystore no chat; rodar keytool localmente e mandar só o SHA256.

3.7 Review final do release (S59e)
Blocos A–E no Redmi com o rumo-atribuicao-test.apk (gerado a partir de 396a04b):

    A — Auth: login OK.

    B — Lista de atividades: carrega, scroll OK, tocar abre detalhe.

    C — Detalhe: mapa com track, métricas coerentes, "▶ Reproduzir" abre replay em tela cheia.

    D — Replay em tela cheia: play/pause, slider, chips de velocidade, toggle satélite, atribuição ⓘ, X, rodapé — tudo OK.

    E — Navegação: voltar do detalhe → lista → outra atividade → OK.

    F — Upload GPX/FIT: indisponível (file_picker/AGP 9) — não é regressão.
    Resultado: tudo como esperado. Nada regrediu. Release pronto para submeter.

3.8 Handoff da S59 (S59g)
Feito antes do gatilho de 70–80% (contexto ~35–40%) porque o release fechou e o 3D merece sessão dedicada. Recomendação seguida pelo usuário ("sempre vamos fazer o que você recomendar"): handoff agora, 3D na S60.
SEÇÃO 4 — CONTRATOS DO BACKEND (INALTERADOS)

Nenhuma mudança no backend desde S39. 180 testes passando. Contratos: POST /auth/register (público, 3/hour), PUT /users/me, ApiException.message, 401 sem revogação. O replay não tocou no backend. O Activity (mobile) expõe durationS, distanceM, elevationGainM, calories, avgPaceSPerKm, avgSpeedMps, bbox, e getters paceLabel, durationLabel, distanceLabel, caloriesLabel, startedAtLabel.
SEÇÃO 5 — TESTE MANUAL — STATUS NA S59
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
—	Backup do .jks em lugar seguro	⚠️ Pendente de confirmação (S59f)
—	Flyover 3D (S58i)	❌ Pedido ativo, decisão adiada para S60 (S59g)
SEÇÃO 6 — COMMITS PENDENTES / ESTADO DO REPO

Estado no início da S60:
powershell

cd D:\Rumo
git log --oneline -5
git status --short --untracked-files=all

Esperado: HEAD == 396a04b, origin/main == 396a04b, working tree limpo (ou docs/HANDOFF.md modificado se o handoff S59 não foi commitado ainda — nesse caso, commitar primeiro).

Commit deste handoff (quando colar em docs/HANDOFF.md, na S60):
powershell

cd D:\Rumo
git add docs/HANDOFF.md
git commit -m "docs: handoff da Sessao 59 (release fechado: atribuicao validada e pushada, .jks OK, senha trocada, review final A-E OK; 3D adiado para S60)"
git push

Atenção: o push acima sobe só o commit do handoff S59 (o 396a04b já está no origin/main). Se o handoff S59 ainda não foi commitado, commitar antes.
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
Copy-Item "D:\Rumo\mobile\android\app\build\outputs\apk\release\app-release.apk" "$env:USERPROFILE\Desktop\rumo-release.apk" -Force

Leitura de arquivos: <250 linhas: Get-Content <arquivo> -Encoding UTF8; 250–600: 2 partes (| Select-Object -First 250 e | Select-Object -Skip 250); 600+: 3 partes. NUNCA Get-Content arquivo -Skip N (S50a).
SEÇÃO 8 — DÍVIDAS TÉCNICAS E BACKLOG DETALHADO

8.1 Fechadas na S59

    Atribuição completa OSM/Esri validada no Redmi. ✅

    Push de b765f2a + 396a04b para origin/main. ✅

    Teste de restauração do .jks — SHA256 confere. ✅

    Senha do .jks trocada (dívida de segurança fechada). ✅

    Review final do release (Blocos A–E) OK. ✅

    Handoff da S59 antes do gatilho (release fechado, 3D para S60). ✅

8.2 Abertas / pendentes (S60)

Prioridade 1 — 3D (S58i) — PEDIDO ATIVO DO USUÁRIO. O usuário pediu explicitamente: "tem como colocar o Rumo em 3D semelhante ao Strava". Tecnicamente possível no flutter_map (pitch/bearing/animateCamera), sem pagar nada (o 3D do Strava é pago para o Strava, não para o Rumo). Feature nova (~1–2 sessões, risco médio) — mexe no ActivityReplay já validado (cuidado para não regredir o 2D). Sessão dedicada na S60 (recomendação registrada na S59g). Escopo sugerido: câmera com pitch (inclinação) e bearing (rotação) dinâmicos, sobrevoo da rota acompanhando o rumo. Não é bloqueador do release — o release já está fechado e pronto para submeter.

Prioridade 2 — Confirmar backup do .jks (S59f). O usuário não respondeu explicitamente se tem outra cópia do .jks em lugar seguro. Recomendação: confirmar que existe pelo menos uma cópia (nuvem, pendrive, outro PC). O .jks só em D:\Rumo\keys\ é risco — se o HD morrer, perde a chave e não atualiza mais na Play Store. Não bloqueia o release atual.

Prioridade 3 — Warnings de build (S59h). Gradle 9.3.1 (quer ≥ 9.5.0), AGP 9.1.1 (quer ≥ 9.3.1), Kotlin 2.4.10 (quer ≥ 2.4.20), "migrate to Built-in Kotlin". Não bloquearam o build atual. Dívida técnica de médio/longo prazo. Não mexer agora (mexer em Gradle/AGP/Kotlin no fechamento do release é risco desnecessário). Planejar sessão futura de upgrade.

Prioridade 4 — Reativar o file_picker quando o ecossistema migrar para AGP 9 (flutter/flutter#180137). Restaurar file_picker: ^13.3.3 no pubspec e o upload_page.dart original (commit c0ce0dd).

Prioridade 5 — Migração material.dart → material_ui.dart (S56d). Dívida do ecossistema. Só quando o Flutter estabilizar a API do material_ui. Não fazer agora.

Backlog pós-release — Flyover 3D (estilo Strava Flyover). PEDIDO ATIVO DO USUÁRIO (S58i). Ver Prioridade 1 acima. ~1–2 sessões, risco médio.

Backlog pós-release — Replay fiel com pace variável (Opção B). Exige timestamp por ponto no ActivityTrack + parser GPX/FIT + TrackResponse. ~2–3 sessões, risco médio em prod.

Backlog pós-release — Replay no web. Sessão separada. O ActivityReplay é puro Dart (sem código nativo), então deve funcionar no web, mas precisa validar o flutter_map web.

Backlog pós-release — Marcador com seta orientada pelo heading (em vez de círculo). Refinamento visual.

Backlog pós-release — Licença Esri. Antes de monetizar o Rumo, revisar a licença do Esri World Imagery (uso gratuito só para apps sem receita e <1M tiles/mês) ou trocar de provedor (MapTiler/Mapbox com chave gratuita). Bloqueador não-código para o lançamento comercial.

8.3 (Histórico) Replay animado — visão técnica da S55–S59
Opção A (velocidade constante) executada nas S56 (inline), S57 (tela cheia + satélite + tempo + pace), S58 (etapas 2.2/2.3 + atribuição completa) e S59 (validação da atribuição + push + review final). Opção B (pace variável) permanece no backlog pós-release.
SEÇÃO 9 — PEDIDO EXPLÍCITO DO USUÁRIO (histórico + S59)

    S21–S58: acordos mantidos. S57 — tela cheia executada e validada. S58 — etapas 2.2/2.3 + validação + push; atribuição completa commitada; 3D registrado como pedido ativo (S58i).

    S59 — pedido executado: validação da atribuição no Redmi (S59a) + push (S59b) + teste do .jks (S59c) + senha trocada (S59d) + review final A–E (S59e). Release FECHADO e pronto para submeter.

    S59 — pedido novo (S59g): o usuário reforçou "sempre vamos fazer o que você recomendar". Recomendação: handoff da S59 agora (release fechado), 3D na S60 (sessão dedicada). Seguida.

    S59 — 3D (S58i): decisão adiada para a S60. Continua como PEDIDO ATIVO pós-release (Seção 8.2, Prioridade 1). Não é bloqueador — o release já está pronto.

    S59 — segurança: o usuário colou a senha do keystore no chat, apagou e trocou a senha (S59d). Dívida fechada. Recomendação mantida: nunca colar senha do keystore no chat; rodar keytool localmente e mandar só o SHA256.

SEÇÃO 10 — PERCENTUAL DE PRONTIDÃO DO PROJETO (fim da Sessão 59)
Área	%	Observação
Backend	~95%	inalterado (180 testes, ruff; prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,9%	subiu de ~99,7% (S58): atribuição validada e pushada, .jks íntegro, senha trocada, review final A–E OK. Upload GPX/FIT indisponível (file_picker/AGP 9) — dívida conhecida.
Bloqueadores não-código	~20%	inalterado: licença Esri (bloqueador para monetização futura), contas Google Play/Apple e keystore OK.
MVP consolidado	~98%	subiu de ~96% (S58): release fechado e pronto para submeter. Falta apenas o 3D (pedido ativo, pós-release) e o upload GPX/FIT (dívida do ecossistema).

Estimativa até "pronto para submeter": ~0 sessão — o release está pronto para submeter. O que resta é a decisão do 3D (S60) e a confirmação do backup do .jks (não bloqueia).

Bloqueadores não-código para o lançamento comercial (além dos já conhecidos): licença Esri World Imagery (S57c/S57f) — revisar antes de monetizar ou trocar de provedor.
SEÇÃO 11 — BACKLOG DA SESSÃO 60 (planejamento)

Base: repo em 396a04b. Working tree limpo (ou docs/HANDOFF.md modificado se o handoff S59 não foi commitado). origin/main em 396a04b (sincronizado).

Ordem sugerida:

    Verificar git status (S48e): git log --oneline -5 + git status --short --untracked-files=all. Esperado: HEAD == 396a04b, origin/main == 396a04b, working tree limpo (ou docs/HANDOFF.md modificado — se sim, commitar o handoff S59 primeiro: git add docs/HANDOFF.md + git commit -m "docs: handoff da Sessao 59 (...)" + git push).

    Decidir com o usuário: 3D agora (sessão dedicada) ou release já fechado + 3D pós-release? Recomendação: 3D como próxima feature, sessão dedicada (S60). O release já está pronto para submeter — o 3D não é bloqueador.

    Se 3D (recomendação): planejar a sessão dedicada (~1–2 sessões, risco médio). Escopo: câmera com pitch/bearing dinâmicos no ActivityReplay, sobrevoo da rota acompanhando o rumo. Cuidado para não regredir o 2D já validado (o ActivityReplay é o mesmo arquivo). Antes de mexer, ler activity_replay.dart inteiro (503 linhas, 2 partes). Começar por um POC isolado (um toggle "3D" no replay, sem quebrar o 2D).

    Confirmar backup do .jks (S59f) — perguntar ao usuário se tem cópia em lugar seguro; se não, recomendar backup.

    Warnings de build (S59h) — deixar para sessão futura de upgrade (não agora).

Não esquecer:

    Licença Esri (S57c/S57f) — bloqueador não-código para monetização.

    3D (S58i) — PEDIDO ATIVO, sessão dedicada (S60).

    Backup do .jks — confirmar (S59f).

    Warnings de build — dívida técnica de médio/longo prazo (S59h).

    file_picker — reativar quando o ecossistema migrar para AGP 9.

    material.dart → material_ui.dart — dívida do ecossistema (S56d).

SEÇÃO 12 — RESUMO EXECUTIVO PARA A S60

Primeiro: git status (S48e). Esperado: limpo em 396a04b, origin/main em 396a04b (sincronizado). Se docs/HANDOFF.md estiver modificado, commitar o handoff S59 primeiro.

Segundo: decidir com o usuário — 3D agora (sessão dedicada) ou 3D pós-release? Recomendação: 3D como próxima feature, sessão dedicada (S60). O release já está pronto para submeter; o 3D não é bloqueador.

Terceiro: se 3D, planejar a sessão dedicada (~1–2 sessões, risco médio) — ler activity_replay.dart inteiro antes de mexer, POC isolado (toggle "3D" no replay), cuidado para não regredir o 2D validado.

Quarto: confirmar backup do .jks (S59f) + registrar warnings de build (S59h) como dívida técnica de médio/longo prazo.

Não esquecer:

    Licença Esri (S57c/S57f).

    3D (S58i) — PEDIDO ATIVO, sessão dedicada (S60).

    Backup do .jks — confirmar (S59f).

    Warnings de build (S59h) — dívida técnica.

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

    Introduzir url_launcher sem confirmar o pubspec.yaml (S58e).

    Colar senha do keystore no chat (S59d — trocada; rodar keytool localmente e mandar só o SHA256).

    Mexer em Gradle/AGP/Kotlin agora (S59h — dívida técnica de médio/longo prazo, não bloquear o release).

    Regredir o 2D do replay ao implementar o 3D (S60 — cuidado ao mexer no ActivityReplay já validado).

Regra de ouro: não tenho acesso ao disco. Pedir Get-Content inteiro. Nunca inventar caminho. Nunca reescrever arquivo não recebido.
PERCENTUAL DE PRONTIDÃO (acordo 4 — entrega após o handoff)
Área	% atual	Estimativa até "pronto para submeter"
Backend	~95%	inalterado (180 testes, ruff, prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,9%	subiu de ~99,7% (S58): atribuição validada e pushada, .jks íntegro, senha trocada, review final A–E OK. Upload GPX/FIT indisponível (file_picker/AGP 9).
Bloqueadores não-código	~20%	inalterado: licença Esri (monetização), contas Google Play/Apple e keystore OK.
MVP consolidado	~98%	subiu de ~96% (S58): release fechado e pronto para submeter. Falta apenas o 3D (pedido ativo, pós-release) e o upload GPX/FIT (dívida do ecossistema).

Estimativa até "pronto para submeter": ~0 sessão — o release está pronto para submeter. O que resta é a decisão do 3D (S60) e a confirmação do backup do .jks (não bloqueia).

Bloqueador não-código para monetização: licença Esri World Imagery (S57c/S57f) — revisar antes de monetizar ou trocar de provedor.