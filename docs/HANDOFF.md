HANDOFF — SESSÃO 55 (para a Sessão 56)
SEÇÃO 0 — LEIA PRIMEIRO (contexto operacional)
Regra de ouro (S21–S55, inalterada): Você não tem acesso ao disco do usuário. Toda informação chega por Get-Content -Encoding UTF8 ou saída de comando. Nunca inventar caminho. Nunca reescrever arquivo não recebido. Se precisar, pedir e esperar.

Regras críticas mantidas: código sempre completo (não diff parcial); handoff completo ao chegar em 70–80% do contexto; avisar sobre limite do chat e limite do site/IA (o segundo não é mensurável pelo assistente — declarar essa limitação); percentual de prontidão ao final; seguir as recomendações do assistente como plano padrão.

Adições S47–S54 (mantidas — consulte os handoffs anteriores para o texto integral): S47a–g (auth, pytest, Docker, ApiException, AuthService); S48a–e (leitura em partes, friendlyErrorMessage, verificar antes de assumir, error_message.dart); S49a–d (map literal, null-aware, redirect /register, POST /auth/register); S50a–e (Get-Content -Skip, spinner upload, ProfilePage, RefreshIndicator, empty states); S51a–f (401 global, onUnauthorized, AuthService, refreshListenable, discarded_futures); S52a–g (Onda B commitada, APK debug, bloco temporário, friendly timeout, mapa cosmético, barra de baixo não confirmada, cota do site); S53a–f (Onda B validada, Item 7 completo, fix FAB, fix mapa, faixa DEBUG não é bug, commit dee0281); S54a–g (bug toque mapa corrigido com IgnorePointer, Item 8 validado, BOM removido do AndroidManifest, splash web revertido, adb quebrado, commit df2bc60, replay animado no backlog).

Adições S55 (NOVAS — esta sessão)
S55a — Item 10 (Keystore + signingConfigs) CONCLUÍDO e VALIDADO. O keystore foi gerado em D:\Rumo\keys\rumo-release.jks, alias rumo, validade 10000 dias (até 2054). SHA256 do .jks = D09F59432A8E089A5E33D5F34B948D76A6E5CBBFF7E0BB22441ED44E747E99FB. O certificado tem SHA256 81:C8:DF:AB:99:31:83:2B:EF:14:69:08:C7:CC:BC:27:E6:13:0E:DE:EE:48:6E:AD:18:69:2B:94:75:07:C9:8D. O key.properties foi criado em mobile/android/key.properties (fora do git) com storeFile=../../keys/rumo-release.jks (dois níveis a partir de mobile/android/). O app/build.gradle.kts tem signingConfigs.release e signingConfig = signingConfigs.getByName("release"). O APK release foi gerado e instalado manualmente no Redmi; a faixa DEBUG sumiu. Item 10 fechado.

S55b — Backup do keystore VALIDADO. O .jks foi copiado para pendrive (E:\Rumo-Keystore-Backup.rar, com senha) e Google Drive (pasta privada). O hash do .rar no pendrive e no disco (D:\Rumo-Keystore-Backup.rar, baixado do Drive para teste) é idêntico: 0B6C5B2D3A25D8A126E7177233728E45F19E8F58527B36E1F12E669C85BB914B. O upload/download está íntegro. Pendente: teste de restauração (extrair o .jks do .rar, rodar keytool -list -v e confirmar o SHA256 81:C8:...).

S55c — Flutter atualizado para 3.50.1. O Flutter foi atualizado de 3.47.9 para 3.50.1 (Dart 3.14.0). O settings.gradle.kts foi ajustado para AGP 9.1.1, KGP 2.4.10, Gradle 9.3.1.

