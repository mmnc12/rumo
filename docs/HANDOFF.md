HANDOFF — SESSÃO 54 (para a Sessão 55)
SEÇÃO 0 — LEIA PRIMEIRO (contexto operacional)
Regra de ouro (S21–S54, inalterada): Você não tem acesso ao disco do usuário. Toda informação chega por Get-Content -Encoding UTF8 ou saída de comando. Nunca inventar caminho. Nunca reescrever arquivo não recebido. Se precisar, pedir e esperar.

Regras críticas mantidas: código sempre completo (não diff parcial); handoff completo ao chegar em 70–80% do contexto; avisar sobre limite do chat e limite do site/IA (o segundo não é mensurável pelo assistente — declarar essa limitação); percentual de prontidão ao final; seguir as recomendações do assistente como plano padrão.

Adições S47–S53 (mantidas — consulte os handoffs anteriores para o texto integral):

S47a–S47g (auth, pytest, Docker, ApiException, AuthService).

S48a–S48e (leitura em partes, friendlyErrorMessage, verificar antes de assumir, error_message.dart).

S49a–S49d (map literal, null-aware, redirect /register, POST /auth/register).

S50a–S50e (Get-Content -Skip, spinner upload, ProfilePage, RefreshIndicator, empty states).

S51a–S51f (401 global, onUnauthorized, AuthService, refreshListenable, discarded_futures).

S52a–S52g (Onda B commitada, APK debug, bloco temporário, friendly timeout, mapa cosmético, barra de baixo não confirmada, cota do site).

S53a–S53f (Onda B validada, Item 7 completo, fix FAB, fix mapa, faixa DEBUG não é bug, commit dee0281).

Adições S54 (NOVAS — esta sessão):

S54a — Bug do toque no mapa do card corrigido. Sintoma: no feed, tocar no título abria o detalhe, mas tocar em cima do mapa não fazia nada. Funcionava no web, falhava no mobile. Causa: o FlutterMap (mesmo com InteractiveFlag.none) consumia o toque no canvas de tiles antes de borbulhar para o GestureDetector externo. HitTestBehavior.opaque no GestureDetector externo não bastou no mobile (venceu a arena de gestos via Impeller/Skia). Fix: envolver o ActivityMap.fromBbox num IgnorePointer dentro do GestureDetector externo. IgnorePointer(ignoring: true) remove o FlutterMap da arena de gestos; o GestureDetector externo (opaque) recebe o toque e abre o detalhe. Seguro porque no modo bbox o mapa é estático (sem pan/zoom/toggle); no modo track (interactive: true) o IgnorePointer não é aplicado — o mapa do detalhe continua arrastável. Arquivo: mobile/lib/widgets/activity_card.dart. Commit 1fa7301. Validado pelo usuário no Redmi: toque no mapa abre o detalhe.

S54b — Item 8 (Splash + Ícone) VALIDADO visualmente. Os artefatos já estavam commitados desde a S42 (mipmaps Android + AppIcon iOS + splash nativa). Na S54 rodamos flutter_launcher_icons e flutter_native_splash:create para confirmar — produziram bytes idênticos (sem diff no git, exceto AndroidManifest.xml). O usuário validou visualmente no Redmi: ícone do launcher = raio laranja em fundo bege #fff7ed (o logo1024.png); splash ao abrir = mesmo raio laranja. Item 8 fechado.

S54c — Item 13 (parcial): BOM removido do AndroidManifest.xml. O flutter_native_splash reescreveu o AndroidManifest.xml sem o BOM (EF BB BF), e os acentos ficaram corretos no diff (Sessão, Permissão). Commit df2bc60. Pendente: verificar se o build.gradle.kts tem BOM; corrigir o encoding dos comentários com ? em outros arquivos, se houver.

