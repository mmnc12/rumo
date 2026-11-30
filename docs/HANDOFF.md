HANDOFF — SESSÃO 55 (para a Sessão 56)
SEÇÃO 0 — LEIA PRIMEIRO (contexto operacional)
Regra de ouro (S21–S55, inalterada): Você não tem acesso ao disco do usuário. Toda informação chega por Get-Content -Encoding UTF8 ou saída de comando. Nunca inventar caminho. Nunca reescrever arquivo não recebido. Se precisar, pedir e esperar.

Regras críticas mantidas: código sempre completo (não diff parcial); handoff completo ao chegar em 70–80% do contexto; avisar sobre limite do chat e limite do site/IA (o segundo não é mensurável pelo assistente — declarar essa limitação); percentual de prontidão ao final; seguir as recomendações do assistente como plano padrão.

Adições S47–S54 (mantidas — consulte os handoffs anteriores para o texto integral): S47a–g (auth, pytest, Docker, ApiException, AuthService); S48a–e (leitura em partes, friendlyErrorMessage, verificar antes de assumir, error_message.dart); S49a–d (map literal, null-aware, redirect /register, POST /auth/register); S50a–e (Get-Content -Skip, spinner upload, ProfilePage, RefreshIndicator, empty states); S51a–f (401 global, onUnauthorized, AuthService, refreshListenable, discarded_futures); S52a–g (Onda B commitada, APK debug, bloco temporário, friendly timeout, mapa cosmético, barra de baixo não confirmada, cota do site); S53a–f (Onda B validada, Item 7 completo, fix FAB, fix mapa, faixa DEBUG não é bug, commit dee0281); S54a–g (bug toque mapa corrigido com IgnorePointer, Item 8 validado, BOM removido do AndroidManifest, splash web revertido, adb quebrado, commit df2bc60, replay animado no backlog).

Adições S55 (NOVAS — esta sessão)
S55a — Item 10 (Keystore + signingConfigs) iniciado e quase completo. O keystore foi gerado com sucesso em D:\Rumo\keys\rumo-release.jks, alias rumo, validade 10000 dias, SHA256 do arquivo .jks = D09F59432A8E089A5E33D5F34B948D76A6E5CBBFF7E0BB22441ED44E747E99FB. O certificado tem SHA256 81:C8:DF:AB:99:31:83:2B:EF:14:69:08:C7:CC:BC:27:E6:13:0E:DE:EE:48:6E:AD:18:69:2B:94:75:07:C9:8D. O key.properties foi criado em mobile/android/key.properties com storePassword e keyPassword iguais (mesma senha), keyAlias=rumo, storeFile=../../keys/rumo-release.jks. Confirmado que o key.properties não aparece no git (.gitignore bloqueia **/android/key.properties). O build.gradle.kts do app foi configurado com signingConfigs.release e signingConfig = signingConfigs.getByName("release") no buildTypes.release.

S55b — Backup do keystore validado. O .jks foi copiado para pendrive (E:\Rumo-Keystore-Backup.rar) e para o Google Drive (pasta privada). O .rar tem senha (diferente da senha do keystore). O hash do .rar no pendrive e no disco local (D:\Rumo-Keystore-Backup.rar, baixado do Drive para teste) é idêntico: 0B6C5B2D3A25D8A126E7177233728E45F19E8F58527B36E1F12E669C85BB914B. O upload e o download estão íntegros. Pendente: o teste de restauração do .jks extraído do .rar (rodar keytool -list -v no .jks extraído e confirmar o mesmo SHA256 81:C8:...). O usuário foi orientado a fazer isso.

S55c — Atualização do Flutter para 3.50.1. O Flutter foi atualizado de 3.47.9 para 3.50.1 (Dart 3.14.0). O pub get atualizou 13 dependências. O settings.gradle.kts foi ajustado para AGP 9.1.1 e KGP 2.4.10. O gradle-wrapper.properties está com Gradle 9.3.1.