S55d — file_picker REMOVIDO TEMPORARIAMENTE (dívida técnica). O file_picker 13.4.1 (e seu android_file_picker 2.1.6/2.2.2) é incompatível com AGP 9 + Flutter 3.50.1 + android.builtInKotlin=false. O erro era Extension with name 'flutter' does not exist no build.gradle.kts do android_file_picker. A causa raiz é conhecida: o android_file_picker ainda usa a DSL legada do AGP e depende da migração do Flutter (issue flutter/flutter#180137). A solução paliativa foi remover o file_picker do pubspec.yaml e adaptar o upload_page.dart para mostrar "temporariamente indisponível". O upload de GPX/FIT fica desabilitado no release até o ecossistema migrar. Para reativar: restaurar file_picker: ^13.3.3 no pubspec.yaml e o import/_pickFile() original no upload_page.dart (o código original está no histórico do git, commit c0ce0dd ou anterior).

S55e — Bug do Flutter CLI com AGP 9 (não copia o APK). O flutter build apk --release gera o APK em mobile/android/app/build/outputs/apk/release/app-release.apk, mas não copia para mobile/build/app/outputs/flutter-apk/app-release.apk. A cópia foi feita manualmente. Workaround: copiar manualmente após o build, ou adicionar uma task de sync no app/build.gradle.kts (não implementado).

S55f — Commits da S55. 483e24c (assinatura release + file_picker removido + upload_page.dart adaptado + .gitignore com keys/) e 5867eb7 (handoff da S55). HEAD == origin/main == 5867eb7. Working tree limpo.

S55g — Replay animado (Flyby/Relive) registrado como PRÓXIMA PRIORIDADE. O usuário confirmou o pedido (S54g): quer a animação de replay do percurso no mobile e no web, mostrando o deslocamento ao longo do trajeto, com tempo/distância. O nome no Strava é Flyby (replay animado no mapa); no Relive é o vídeo 3D do percurso. A visão técnica está na Seção 8.3.

SEÇÃO 1 — TL;DR para quem chega agora
Estado do repo no fim da S55: HEAD == origin/main == 5867eb7. Working tree limpo. O APK release assinado foi gerado e validado no Redmi (faixa DEBUG sumiu). O file_picker está removido temporariamente (upload de GPX/FIT indisponível no release).

O que a S55 fez:

Gerou o keystore e o backup (pendrive + Drive), validou o hash do .rar.

Configurou o key.properties e o app/build.gradle.kts com signingConfigs.release.

Atualizou o Flutter para 3.50.1 e ajustou o Gradle/AGP.

Removeu o file_picker (incompatível com AGP 9) e adaptou o upload_page.dart.

Gerou o APK release assinado e validou no Redmi (faixa DEBUG sumiu). Item 10 fechado.

O que a S55 NÃO fez (fica para a S56):

Replay animado (Flyby/Relive) — prioridade 1 da S56 (pedido do usuário).

Atribuição do OSM no mapa (S53d) — antes do release.

Teste de restauração do .jks — pendente.

Review final do release.

Ação imediata da S56:

cd D:\Rumo; git status --short → esperado: limpo.

Perguntar ao usuário: começar o replay animado ou a atribuição do OSM? Recomendação: replay animado (é o pedido explícito do usuário e a feature mais visível).

Se replay: pedir mobile/lib/models/activity_track.dart para confirmar se cada ponto tem timestamp.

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

Git ao fim da S55:

text
5867eb7 (HEAD -> main, origin/main) feat(mobile): Item 10 — assinatura release com keystore real; file_picker removido temporariamente (Sessao 55)
483e24c feat(mobile): Item 10 — assinatura release com keystore real; file_picker removido temporariamente (Sessao 55)
c0ce0dd docs: handoff da Sessao 54 (...)
SEÇÃO 3 — O QUE FOI FEITO NA SESSÃO 55 (detalhado)
3.1 Keystore e backup (S55a, S55b)
Keystore gerado com keytool, backup no pendrive e Drive, hash do .rar validado. O key.properties foi criado com o caminho ../../keys/rumo-release.jks (dois níveis). O caminho ../../../ (três níveis) estava errado e foi corrigido.

3.2 Build release e bloqueio do file_picker (S55d)
O build falhou 12 vezes com erros variados (Extension flutter does not exist, generateLockfiles, AndroidComponentsExtension, Cannot add extension with name 'flutter'). A causa raiz foi confirmada: android_file_picker incompatível com AGP 9. A solução foi remover o file_picker.

3.3 APK release validado (S55a)
O APK foi gerado em android/app/build/outputs/apk/release/app-release.apk (~54 MB), copiado manualmente para build/app/outputs/flutter-apk/app-release.apk, instalado no Redmi. A faixa DEBUG sumiu. Item 10 fechado.

SEÇÃO 4 — CONTRATOS DO BACKEND (INALTERADOS)
Nenhuma mudança no backend desde S39. 180 testes passando. Contratos: POST /auth/register (público, 3/hour), PUT /users/me, ApiException.message, 401 sem revogação. Para o replay: confirmar se o ActivityTrack tem timestamp por ponto — se não tiver, avaliar se o parser GPX/FIT pode incluir.

SEÇÃO 5 — TESTE MANUAL — STATUS NA S55
#	Fluxo	Status
7.1–7.10	Item 7 completo (S53)	✅ Validado
—	Fix toque no mapa (S54a)	✅ Validado no Redmi
—	Item 8 (ícone + splash)	✅ Validado visualmente
—	Item 10 (build release assinado)	✅ Validado no Redmi (faixa DEBUG sumiu)
—	Upload de GPX/FIT	⚠️ Indisponível (file_picker removido)
—	Replay animado	❌ Não implementado (S56)
SEÇÃO 6 — COMMITS PENDENTES / ESTADO DO REPO
Estado esperado no início da S56:

powershell
cd D:\Rumo
git log --oneline -3
git status --short --untracked-files=all
Esperado: HEAD == origin/main == 5867eb7. Working tree limpo.

Commit deste handoff (quando colar em docs/HANDOFF.md):

powershell
cd D:\Rumo
git add docs/HANDOFF.md
git commit -m "docs: handoff da Sessao 55 (Item 10 fechado, file_picker removido, replay animado como proxima prioridade)"
git push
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
# APK gerado em: android\app\build\outputs\apk\release\app-release.apk
# Copiar manualmente para: build\app\outputs\flutter-apk\app-release.apk (bug do Flutter CLI com AGP 9)
Leitura de arquivos: <250 linhas: Get-Content <arquivo> -Encoding UTF8; 250–600: 2 partes (| Select-Object -First 250 e | Select-Object -Skip 250); 600+: 3 partes. NUNCA Get-Content arquivo -Skip N (S50a).

SEÇÃO 8 — DÍVIDAS TÉCNICAS E BACKLOG DETALHADO
8.1 Fechadas na S55
Item 10 (Keystore + signingConfigs + APK release validado). ✅

Backup do keystore (pendrive + Drive). ✅

file_picker removido temporariamente (dívida documentada). ✅

8.2 Abertas / pendentes (S56)
Prioridade 1 — Replay animado do percurso (Flyby/Relive). Mobile + web. Pedido explícito do usuário. Visão técnica na Seção 8.3.

Prioridade 2 — Atribuição do OSM no mapa (S53d). Antes do release. Usar RichAttributionWidget dentro do Stack ou Positioned — não attributionBuilder no TileLayer.

Prioridade 3 — Teste de restauração do .jks. Extrair do .rar, rodar keytool -list -v, confirmar SHA256 81:C8:....

Prioridade 4 — Reativar o file_picker quando o ecossistema Flutter/plugin migrar para AGP 9 (issue flutter/flutter#180137). Restaurar file_picker: ^13.3.3 no pubspec.yaml e o upload_page.dart original (commit c0ce0dd).

8.3 Replay animado do percurso (Flyby/Relive) — visão técnica
Objetivo: animação de replay do percurso (como Flyby do Strava / Relive), mostrando o deslocamento ao longo do trajeto, com tempo/distância. Vale para qualquer atividade de movimento.

Primeiro passo — confirmar o modelo:

powershell
Get-Content D:\Rumo\mobile\lib\models\activity_track.dart -Encoding UTF8
Se cada ponto tiver DateTime ou int (epoch), a animação respeita o tempo real (acelera/desacelera conforme o pace). Se só tiver LatLng sem tempo, a animação fica em velocidade constante (menos fiel). Nesse caso, avaliar se o parser GPX/FIT pode passar a incluir o timestamp.

Abordagem técnica (mobile):

Pacote recomendado: line_animator (pub.dev) — recebe lista de LatLng, calcula porcentagens de distância e retorna ponto interpolado + heading (ângulo) para orientar o marcador. É a solução mais direta para flutter_map.

Alternativa: flutter_map_animated_polyline (versão 0.0.2, antiga, 0 stars) ou implementação manual com LatLngTween customizado.

Controles: play/pause, velocidade (1×, 2×, 10×, 60×), barra de progresso.

Exibir: tempo decorrido + distância percorrida no canto.

Onde: dentro do ActivityDetailPage, junto ao ActivityMap (modo track), como botão "▶ Reproduzir".

Abordagem técnica (web): mesma lógica, mas validar que o flutter_map web renderiza a animação corretamente. O line_animator é puro Dart (sem código nativo), então deve funcionar no web.

Etapa 2 (pós-release): splits por km com tempo parcial; se o FIT/GPX tiver laps, destacar cada volta com cor diferente na polyline.

SEÇÃO 9 — PEDIDO EXPLÍCITO DO USUÁRIO (histórico + S55)
S21–S54: acordos mantidos. S54 — o usuário reforçou os 5 pontos; o assistente respondeu sobre o limite do site/IA. S54 — decisão de fechamento: handoff ao perceber 70–80% de contexto.

S55 — o usuário reforçou os 5 pontos no início da sessão. O assistente avisou sobre o limite do site/IA. O usuário aceitou.

S55 — decisão de fechamento: ao perceber que o contexto estava em ~90% e que o build release estava funcionando, o assistente propôs o handoff. O usuário concordou.

S55 — pedido novo (reforço do S54g): replay animado do percurso (Flyby/Relive) — mobile + web. Confirmado como prioridade 1 da S56.

SEÇÃO 10 — PERCENTUAL DE PRONTIDÃO DO PROJETO (fim da Sessão 55)
Área	%	Observação
Backend	~95%	inalterado (180 testes, ruff; prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,5%	Item 10 fechado — assinatura release validada no Redmi. O file_picker está temporariamente fora (upload de GPX/FIT indisponível), mas o resto do app está completo.
Bloqueadores não-código	~25%	inalterado (contas Google Play/Apple; keystore OK)
MVP consolidado	~95%	subiu de 90% para 95% — o bloqueador de código do release foi resolvido. Falta a atribuição do OSM (S53d) e o review final.
Estimativa até "pronto para submeter":

Atribuição do OSM (S53d): ~0,1 sessão.

Review final (build release + teste no Redmi): ~0,5 sessão.

Total: ~0,6 sessão.

Replay animado (S54g/S55g): feature nova, ~1–2 sessões. Não é bloqueador do release — pode ser pós-release, se o usuário preferir.

SEÇÃO 11 — BACKLOG DA SESSÃO 56 (planejamento)
Base: repo em 5867eb7. Working tree limpo. APK release assinado validado no Redmi. file_picker removido (upload indisponível).

Ordem sugerida:

Verificar git status (S48e). Esperado: limpo.

Perguntar ao usuário: replay animado ou atribuição do OSM? Recomendação: replay animado (pedido explícito do usuário).

Se replay: pedir activity_track.dart primeiro; confirmar se tem timestamp por ponto. Seguir a Seção 8.3.

Se OSM: seguir a S53d (RichAttributionWidget).

Não esquecer: teste de restauração do .jks; reativar o file_picker quando o ecossistema migrar.

SEÇÃO 12 — RESUMO EXECUTIVO PARA A S56
Primeiro: git status (S48e). Esperado: limpo em 5867eb7.

Segundo: perguntar ao usuário: replay animado ou OSM? Recomendação: replay animado.

Se replay: pedir activity_track.dart primeiro; confirmar se tem timestamp por ponto. Usar line_animator (pub.dev) para a animação no flutter_map. Seguir a Seção 8.3.

Se OSM: RichAttributionWidget no Stack do mapa.

Não esquecer: teste de restauração do .jks; reativar o file_picker quando o ecossistema migrar (issue flutter/flutter#180137).

O que NÃO fazer:

Reconstruir arquivo a partir de Select-String (S47a).

Assumir AuthService.instance (S47b).

Rodar pytest sem container (S47c).

Confiar no handoff sem git log/git status (S48e).

Usar Get-Content -Skip no PS 5.1 (S50a).

Usar attributionBuilder no TileLayer (S53d).

Assumir que a faixa "DEBUG" é bug (S53e — some no release).

Usar dart.exe com caminho completo (S54).

Tentar adb install/adb uninstall (S54e).

Assumir que HitTestBehavior.opaque resolve toque no mapa no mobile (S54a — precisa do IgnorePointer).

Deixar o flutter_native_splash:create mexer no web sem reverter (S54d).

S55 — novas lições:

Não tentar override de android_file_picker para versões que não existem.

Não misturar android.builtInKotlin=true com kotlin-android no app.

Não colocar o conteúdo do app/build.gradle.kts no build.gradle.kts raiz (ou vice-versa).

Não insistir no build quando o erro é sempre o mesmo (Extension flutter does not exist) — é incompatibilidade do plugin com AGP 9.

Não confiar no PR oficial do Flutter sem verificar a versão exata do AGP que ele validou.

Não assumir que o flutter upgrade resolve tudo.

O storeFile no key.properties é resolvido a partir do diretório do key.properties (mobile/android/), não do app/. Dois níveis (../../keys/) está correto.

O Flutter CLI 3.50.1 não copia o APK release para flutter-apk/ com AGP 9 (bug). Copiar manualmente.

Regra de ouro: não tenho acesso ao disco. Pedir Get-Content inteiro. Nunca inventar caminho. Nunca reescrever arquivo não recebido.