S54d — Reversão do splash web. O flutter_native_splash injetou CSS/JS de splash no mobile/web/index.html e criou mobile/web/splash/img/*.png (8 arquivos). Como o web está em produção (rumo-wheat.vercel.app) e o Item 8 é sobre mobile, revertamos: git checkout -- mobile/web/index.html + Remove-Item -Recurse -Force mobile\web\splash. Lição: ao rodar flutter_native_splash:create, ele mexe no web também. Se não quisermos splash web, reverter depois.

S54e — adb indisponível no ambiente. O driver ADB do Windows está com Status: Unknown (Get-PnpDevice -Class "AndroidUsbDeviceClass"). O Windows vê o Redmi como WPD/MTP e Bluetooth, mas não como ADB. O usuário preferiu gerar o APK e instalar manualmente no celular (via arquivo), sem adb. Consequência: validações de device são feitas por instalação manual + relato visual do usuário. Os scripts adb install / adb uninstall não funcionam neste ambiente — não perder tempo tentando.

S54f — Commit de fechamento. df2bc60 (HEAD → main, origin/main) — chore(mobile): remove BOM do AndroidManifest (Item 13) + splash/icone validados (Item 8) (Sessao 54). Working tree limpo.

S54g — Replay animado do percurso (NOVA funcionalidade pedida pelo usuário). O usuário quer, no mobile e no web, uma animação de replay do percurso — como o Flyby do Strava e o Relive — mostrando o deslocamento ao longo do trajeto, com indicação de tempo gasto por trecho/volta. Vale para qualquer atividade de movimento (corrida, pedalada, caminhada). Ainda não implementado — incrementado no backlog da S55 (Seção 8.3). Visão técnica registrada abaixo.

SEÇÃO 1 — TL;DR para quem chega agora
Estado do repo no fim da S54: HEAD == origin/main == df2bc60. Working tree limpo. O APK debug instalado no Redmi (instalação manual) tem: fix do toque no mapa, ícone raio laranja, splash raio laranja, AndroidManifest sem BOM. A faixa "DEBUG" no canto superior direito ainda aparece — é o banner padrão do build debug (S53e); some no release (Item 10).

O que a S54 fez:

Corrigiu o bug do toque no mapa do card (S54a) — commit 1fa7301, validado no Redmi.

Validou o Item 8 (ícone + splash) visualmente no Redmi (S54b).

Removeu o BOM do AndroidManifest.xml (S54c) — commit df2bc60.

Reverteu o splash web injetado pelo flutter_native_splash (S54d).

Diagnosticou o adb quebrado (S54e) — validação manual.

Registrou o pedido de replay animado do percurso (S54g) — backlog S55.

O que a S54 NÃO fez (fica para a S55):

Item 10 (Keystore + signingConfigs) — não iniciado. É o último grande bloqueador de código antes do release.

Item 13 (restante) — verificar BOM do build.gradle.kts; corrigir encoding dos comentários com ?.

Replay animado do percurso (mobile + web) — S54g, backlog prioritário da S55.

Reintroduzir a atribuição do OSM no mapa (S53d) antes do release.

Ação imediata da S55:

cd D:\Rumo; git status --short --untracked-files=all → esperado: working tree limpo.

Perguntar ao usuário: começar o Item 10 (keystore) ou o replay animado (S54g)? Recomendação: Item 10 primeiro (é o bloqueador do release; o replay é feature nova). O Item 10 depende do usuário decidir onde guardar o keystore e as senhas.

Se Item 10: seguir a Seção 8.3 (keytool, key.properties, signingConfigs.release, build --release, validar que a faixa DEBUG some).

Se replay: seguir a Seção 8.3 (S54g) — primeiro confirmar se o ActivityTrack tem timestamp por ponto.

SEÇÃO 2 — PRODUÇÃO E AMBIENTE
Backend: https://rumo-api-5s0b.onrender.com

Frontend Web: https://rumo-wheat.vercel.app

Repo local: D:\Rumo

Flutter: 3.47.9 / Dart 3.13.7 (C:\Users\nasci\flutter). Atenção: dart.exe não existe em C:\Users\nasci\flutter\bin — só dart (sem extensão) e dart.bat. Usar & "C:\Users\nasci\flutter\bin\flutter.bat" pub run <pacote> (funciona, com aviso de deprecated) ou dart.bat — nunca dart.exe com caminho completo (S54).

SO: Windows 11 (26H2), PowerShell 5.1

Python: 3.13.7 (venv em D:\Rumo\backend\venv)

Android SDK: C:\Users\nasci\AppData\Local\Android\Sdk (SDK 36.0.0, NDK 27.0)

Android Studio: C:\Program Files\Android\Android Studio\bin\studio64.exe

Celular de teste: Redmi Note 8 (Android 10, API 29, arm64). adb NÃO funciona (driver Status: Unknown — S54e). Instalação manual do APK (gerar, copiar para o celular, instalar). Validação visual pelo usuário.

Emulador: emulador1 — NÃO usar (S45g)

Docker Desktop: instalado e rodando. rumo-postgres (postgis/postgis:16-3.4, 5432), rumo-redis (redis:7-alpine, 6379), rumo_postgres_test (postgis/postgis:16-3.4, 5433 — sob demanda).

Git ao fim da S54:

text
df2bc60  (HEAD -> main, origin/main) chore(mobile): remove BOM do AndroidManifest (Item 13) + splash/icone validados (Item 8) (Sessao 54)
1fa7301  fix(mobile): toque no mapa do card abre o detalhe (IgnorePointer no FlutterMap) (Sessao 54)
4f28b79  docs: handoff da Sessao 53 (Onda B validada, Item 7 completo, fix FAB/mapa, licoes S53a-f)
SEÇÃO 3 — O QUE FOI FEITO NA SESSÃO 54 (detalhado)
3.1 Verificação inicial (S48e)
git status limpo, HEAD em 1fa7301 (fix do mapa da S54). O handoff S53 estava commitado (4f28b79).

3.2 Bug do toque no mapa (S54a)
Sintoma: tocar no título do card abre o detalhe; tocar no mapa não.

Funcionava no web, falhava no mobile.

Primeira tentativa: behavior: HitTestBehavior.opaque no GestureDetector do mapa. Não resolveu no mobile.

Segunda tentativa (correta): IgnorePointer envolvendo o ActivityMap.fromBbox, dentro do GestureDetector externo.

flutter analyze → No issues found!. Validado no Redmi pelo usuário: toque no mapa abre o detalhe. Mapa do detalhe (modo track) continua arrastável.

Commit 1fa7301.

3.3 Item 8 — validação (S54b)
flutter_launcher_icons e flutter_native_splash:create rodados via flutter.bat pub run (o dart.exe não existe no PATH).

Ambos geraram com sucesso. Mipmaps Android confirmados (launcher_icon.png em hdpi/mdpi/xhdpi/xxhdpi/xxxhdpi + launcher_icon.xml em anydpi-v26). AppIcon iOS confirmado (20×20 até 1024).

git status mostrou apenas AndroidManifest.xml, Info.plist, web/index.html e web/splash/*.png — os artefatos de ícone/splash nativos já estavam commitados desde a S42 (bytes idênticos).

Info.plist: só normalização LF→CRLF (sem mudança de conteúdo) — git checkout limpou.

web/: revertido (S54d).

Usuário validou visualmente: ícone raio laranja + splash raio laranja. Item 8 fechado.

3.4 Item 13 parcial (S54c)
AndroidManifest.xml sem BOM após o flutter_native_splash. Acentos corretos no diff. Commit df2bc60.

Pendente: verificar BOM do build.gradle.kts; corrigir encoding dos comentários com ? (se houver em outros arquivos).

3.5 Reversão do splash web (S54d)
git checkout -- mobile/web/index.html + Remove-Item -Recurse -Force mobile\web\splash.

Lição: flutter_native_splash:create mexe no web também. Reverter se não quisermos splash web.

3.6 Diagnóstico do adb (S54e)
adb devices vazio. Get-PnpDevice -Class "AndroidUsbDeviceClass" → Status: Unknown (2× Android Composite ADB Interface).

Windows vê o Redmi como WPD/MTP e Bluetooth, mas não como ADB.

Usuário optou por instalação manual do APK (gerar, copiar para o celular, instalar). Não perder tempo com adb na S55.

3.7 Pedido de replay animado (S54g)
O usuário quer animação de replay do percurso (como Flyby do Strava / Relive), mobile e web, com tempo por trecho/volta. Vale para qualquer atividade de movimento.

Não implementado — backlog S55.

SEÇÃO 4 — CONTRATOS DO BACKEND (INALTERADOS)
Nenhuma mudança de código no backend desde S39. 180 testes passando. Contratos relevantes (inalterados desde S49):

POST /auth/register: público, @limiter.limit("3/hour"). Body = UserCreate. 201 → UserResponse. 409 com dois detail diferentes: "Email já cadastrado" / "Username já cadastrado". 422 validação. 429 rate limit.

PUT /users/me aceita weight_kg?, height_cm?, full_name? (sem username/email/birth_date — S48c).

ApiException.message já contém o detail do FastAPI.

401: token JWT ausente/malformado/expirado. Sem endpoint de revogação.

Para o replay animado (S54g): provavelmente nenhum endpoint novo é necessário — os pontos GPS com timestamp devem vir no ActivityTrack (a confirmar na S55). Se o ActivityTrack não tiver timestamp por ponto, aí sim precisamos avaliar se o backend precisa expor (ou se o GPX/FIT original tem e o parser mobile descarta).

SEÇÃO 5 — TESTE MANUAL — STATUS NA S54
#	Fluxo	Status
7.1–7.10	Item 7 completo (S53)	✅ Validado
—	Fix toque no mapa (S54a)	✅ Validado no Redmi
—	Item 8 (ícone + splash)	✅ Validado visualmente
—	Faixa "DEBUG"	⏳ Some no release (Item 10)
SEÇÃO 6 — COMMITS PENDENTES / ESTADO DO REPO
Estado esperado no início da S55:

text
cd D:\Rumo
git log --oneline -3
git status --short --untracked-files=all
Esperado: HEAD == origin/main == df2bc60. Working tree limpo.

Commit deste handoff (quando colar em docs/HANDOFF.md):

text
cd D:\Rumo
git add docs/HANDOFF.md
git commit -m "docs: handoff da Sessao 54 (fix toque mapa, Item 8 validado, Item 13 parcial, replay animado no backlog, adb quebrado)"
git push
SEÇÃO 7 — SCRIPTS ÚTEIS (inalterados, com ajuste S54)
Backend (igual):

text
cd D:\Rumo\backend
docker compose -f docker-compose.test.yml up -d
.\venv\Scripts\Activate.ps1
python -m pytest -q          # Esperado: 180 passed
ruff check .                 # Esperado: All checks passed!
Flutter analyze:

text
cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" analyze
Build APK debug:

text
cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" build apk --debug
# Saída: D:\Rumo\mobile\build\app\outputs\flutter-apk\app-debug.apk
Instalar no Redmi: NÃO usar adb (S54e). Copiar o APK para o celular (cabo/MTP, Google Drive, etc.) e instalar manualmente. Validar visualmente.

Rodar pacotes Dart (S54): dart.exe não existe. Usar:

text
& "C:\Users\nasci\flutter\bin\flutter.bat" pub run <pacote>
Leitura de arquivos (S48a + S50a):

<250 linhas: Get-Content <arquivo> -Encoding UTF8

250–600: 2 partes (| Select-Object -First 250 e | Select-Object -Skip 250)

600+: 3 partes (First 400 / Skip 400 First 400 / Skip 800)

NUNCA Get-Content arquivo -Skip N (não existe no PS 5.1 — S50a).

Descobrir onde está algo:

text
cd D:\Rumo\mobile\lib
Get-ChildItem -Recurse -Filter *.dart | Select-String -Pattern "termo" -CaseSensitive:$false | Select-Object Path, LineNumber, Line | Format-Table -AutoSize -Wrap
Contar linhas:

text
(Get-Content D:\Rumo\mobile\lib\caminho\arquivo.dart -Encoding UTF8).Count
SEÇÃO 8 — DÍVIDAS TÉCNICAS E BACKLOG DETALHADO
8.1 Fechadas na S54
Bug do toque no mapa do card (S54a). ✅

Item 8 — ícone + splash validados (S54b). ✅

Item 13 parcial — BOM do AndroidManifest.xml (S54c). ✅

Reversão do splash web (S54d). ✅

8.2 Abertas / pendentes (S55)
Prioridade 1 — Item 10 (Keystore + signingConfigs) — último grande bloqueador de código antes do release.

Bloqueio: usuário precisa decidir onde guardar o keystore .jks + senhas (recomendação: D:\Rumo\keys\rumo-release.jks, fora do repo, + backup em pendrive e nuvem).

Atenção: o keystore é irreversível — se perder, não dá para republicar o app na Play Store com a mesma identidade.

Passos na Seção 8.3.

Prioridade 2 — Replay animado do percurso (S54g) — mobile + web.

Visão técnica na Seção 8.3.

Primeiro passo: confirmar se o ActivityTrack tem timestamp por ponto (pedir mobile/lib/models/activity_track.dart).

Prioridade 3 — Item 13 (restante).

Verificar BOM do build.gradle.kts (fazer junto com o Item 10, mesmo arquivo).

Corrigir encoding dos comentários com ? (se houver em outros arquivos).

Prioridade 4 — Reintroduzir a atribuição do OSM no mapa (S53d).

Antes do release. Exigência de termos do OSM. Usar RichAttributionWidget dentro do Stack ou Positioned com texto dentro do mapa — não attributionBuilder no TileLayer (não existe na versão atual do flutter_map — S53d).

8.3 Backlog para S55+ (passo a passo)
Item 10 — Keystore + signingConfigs (~0,5 sessão)
Antes de começar: usuário decide onde guardar o keystore e as senhas. Recomendação:

Keystore: D:\Rumo\keys\rumo-release.jks (criar a pasta keys/, adicionar ao .gitignore).

Senha do keystore e da key: mínimo 6 caracteres; anotar em local seguro (gerenciador de senhas).

Alias: rumo.

Validade: 10000 dias.

Passo 1 — Gerar o keystore:

text
cd D:\Rumo
New-Item -ItemType Directory -Force -Path keys
keytool -genkey -v -keystore keys\rumo-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias rumo
(O keytool vem com o JDK do Android Studio. Se não estiver no PATH: & "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe" ....)

Passo 2 — Criar mobile/android/key.properties (fora do git):

text
storePassword=<senha do keystore>
keyPassword=<senha da key>
keyAlias=rumo
storeFile=../../keys/rumo-release.jks
Adicionar key.properties e keys/ ao .gitignore (verificar se já estão).

Passo 3 — Editar mobile/android/app/build.gradle.kts: adicionar bloco signingConfigs { create("release") { ... } } lendo de key.properties, e trocar signingConfig = signingConfigs.getByName("debug") por signingConfig = signingConfigs.getByName("release") no buildTypes.release.

Passo 4 — Build release:

text
cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" build apk --release
Saída: D:\Rumo\mobile\build\app\outputs\flutter-apk\app-release.apk.

Passo 5 — Validar no Redmi (instalação manual): a faixa "DEBUG" no canto superior direito deve sumir. Se sumir, Item 10 fechado.

Passo 6 — Backup do keystore: copiar keys\rumo-release.jks para pendrive + nuvem. Fazer antes de qualquer push.

Replay animado do percurso (S54g) — mobile + web (~1–2 sessões)
Objetivo: animação de replay do percurso (como Flyby do Strava / Relive), mostrando o deslocamento ao longo do trajeto, com tempo por trecho/volta. Vale para qualquer atividade de movimento.

Primeiro passo — confirmar o modelo:

text
Get-Content D:\Rumo\mobile\lib\models\activity_track.dart -Encoding UTF8
Se cada ponto tiver DateTime ou int (epoch), a animação respeita o tempo real (acelera/desacelera conforme o pace).

Se só tiver LatLng sem tempo, a animação fica em velocidade constante (menos fiel ao Strava) — aí avaliar se o parser GPX/FIT pode passar a incluir o timestamp.

Abordagem técnica (mobile):

LatLngTween customizado (o Tween<LatLng> nativo não interpola; ~20 linhas de lerp manual) ou o pacote line_animator (pub.dev) — recebe lista de LatLng, calcula porcentagens de distância e retorna ponto interpolado + heading.

AnimationController + Tween para percorrer a polyline.

Controles: play/pause, velocidade (1×, 2×, 10×, 60×), barra de progresso.

Exibir tempo decorrido + distância percorrida no canto.

Onde: dentro do ActivityDetailPage, junto ao ActivityMap (modo track), como botão "▶ Reproduzir".

Abordagem técnica (web): mesma lógica, mas o flutter_map web usa outro renderer — validar que a animação funciona nos dois.

Etapa 2 (pós-release): splits por km com tempo parcial; se o FIT/GPX tiver laps, destacar cada volta com cor diferente na polyline.

SEÇÃO 9 — PEDIDO EXPLÍCITO DO USUÁRIO (histórico + S54)
S21–S53: acordos mantidos (código completo, handoff completo, aviso de limite, percentual, seguir recomendações).

S54 — o usuário reforçou os mesmos 5 pontos no início da sessão:

"sempre seguir suas recomendações" (mesmo que atualize só parte do código).

"sempre colocar o código completo".

"fazer o handoff completo e bem explicado para o próximo chat quando o limite estiver próximo de 70% a 80%".

"informar o percentual de quanto nosso projeto já está pronto, isso depois de fazermos o handoff no final do chat".

"gostaria que você avisasse se caso isso for ocorrer [o chat acabar no meio do código] — não estou falando apenas do limite do chat, mas sim o limite do site (IA)". O assistente respondeu com honestidade: o limite do site/IA não é mensurável pelo assistente. O que dá para fazer: entregar arquivo completo um por um, validar imediatamente, nunca deixar código pela metade entre duas mensagens, handoff enxuto e frequente. O resto está fora do alcance. O usuário aceitou a limitação.

S54 — decisão de fechamento: ao perceber que o contexto estava na faixa de 70–80% e que o replay animado era uma feature nova não trivial, o assistente propôs o handoff imediatamente, sem tentar "espremer" o replay. O usuário concordou.

S54 — pedido novo: replay animado do percurso (S54g) — mobile + web. Registrado no backlog.

Acordos novos da S54: S54a–S54g (ver Seção 0).

SEÇÃO 10 — PERCENTUAL DE PRONTIDÃO DO PROJETO (fim da Sessão 54)
Área	%	Observação
Backend	~95%	inalterado (180 testes, ruff; prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,5%	inalterado em relação à S53 (fix do mapa foi bug, não feature; Item 8 já estava pronto desde a S42 — a S54 só validou)
Bloqueadores não-código	~25%	inalterado (contas Google Play/Apple, keystore)
MVP consolidado	~92,5%	inalterado em relação à S53
Variação em relação à S53: 0% no consolidado. A S54 foi de validação e correção de bug (fix do mapa, confirmação do Item 8), não de feature nova. O replay animado (S54g) ainda não entrou no percentual — quando implementado, sobe o Mobile e o MVP.

Estimativa até "pronto para submeter":

Item 10 (keystore): ~0,5 sessão.

Item 13 (restante): ~0,1 sessão (junto com o Item 10).

Atribuição do OSM (S53d): ~0,1 sessão.

Total: ~1 sessão + 1 de review.

Replay animado (S54g): feature nova, ~1–2 sessões. Não é bloqueador do release — pode ser pós-release, se o usuário preferir.

SEÇÃO 11 — BACKLOG DA SESSÃO 55 (planejamento)
Base: repo em df2bc60. Working tree limpo. adb indisponível (instalação manual). APK debug no Redmi com fix do mapa + ícone + splash.

Ordem sugerida:

Verificar git status (S48e). Esperado: limpo.

Perguntar ao usuário: Item 10 (keystore) ou replay animado (S54g)?

Recomendação: Item 10 primeiro (é o bloqueador do release; o replay é feature nova e pode ser pós-release).

Se Item 10: seguir a Seção 8.3. Pedir ao usuário para decidir onde guardar o keystore e as senhas antes de gerar.

Se replay: pedir o activity_track.dart primeiro; confirmar se tem timestamp por ponto.

Não esquecer: reintroduzir a atribuição do OSM no mapa (S53d) antes do release.

SEÇÃO 12 — RESUMO EXECUTIVO PARA A S55
Primeiro: git status (S48e). Esperado: working tree limpo em df2bc60.

Perguntar ao usuário: começar o Item 10 (keystore) ou o replay animado (S54g)?

Se Item 10: seguir a Seção 8.3. Pedir ao usuário para decidir onde guardar o keystore e as senhas antes de gerar. Backup obrigatório após gerar.

Se replay: pedir o activity_track.dart primeiro; confirmar se tem timestamp por ponto. Seguir a Seção 8.3 (S54g).

Não esquecer: reintroduzir a atribuição do OSM no mapa (S53d) antes do release.

O que NÃO fazer:

Reconstruir arquivo a partir de Select-String (S47a).

Assumir AuthService.instance (S47b).

Rodar pytest sem container (S47c).

Traduzir catch silencioso/rollback/403 como erro (S48b).

Confiar no handoff sem git log/git status (S48e).

Usar ?key: value para valor opcional em map literal (S49b — é key: ?value).

Esquecer /register no redirect (S49c).

Usar Get-Content -Skip no PS 5.1 (S50a — usar | Select-Object -Skip).

Assumir que pull-to-refresh/spinner no upload precisam ser feitos (S50b/S50d — já existiam).

Esquecer de reverter o bloco temporário do api.dart (S52c).

Assumir que a faixa amarela/preta do mapa é bug (S52e — era vazamento do SimpleAttributionWidget, removido).

Usar attributionBuilder no TileLayer (S53d — não existe na versão atual do flutter_map).

Assumir que a faixa "DEBUG" é bug (S53e — é o banner padrão do build debug, some no release).

Esquecer de reintroduzir a atribuição do OSM antes do release (S53d).

Usar dart.exe com caminho completo (S54 — não existe; usar flutter.bat pub run ou dart.bat).

Tentar adb install/adb uninstall (S54e — driver ADB quebrado; instalação manual).

Assumir que HitTestBehavior.opaque resolve toque no mapa no mobile (S54a — precisa do IgnorePointer também).

Deixar o flutter_native_splash:create mexer no web sem reverter (S54d — reverter web/index.html e apagar web/splash/ se não quisermos splash web).

Regra de ouro: não tenho acesso ao disco. Pedir Get-Content inteiro. Nunca inventar caminho. Nunca reescrever arquivo não recebido.