S55d — Bloqueio no build release: incompatibilidade android_file_picker × AGP 9. O build flutter build apk --release falha com:

text
Build file 'C:\Users\nasci\AppData\Local\Pub\Cache\hosted\pub.dev\android_file_picker-2.2.2\android\build.gradle.kts' line: 59
Extension with name 'flutter' does not exist.
Currently registered extension names: [ext, versionCatalogs, base, sourceSets, reporting, javaToolchains, java, android, androidComponents, lintLifecycle, buildOutputs, kotlin, kotlinTestRegistry]
O erro acontece no plugin android_file_picker (dependência transitiva do file_picker 13.4.1). O plugin tenta acessar a extensão flutter no Gradle, mas ela não é registrada no escopo dele. Todas as tentativas de resolver falharam (ver Seção 3).

S55e — Tentativas de resolução do bloqueio (todas falharam). Ver Seção 3 para o detalhamento. Resumo:

Override android_file_picker: 2.1.5 → mesmo erro.

Override android_file_picker: 2.1.1 → erro mudou para generateLockfiles (Flutter 3.47.9 antigo).

Atualização do Flutter 3.47.9 → 3.50.1 → erro mudou para exigência de AGP 9.1.1 mínimo.

AGP 9.1.0 → 9.1.1 → erro generateLockfiles voltou.

Gradle 9.3.1 → 9.5.0 + AGP 9.3.1 + KGP 2.4.20 → erro generateLockfiles persistiu.

Remoção do dependency_overrides → erro voltou para Extension flutter does not exist (no android_file_picker 2.2.2).

subprojects { afterEvaluate { ... } } no build.gradle.kts raiz → erro mudou para AndroidComponentsExtension does not exist (ordem errada).

android.builtInKotlin=true + remoção do kotlin-android do app → erro compilerOptions no arquivo raiz (conteúdo trocado entre os dois build.gradle.kts).

Correção da troca de conteúdo entre os dois build.gradle.kts → erro voltou para Extension flutter does not exist (no android_file_picker 2.2.2).

builtInKotlin=false + kotlin-android de volta no app + subprojects na raiz → mesmo erro.

Override android_file_picker: 2.2.3 (não existe) → pub get falhou.

Override android_file_picker: 2.1.6 (que tem o fix do AGP 9 new DSL) → mesmo erro no android_file_picker-2.1.6.

S55f — Diagnóstico final (baseado em documentação oficial e issues). O android_file_picker (versões 2.1.6 e 2.2.2) ainda configura a LibraryExtension legada do AGP, que o novo DSL não registra, e por isso mantém android.newDsl=false obrigatoriamente (ver issue flutter/flutter#180137 e o projeto flclash). O PR oficial do Flutter que subiu o mínimo para AGP 9.1.1 afirma que file_picker 13 builds fine com android.builtInKotlin=false, mas isso foi validado com AGP 9.3.1 (ou superior), não com o AGP 9.1.1. A combinação exata do ambiente do usuário (Flutter 3.50.1 + AGP 9.1.1 + builtInKotlin=false + file_picker 13.4.1) não está coberta pelo que o PR validou. O plugin depende de uma migração do próprio Flutter para funcionar com o novo DSL.

S55g — Estado dos arquivos ao fim da S55 (importante para a S56).

mobile/android/settings.gradle.kts: AGP 9.1.1, KGP 2.4.10, dev.flutter.flutter-gradle-plugin com apply false (foi adicionado, mas pode não ser necessário).

mobile/android/build.gradle.kts (raiz): atualmente vazio (só comentários) ou com subprojects { afterEvaluate { ... } } (depende da última tentativa — verificar antes de mexer).

mobile/android/app/build.gradle.kts (app): contém plugins { id("com.android.application"); id("kotlin-android"); id("dev.flutter.flutter-gradle-plugin") }, signingConfigs.release, buildTypes.release com signingConfig = signingConfigs.getByName("release"), e o bloco kotlin { compilerOptions { ... } } no final.

mobile/android/gradle.properties: android.builtInKotlin=false, android.newDsl=false.

mobile/android/gradle/wrapper/gradle-wrapper.properties: Gradle 9.3.1 (foi tentado 9.5.0, mas o estado atual é 9.3.1 — verificar).

mobile/pubspec.yaml: tem dependency_overrides: android_file_picker: 2.1.6 (foi a última tentativa; remover antes de qualquer nova tentativa).

mobile/android/key.properties: preenchido, fora do git. Não mexer.

D:\Rumo\keys\rumo-release.jks: keystore válido. Não mexer.

S55h — Commit de fechamento da S55. Nenhum commit foi feito nesta sessão (o build não passou, então não há código novo para commitar). O .gitignore está modificado (adição de keys/) — isso pode ser commitado na S56, junto com o fechamento do Item 10. O key.properties não vai para o git. O pubspec.yaml com o dependency_overrides também não deve ser commitado com o override — remover o override antes de commitar.

SEÇÃO 1 — TL;DR para quem chega agora
Estado do repo no fim da S55: HEAD == origin/main == c0ce0dd (handoff da S54). Working tree tem modificações não commitadas: .gitignore (adição de keys/), pubspec.yaml (com dependency_overrides: android_file_picker: 2.1.6 — remover antes de commitar), pubspec.lock, settings.gradle.kts, app/build.gradle.kts, gradle.properties, gradle-wrapper.properties, build.gradle.kts (raiz). O key.properties não aparece no git. O D:\Rumo\keys\rumo-release.jks existe e está no backup.

O que a S55 fez:

Gerou o keystore e o backup (pendrive + Drive), validou o hash do .rar.

Configurou o key.properties e o app/build.gradle.kts com signingConfigs.release.

Atualizou o Flutter de 3.47.9 para 3.50.1.

Tentou 12 abordagens diferentes para resolver o bloqueio do android_file_picker no build release — todas falharam.

Diagnosticou a causa raiz: incompatibilidade do android_file_picker (2.1.6 e 2.2.2) com AGP 9.1.1 + Flutter 3.50.1 + builtInKotlin=false. O plugin ainda usa a DSL legada do AGP e depende de uma migração do Flutter (issue flutter/flutter#180137).

O que a S55 NÃO fez (fica para a S56):

Build release não passou. O APK release não foi gerado. O Item 10 não está fechado.

Teste de restauração do .jks (extrair do .rar e rodar keytool -list -v) — pendente.

Commit de fechamento — pendente.

Atribuição do OSM (S53d) — pendente, antes do release.

Replay animado (S54g) — pendente, backlog.

Ação imediata da S56:

cd D:\Rumo; git status --short --untracked-files=all → ver o que está modificado.

Remover o dependency_overrides do pubspec.yaml (o android_file_picker: 2.1.6 não resolveu; deixar o file_picker 13.4.1 resolver sozinho).

Decidir com o usuário: Opção A (tentar AGP 9.3.1 + Gradle 9.5.0 com os arquivos corretos) ou Opção B (remover o file_picker do release e fechar o Item 10). Recomendação: Opção B (ver Seção 8.3).

Se Opção B: remover file_picker do pubspec.yaml, flutter pub get, flutter build apk --release, validar no Redmi (faixa DEBUG sumir), commit de fechamento.

SEÇÃO 2 — PRODUÇÃO E AMBIENTE
Backend: https://rumo-api-5s0b.onrender.com

Frontend Web: https://rumo-wheat.vercel.app

Repo local: D:\Rumo

Flutter: 3.50.1 / Dart 3.14.0 (C:\Users\nasci\flutter). Atenção: dart.exe não existe em C:\Users\nasci\flutter\bin — só dart (sem extensão) e dart.bat. Usar & "C:\Users\nasci\flutter\bin\flutter.bat" pub run <pacote> (funciona, com aviso de deprecated) ou dart.bat — nunca dart.exe com caminho completo (S54).

SO: Windows 11 (26H2), PowerShell 5.1

Python: 3.13.7 (venv em D:\Rumo\backend\venv)

Android SDK: C:\Users\nasci\AppData\Local\Android\Sdk (SDK 36.0.0, NDK 27.0)

Android Studio: C:\Program Files\Android\Android Studio\bin\studio64.exe

Java: 17.0.5 LTS (HotSpot, 64-bit) — atenção: AGP 9 exige JDK 17+, e o seu é 17.0.5. Funciona, mas versões mais novas (17.0.x mais recente ou 21) são recomendadas.

Celular de teste: Redmi Note 8 (Android 10, API 29, arm64). adb NÃO funciona (driver Status: Unknown — S54e). Instalação manual do APK (gerar, copiar para o celular, instalar). Validação visual pelo usuário.

Emulador: emulador1 — NÃO usar (S45g).

Docker Desktop: instalado e rodando. rumo-postgres (postgis/postgis:16-3.4, 5432), rumo-redis (redis:7-alpine, 6379), rumo_postgres_test (postgis/postgis:16-3.4, 5433 — sob demanda).

Git ao fim da S55:

text
c0ce0dd  (HEAD -> main, origin/main) docs: handoff da Sessao 54 (...)
df2bc60  chore(mobile): remove BOM do AndroidManifest (Item 13) + splash/icone validados (Item 8) (Sessao 54)
1fa7301  fix(mobile): toque no mapa do card abre o detalhe (IgnorePointer no FlutterMap) (Sessao 54)
SEÇÃO 3 — O QUE FOI FEITO NA SESSÃO 55 (detalhado)
3.1 Verificação inicial (S48e)
git status limpo, HEAD em c0ce0dd (handoff da S54). O .gitignore foi modificado para adicionar keys/ (necessário para o keystore).

3.2 Geração do keystore (S55a)
Comando:

powershell
keytool -genkey -v -keystore keys\rumo-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias rumo
Resultado: keystore criado, alias rumo, validade até 2054. SHA256 do .jks = D09F5943....

3.3 Backup do keystore (S55b)
.jks copiado para pendrive (E:\Rumo-Keystore-Backup.rar, com senha) e Google Drive (pasta privada). Hash do .rar validado nos dois locais: 0B6C5B2D....

3.4 Configuração do key.properties (S55a)
Criado em mobile/android/key.properties com as 4 chaves. Confirmado que não aparece no git.

3.5 Configuração do app/build.gradle.kts (S55a)
Adicionado signingConfigs.release, buildTypes.release com signingConfig = release, e o GradleException se o key.properties não existir.

3.6 Atualização do Flutter (S55c)
flutter upgrade de 3.47.9 para 3.50.1. 13 dependências atualizadas.

3.7 Tentativas de resolver o bloqueio do android_file_picker (S55e)
Todas falharam. A sequência completa está na Seção 0 (S55e). O erro final é sempre Extension with name 'flutter' does not exist no android_file_picker (2.1.6 ou 2.2.2).

3.8 Diagnóstico final (S55f)
O android_file_picker ainda usa a DSL legada do AGP e depende de uma migração do Flutter (issue flutter/flutter#180137). A combinação Flutter 3.50.1 + AGP 9.1.1 + builtInKotlin=false não está coberta pelo PR oficial que validou o file_picker 13 com AGP 9.3.1.

SEÇÃO 4 — CONTRATOS DO BACKEND (INALTERADOS)
Nenhuma mudança de código no backend desde S39. 180 testes passando. Contratos relevantes (inalterados desde S49): POST /auth/register (público, 3/hour, 201/409/422/429), PUT /users/me (weight_kg?, height_cm?, full_name?), ApiException.message com detail do FastAPI, 401 sem revogação. Para o replay animado (S54g), confirmar se o ActivityTrack tem timestamp por ponto — se não tiver, avaliar se o parser GPX/FIT pode incluir.

SEÇÃO 5 — TESTE MANUAL — STATUS NA S55
#	Fluxo	Status
7.1–7.10	Item 7 completo (S53)	✅ Validado
—	Fix toque no mapa (S54a)	✅ Validado no Redmi
—	Item 8 (ícone + splash)	✅ Validado visualmente
—	Item 10 (build release assinado)	❌ Bloqueado pelo android_file_picker
—	Faixa "DEBUG"	⏳ Some no release (Item 10) — não validado (build não passou)
SEÇÃO 6 — COMMITS PENDENTES / ESTADO DO REPO
Estado esperado no início da S56:

powershell
cd D:\Rumo
git log --oneline -3
git status --short --untracked-files=all
Esperado: HEAD == origin/main == c0ce0dd. Working tree com modificações: .gitignore, pubspec.yaml (com dependency_overrides — remover), pubspec.lock, settings.gradle.kts, app/build.gradle.kts, gradle.properties, gradle-wrapper.properties, build.gradle.kts (raiz). O key.properties não aparece.

Commit deste handoff (quando colar em docs/HANDOFF.md):

powershell
cd D:\Rumo
git add docs/HANDOFF.md
git commit -m "docs: handoff da Sessao 55 (keystore+backup validados, Item 10 bloqueado por android_file_picker x AGP 9, 12 tentativas, diagnostico final)"
git push
Antes de commitar o handoff, remover o dependency_overrides do pubspec.yaml e rodar flutter pub get (para o lock voltar ao normal). O commit do handoff pode incluir o .gitignore (adição de keys/), que é seguro.

SEÇÃO 7 — SCRIPTS ÚTEIS (inalterados, com ajuste S55)
Backend (igual):

powershell
cd D:\Rumo\backend
docker compose -f docker-compose.test.yml up -d
.\venv\Scripts\Activate.ps1
python -m pytest -q          # Esperado: 180 passed
ruff check .                 # Esperado: All checks passed!
Flutter analyze:

powershell
cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" analyze
Build APK release:

powershell
cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" clean
& "C:\Users\nasci\flutter\bin\flutter.bat" pub get
& "C:\Users\nasci\flutter\bin\flutter.bat" build apk --release
# Saída: D:\Rumo\mobile\build\app\outputs\flutter-apk\app-release.apk
Instalar no Redmi: NÃO usar adb (S54e). Copiar o APK para o celular (cabo/MTP, Google Drive, etc.) e instalar manualmente. Validar visualmente.

Rodar pacotes Dart (S54): dart.exe não existe. Usar:

powershell
& "C:\Users\nasci\flutter\bin\flutter.bat" pub run <pacote>
Leitura de arquivos (S48a + S50a): <250 linhas: Get-Content <arquivo> -Encoding UTF8; 250–600: 2 partes (| Select-Object -First 250 e | Select-Object -Skip 250); 600+: 3 partes (First 400 / Skip 400 First 400 / Skip 800). NUNCA Get-Content arquivo -Skip N (não existe no PS 5.1 — S50a).

Descobrir onde está algo:

powershell
cd D:\Rumo\mobile\lib
Get-ChildItem -Recurse -Filter *.dart | Select-String -Pattern "termo" -CaseSensitive:$false | Select-Object Path, LineNumber, Line | Format-Table -AutoSize -Wrap
Contar linhas:

powershell
(Get-Content D:\Rumo\mobile\lib\caminho\arquivo.dart -Encoding UTF8).Count
SEÇÃO 8 — DÍVIDAS TÉCNICAS E BACKLOG DETALHADO
8.1 Fechadas na S55
Keystore gerado + backup validado (pendrive + Drive). ✅

key.properties configurado, fora do git. ✅

app/build.gradle.kts com signingConfigs.release. ✅

Flutter atualizado para 3.50.1. ✅

8.2 Abertas / pendentes (S56)
Prioridade 1 — Fechar o Item 10 (build release assinado). O build está bloqueado pelo android_file_picker. Há duas opções (ver Seção 8.3):

Opção A: tentar AGP 9.3.1 + Gradle 9.5.0 com os arquivos corretos (uma última tentativa).

Opção B (recomendada): remover o file_picker do release temporariamente, gerar o APK release, validar a faixa DEBUG sumindo, fechar o Item 10.

Prioridade 2 — Teste de restauração do .jks (S55b). Extrair o .jks do .rar (com a senha do .rar), rodar keytool -list -v e confirmar o SHA256 81:C8:.... Isso prova que o backup restaura.

Prioridade 3 — Atribuição do OSM no mapa (S53d). Antes do release. Usar RichAttributionWidget dentro do Stack ou Positioned — não attributionBuilder no TileLayer (não existe na versão atual do flutter_map).

Prioridade 4 — Replay animado do percurso (S54g). Mobile + web. Feature nova, ~1–2 sessões. Primeiro passo: confirmar se o ActivityTrack tem timestamp por ponto (pedir mobile/lib/models/activity_track.dart).

Prioridade 5 — Item 13 (restante). Verificar BOM do build.gradle.kts (pode ter sido resolvido com as edições da S55); corrigir encoding dos comentários com ? em outros arquivos, se houver.

8.3 Backlog para S56+ (passo a passo)
Opção A — Tentar AGP 9.3.1 + Gradle 9.5.0 (última tentativa)
Pré-requisito: remover o dependency_overrides do pubspec.yaml (o android_file_picker: 2.1.6 não resolveu). Deixar o file_picker 13.4.1 resolver sozinho (vai puxar android_file_picker 2.2.2).

Passo 1 — Editar settings.gradle.kts:

kotlin
plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "9.3.1" apply false
    id("org.jetbrains.kotlin.android") version "2.4.20" apply false
}
Passo 2 — Editar gradle-wrapper.properties:

properties
distributionUrl=https\://services.gradle.org/distributions/gradle-9.5.0-all.zip
Passo 3 — Garantir que o app/build.gradle.kts está com a configuração correta (o conteúdo completo está na Seção 3.5 — signingConfigs.release, kotlin-android, kotlin { compilerOptions { ... } }).

Passo 4 — Garantir que o android/build.gradle.kts (raiz) está vazio (só comentários). Sem subprojects.

Passo 5 — gradle.properties com builtInKotlin=false, newDsl=false.

Passo 6 — Build:

powershell
cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" clean
& "C:\Users\nasci\flutter\bin\flutter.bat" pub get
& "C:\Users\nasci\flutter\bin\flutter.bat" build apk --release
Se o erro generateLockfiles voltar: a Opção A falhou definitivamente. Ir para a Opção B.

Opção B — Remover o file_picker do release (recomendada)
Justificativa: o file_picker é usado para upload de GPX/FIT. Se não for essencial para o MVP (ou se puder ser desabilitado temporariamente no release), remover a dependência permite gerar o APK release, validar a assinatura e fechar o Item 10. O file_picker volta quando o Flutter/plugin migrarem para AGP 9 com builtInKotlin=false.

Passo 1 — Remover a linha do file_picker do pubspec.yaml:

yaml
# file_picker: ^13.3.3   <-- remover esta linha
Passo 2 — Remover o dependency_overrides (se ainda estiver lá).

Passo 3 — pub get:

powershell
cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" pub get
Passo 4 — Verificar se o código Dart compila sem o file_picker. Pode haver erros de importação em lib/ se o file_picker for usado diretamente. Se houver, é preciso comentar/remover temporariamente os trechos que usam FilePicker (provavelmente no upload de GPX/FIT). Pedir ao usuário para rodar flutter analyze e colar os erros.

Passo 5 — Build:

powershell
& "C:\Users\nasci\flutter\bin\flutter.bat" build apk --release
Passo 6 — Validar no Redmi: instalar manualmente, confirmar que a faixa DEBUG sumiu. Se sumiu, Item 10 fechado.

Passo 7 — Commit de fechamento:

powershell
cd D:\Rumo
git add .gitignore mobile/android/app/build.gradle.kts mobile/android/settings.gradle.kts mobile/android/gradle.properties mobile/android/gradle/wrapper/gradle-wrapper.properties mobile/pubspec.yaml mobile/pubspec.lock
git commit -m "chore(mobile): Item 10 — assinatura release com keystore real (Sessao 55)"
git push
(O key.properties não entra. O file_picker removido temporariamente — registrar no commit que volta depois.)

Teste de restauração do .jks (Prioridade 2)
Extrair o .jks do .rar (com a senha do .rar) para C:\Temp\.

Get-FileHash "C:\Temp\rumo-release.jks" -Algorithm SHA256 → deve ser D09F5943....

keytool -list -v -keystore "C:\Temp\rumo-release.jks" -alias rumo → deve mostrar SHA256 81:C8:....

Apagar C:\Temp\rumo-release.jks.

Replay animado (S54g) — visão técnica mantida
Objetivo: animação de replay do percurso (como Flyby do Strava / Relive), mobile + web, com tempo por trecho/volta.

Primeiro passo: Get-Content mobile/lib/models/activity_track.dart -Encoding UTF8 para confirmar se cada ponto tem DateTime/int (epoch). Se tiver, a animação respeita o tempo real; se não, anima em velocidade constante (avaliar incluir timestamp no parser GPX/FIT).

Abordagem mobile: LatLngTween customizado (o Tween<LatLng> nativo não interpola) ou pacote line_animator; AnimationController + Tween; controles play/pause/velocidade (1×, 2×, 10×, 60×); barra de progresso; exibir tempo decorrido + distância. Onde: ActivityDetailPage, junto ao ActivityMap (modo track), como botão "▶ Reproduzir".

SEÇÃO 9 — PEDIDO EXPLÍCITO DO USUÁRIO (histórico + S55)
S21–S54: acordos mantidos (código completo, handoff completo, aviso de limite, percentual, seguir recomendações). S54 — o usuário reforçou os 5 pontos; o assistente respondeu com honestidade sobre o limite do site/IA (não mensurável). S54 — decisão de fechamento: handoff ao perceber 70–80% de contexto.

S55 — o usuário reforçou os 5 pontos no início da sessão (seguir recomendações, código completo, handoff completo, percentual, aviso de limite). O assistente avisou sobre o limite do site/IA (não mensurável) e o usuário aceitou.

S55 — decisão de fechamento: ao perceber que o contexto estava em ~90% e que o bloqueio do android_file_picker não tinha solução limpa no projeto, o assistente propôs o handoff. O usuário concordou.

S55 — pedido novo: nenhum. O backlog do replay animado (S54g) segue.

SEÇÃO 10 — PERCENTUAL DE PRONTIDÃO DO PROJETO (fim da Sessão 55)
Área	%	Observação
Backend	~95%	inalterado (180 testes, ruff; prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~98%	assinatura pronta (keystore + key.properties + signingConfigs), mas build release bloqueado pelo android_file_picker × AGP 9
Bloqueadores não-código	~25%	inalterado (contas Google Play/Apple, keystore — keystore agora OK)
MVP consolidado	~90%	queda de 92,5% (S54) para 90% — o Item 10, que era o último grande bloqueador de código, encontrou um bloqueio técnico inesperado (android_file_picker × AGP 9). A solução (Opção B) é rápida, mas o percentual reflete que o release ainda não foi gerado.
Variação em relação à S54: −2,5% no consolidado. Não é regressão de funcionalidade; é o reflexo de que o Item 10, que estava "a 0,5 sessão de fechar", revelou um bloqueio de ecossistema (Flutter × plugin × AGP) que exige uma decisão (Opção A ou B) na S56.

Estimativa até "pronto para submeter" (com a Opção B):

Fechar o Item 10 (remover file_picker, build, validar DEBUG): ~0,3 sessão.

Atribuição do OSM (S53d): ~0,1 sessão.

Item 13 restante: ~0,1 sessão (junto).

Total: ~0,5 sessão + 1 de review.

Replay animado (S54g): feature nova, ~1–2 sessões. Não é bloqueador do release — pode ser pós-release.

SEÇÃO 11 — BACKLOG DA SESSÃO 56 (planejamento)
Base: repo em c0ce0dd (HEAD), working tree com modificações da S55 (ver Seção 6). file_picker com override 2.1.6 no pubspec.yaml — remover. Keystore e key.properties prontos.

Ordem sugerida:

Verificar git status (S48e). Ver o que está modificado.

Remover o dependency_overrides do pubspec.yaml e rodar flutter pub get. O lock volta para android_file_picker 2.2.2.

Perguntar ao usuário: Opção A (AGP 9.3.1 + Gradle 9.5.0, última tentativa) ou Opção B (remover file_picker, fechar Item 10)? Recomendação: Opção B.

Se Opção B: seguir a Seção 8.3 (Opção B). Remover file_picker do pubspec.yaml, flutter pub get, verificar flutter analyze (pode haver erros de importação), build release, validar no Redmi (DEBUG sumir), commit de fechamento.

Teste de restauração do .jks (Seção 8.3, Prioridade 2) — fazer em paralelo ou depois.

Atribuição do OSM (S53d) antes do release.

Replay animado (S54g) — se sobrar contexto.

Não esquecer:

O key.properties não vai para o git.

O pubspec.yaml não deve ser commitado com o dependency_overrides.

O .gitignore (adição de keys/) pode ser commitado.

O file_picker removido na Opção B deve ser registrado no commit como "temporariamente removido, volta quando o ecossistema migrar".

SEÇÃO 12 — RESUMO EXECUTIVO PARA A S56
Primeiro: git status (S48e). Ver o que está modificado.

Segundo: remover o dependency_overrides do pubspec.yaml (o android_file_picker: 2.1.6 não resolveu) e rodar flutter pub get.

Terceiro: perguntar ao usuário: Opção A (AGP 9.3.1 + Gradle 9.5.0, última tentativa) ou Opção B (remover file_picker, fechar Item 10)? Recomendação: Opção B.

Se Opção B: seguir a Seção 8.3 (Opção B). Remover file_picker, pub get, verificar flutter analyze, build release, validar no Redmi (DEBUG sumir), commit de fechamento. O Item 10 fecha. O file_picker volta quando o Flutter/plugin migrarem para AGP 9 com builtInKotlin=false (issue flutter/flutter#180137).

Não esquecer: teste de restauração do .jks (Seção 8.3, Prioridade 2); atribuição do OSM (S53d) antes do release; replay animado (S54g) no backlog.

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

S55 — novas lições:

Não tentar override de android_file_picker para versões que não existem (2.2.3 não existe).

Não misturar android.builtInKotlin=true com kotlin-android no app — é inconsistente.

Não colocar o conteúdo do app/build.gradle.kts no build.gradle.kts raiz (ou vice-versa) — são arquivos diferentes.

Não insistir no build quando o erro é sempre o mesmo (Extension flutter does not exist no android_file_picker) — é incompatibilidade do plugin com AGP 9, não do projeto.

Não confiar no PR oficial do Flutter sem verificar a versão exata do AGP que ele validou (o PR validou com AGP 9.3.1, não 9.1.1).

Não assumir que o flutter upgrade resolve tudo — ele pode introduzir novos requisitos (AGP 9.1.1 mínimo, Gradle 9.5.0 recomendado).

Regra de ouro: não tenho acesso ao disco. Pedir Get-Content inteiro. Nunca inventar caminho. Nunca reescrever arquivo não recebido.