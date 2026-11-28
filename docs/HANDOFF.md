HANDOFF — SESSÃO 53 (para a Sessão 54)
SEÇÃO 0 — LEIA PRIMEIRO (contexto operacional)

Regra de ouro (S21–S53, inalterada): Você não tem acesso ao disco do usuário. Toda informação chega por Get-Content -Encoding UTF8 ou saída de comando. Nunca inventar caminho. Nunca reescrever arquivo não recebido. Se precisar, pedir e esperar.

Regras críticas mantidas: código sempre completo (não diff parcial); handoff completo ao chegar em 70–80% do contexto; avisar sobre limite do chat e limite do site/IA (o segundo não é mensurável pelo assistente — declarar essa limitação); percentual de prontidão ao final; seguir as recomendações do assistente como plano padrão.

Adições S47–S52 (mantidas — consulte os handoffs anteriores para o texto integral):

S47a–S47g (auth, pytest, Docker, ApiException, AuthService).

S48a–S48e (leitura em partes, friendlyErrorMessage, verificar antes de assumir, error_message.dart).

S49a–S49d (map literal, null-aware, redirect /register, POST /auth/register).

S50a–S50e (Get-Content -Skip, spinner upload, ProfilePage, RefreshIndicator, empty states).

S51a–S51f (401 global, onUnauthorized, AuthService, refreshListenable, discarded_futures).

S52a–S52g (Onda B commitada, APK debug, bloco temporário, friendly timeout, mapa cosmético, barra de baixo não confirmada, cota do site).

Adições S53 (NOVAS — esta sessão):

S53a — Onda B VALIDADA comportamentalmente. O teste 7.10 foi executado com o bloco temporário no api.dart (simulando 401 no /feed) e o app deslogou sozinho, caiu no /login, sem travar, sem loop, sem tela cinza. O refreshListenable + onUnauthorized + AuthService.logout() funcionam de ponta a ponta. O bloco temporário já foi revertido e o APK limpo reinstalado.

S53b — Item 7 COMPLETO. Todos os fluxos (7.1 Cadastro, 7.2 Login, 7.3 Feed, 7.4 Perfil, 7.5 Upload, 7.6 Comentários, 7.7 Export, 7.8 Busca, 7.9 Follow, 7.10 401 global) foram validados no Redmi Note 8. O usuário confirmou: "tudo funcionando como esperado".

S53c — Bug do FAB corrigido. O FAB (botão laranja de upload) estava cobrindo o último card do feed. Correção: padding: const EdgeInsets.only(top: 12, left: 12, right: 12, bottom: 80) no ListView.separated do feed_page.dart. Isso cria espaço extra para o FAB não sobrepor o conteúdo.

S53d — Bug do mapa corrigido. O SimpleAttributionWidget estava vazando texto ("flutter_map | © OpenStreetMap...") e a faixa amarela/preta ("POWERED BY 69 PIXELS") para fora do card. Correção: removido o SimpleAttributionWidget dos children do FlutterMap nos dois modos (bbox e track) do activity_map.dart. Nota: a tentativa de usar attributionBuilder no TileLayer falhou porque esse parâmetro não existe na versão atual do flutter_map (foi removido em versões antigas). A remoção do widget resolve o vazamento. Pendência para o Item 10 (release): o OSM exige atribuição em produção; antes de publicar, reintroduzir a atribuição de forma correta (ex.: RichAttributionWidget posicionado dentro do mapa ou texto manual dentro do Stack).

S53e — Faixa "DEBUG" no canto superior direito. NÃO é bug. É o banner padrão do Flutter em builds --debug. Some sozinho no build --release (Item 10/keystore). Não mexer.

S53f — Commit de fechamento. dee0281 (HEAD -> main, origin/main) — fix(mobile): corrige FAB sobrepondo cards e remove atribuicao vazada do mapa (Sessao 53). Working tree limpo.

SEÇÃO 1 — TL;DR para quem chega agora

Estado do repo no fim da S53: HEAD == origin/main == dee0281 (fix FAB + mapa). Working tree limpo. O api.dart está limpo (bloco temporário do 401 revertido — S53a). O APK debug instalado no Redmi está na versão limpa (sem o bloco).

O que a S53 fez:

Validou a Onda B (401 global) — teste 7.10 passou (S53a).

Completou o Item 7 inteiro — 7.1 a 7.10 validados no Redmi (S53b).

Corrigiu o FAB cobrindo cards no feed (S53c).

Corrigiu o mapa vazando atribuição/faixa amarela (S53d).

Esclareceu que a faixa "DEBUG" é normal e some no release (S53e).

Commitou as correções (dee0281).

O que a S53 NÃO fez (fica para a S54):

Item 8 (Splash + ícone) — precisa de PNG 1024x1024.

Item 10 (Keystore + signingConfigs) — depende do Item 8.

Item 13 (BOM em build.gradle.kts / AndroidManifest.xml) — fazer junto com o Item 10.

Reintroduzir atribuição do OSM no mapa antes do release (S53d, nota).

Ação imediata da S54:

cd D:\Rumo; git status --short --untracked-files=all → esperado: working tree limpo (ou só o handoff S53 se ainda não commitado).

Perguntar ao usuário: quer começar o Item 8 (Splash + Ícone) agora? Se sim, precisa de um PNG 1024x1024. Perguntar se ele tem um logo/ideia ou se quer ajuda para definir um conceito.

Se sim, seguir a Seção 8.3 do handoff S51 (usar flutter_launcher_icons e flutter_native_splash como dev dependencies).

Depois: Item 10 (keystore) + Item 13 (BOM) juntos (mesmo arquivo build.gradle.kts).

SEÇÃO 2 — PRODUÇÃO E AMBIENTE

Backend: https://rumo-api-5s0b.onrender.com

Frontend Web: https://rumo-wheat.vercel.app

Repo local: D:\Rumo

Flutter: 3.47.9 / Dart 3.13.7 (C:\Users\nasci\flutter)

SO: Windows 11 (26H2), PowerShell 5.1

Python: 3.13.7 (venv em D:\Rumo\backend\venv)

Android SDK: C:\Users\nasci\AppData\Local\Android\Sdk (SDK 36.0.0, NDK 27.0)

Android Studio: C:\Program Files\Android\Android Studio\bin\studio64.exe

Celular de teste: Redmi Note 8 (Android 10, API 29, arm64) — c767cacd no flutter devices. APK debug instalado na S53 (versão limpa, sem bloco temporário).

Emulador: emulador1 — NÃO usar (S45g)

Docker Desktop: instalado e rodando. rumo-postgres (postgis/postgis:16-3.4, 5432), rumo-redis (redis:7-alpine, 6379), rumo_postgres_test (postgis/postgis:16-3.4, 5433 — sob demanda).

Git ao fim da S53:

text
dee0281  (HEAD -> main, origin/main) fix(mobile): corrige FAB sobrepondo cards e remove atribuicao vazada do mapa (Sessao 53)
be967a3  docs: handoff da Sessao 52 (teste manual parcial no Redmi, diagnostico do mapa, licoes S52a-g)
94f877f  docs: handoff da Sessao 51 (10.4 Onda B implementada, teste manual pendente, licoes S51a-f)
SEÇÃO 3 — O QUE FOI FEITO NA SESSÃO 53 (detalhado)

3.1 Verificação inicial (S48e)
O usuário confirmou que o commit e push da S52 já estavam feitos. Select-String "TESTE TEMPORÁRIO" no api.dart → zero ocorrências (bloco do 401 já havia sido revertido antes do commit da S52).

3.2 Diagnóstico do layout (FAB + mapa)
O usuário enviou uma screenshot do feed no Redmi mostrando:

O FAB (botão laranja de upload) cobrindo o segundo card (S52f confirmado: era o FAB).

O mapa com o texto de atribuição ("flutter_map | © OpenStreetMap...") transbordando para fora do card, sobre os ícones de distância/tempo.

A faixa amarela/preta "POWERED BY 69 PIXELS" visível na borda direita do mapa.

O usuário enviou o feed_page.dart (211 linhas) e o activity_map.dart (258 linhas) via Get-Content -Encoding UTF8.

3.3 Correção do FAB (feed_page.dart)
ListView.separated do feed: padding: const EdgeInsets.all(12) → padding: const EdgeInsets.only(top: 12, left: 12, right: 12, bottom: 80). O bottom: 80 cria espaço para o FAB não sobrepor o último card.

3.4 Correção do mapa (activity_map.dart)

Primeira tentativa: adicionar attributionBuilder: (context) => const SizedBox.shrink() no TileLayer. Falhou — flutter analyze retornou error - The named parameter 'attributionBuilder' isn't defined (2 ocorrências, linhas 112 e 172). Esse parâmetro não existe na versão atual do flutter_map.

Segunda tentativa (correta): remover o SimpleAttributionWidget dos children do FlutterMap nos dois modos (bbox e track). Sem o widget, não há texto nem faixa para vazar. flutter analyze → No issues found!.

Pendência registrada (S53d): antes do release (Item 10), reintroduzir a atribuição do OSM de forma correta (ex.: RichAttributionWidget posicionado dentro do Stack, ou Positioned com texto dentro do mapa). O OSM exige atribuição em produção.

3.5 Validação da Onda B (teste 7.10 — S53a)

O usuário inseriu o bloco temporário no _send do api.dart (versão S53, usando path.contains('/feed') em vez de '/activities', para garantir que dispara ao carregar o feed).

Build + install no Redmi. Abriu o app → deslogou sozinho e caiu no /login. Sem travar, sem loop, sem tela cinza.

Bloco temporário revertido. Select-String "TESTE TEMPORÁRIO" → zero ocorrências. Build limpo + install novamente.

Conclusão: Onda B validada. 🎉

3.6 Validação do Item 7 completo (S53b)
O usuário testou os fluxos 7.4 a 7.9 no Redmi (com o APK limpo, pós-correção de layout) e confirmou: "tudo funcionando como esperado". Fluxos validados: 7.1 Cadastro, 7.2 Login, 7.3 Feed, 7.4 Perfil, 7.5 Upload, 7.6 Comentários, 7.7 Export, 7.8 Busca, 7.9 Follow, 7.10 401 global. Item 7 COMPLETO.

3.7 Commit de fechamento (S53f)

powershell
git add mobile/lib/pages/feed_page.dart mobile/lib/widgets/activity_map.dart
git commit -m "fix(mobile): corrige FAB sobrepondo cards e remove atribuicao vazada do mapa (Sessao 53)"
git push
Resultado: dee0281 (HEAD -> main, origin/main). Working tree limpo.

SEÇÃO 4 — CONTRATOS DO BACKEND (INALTERADOS)

Nenhuma mudança de código no backend desde S39. 180 testes passando. Contratos relevantes (inalterados desde S49):

POST /auth/register: público, @limiter.limit("3/hour"). Body = UserCreate (email, username, password, full_name?, weight_kg?, height_cm?, birth_date?). 201 → UserResponse. 409 com dois detail diferentes: "Email já cadastrado" / "Username já cadastrado". 422 validação. 429 rate limit.

PUT /users/me aceita weight_kg?, height_cm?, full_name? (sem username/email/birth_date — S48c).

ApiException.message já contém o detail do FastAPI. O tradutor só formata o que já existe.

401: o backend retorna 401 quando o token JWT está ausente, malformado ou expirado. Não há endpoint de revogação de token — o que torna o teste "real" de token expirado difícil em prod (por isso o bloco temporário no _send, agora revertido).

SEÇÃO 5 — TESTE MANUAL — STATUS NA S53 (TUDO VALIDADO)

#	Fluxo	Status S53
7.1	Cadastro	✅ Validado
7.2	Login	✅ Validado
7.3	Feed	✅ Validado
7.4	Perfil	✅ Validado
7.5	Upload	✅ Validado
7.6	Comentários	✅ Validado
7.7	Export	✅ Validado
7.8	Busca	✅ Validado
7.9	Follow	✅ Validado
7.10	401 global	✅ Validado (deslogou e caiu no /login)
Item 7 fechado. Mobile comportamentalmente validado de ponta a ponta no Redmi Note 8.

SEÇÃO 6 — COMMITS PENDENTES / ESTADO DO REPO

Estado esperado no início da S54:

powershell
cd D:\Rumo
git log --oneline -3
git status --short --untracked-files=all
Esperado: HEAD == origin/main == dee0281 (ou o commit do handoff S53, se já commitado). Working tree limpo.

Commit deste handoff (quando colar em docs/HANDOFF.md):

powershell
cd D:\Rumo
git add docs/HANDOFF.md
git commit -m "docs: handoff da Sessao 53 (Onda B validada, Item 7 completo, fix FAB/mapa, licoes S53a-f)"
git push
SEÇÃO 7 — SCRIPTS ÚTEIS (inalterados)

Subir o container de teste (obrigatório antes do pytest — S47c):

powershell
cd D:\Rumo\backend
docker compose -f docker-compose.test.yml up -d
# aguardar ~3s; depois:
.\venv\Scripts\Activate.ps1
python -m pytest -q
# Esperado: 180 passed
ruff check .
# Esperado: All checks passed!
Rodar flutter analyze após editar arquivo mobile:

powershell
cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" analyze
# Esperado: No issues found!
Build do APK debug:

powershell
cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" build apk --debug
# Saída: D:\Rumo\mobile\build\app\outputs\flutter-apk\app-debug.apk
Instalar no Redmi (adb):

powershell
adb install -r D:\Rumo\mobile\build\app\outputs\flutter-apk\app-debug.apk
Verificar estado do repo antes de qualquer commit:

powershell
cd D:\Rumo
git log --oneline -5
git status --short --untracked-files=all
Para os próximos arquivos (processo S48a + correção S50a):

<250 linhas: Get-Content <arquivo> -Encoding UTF8 (inteiro).

250–600 linhas: 2 partes:

powershell
Get-Content <arquivo> -Encoding UTF8 | Select-Object -First 250
Get-Content <arquivo> -Encoding UTF8 | Select-Object -Skip 250
600 linhas: 3 partes:

powershell
Get-Content <arquivo> -Encoding UTF8 | Select-Object -First 400
Get-Content <arquivo> -Encoding UTF8 | Select-Object -Skip 400 -First 400
Get-Content <arquivo> -Encoding UTF8 | Select-Object -Skip 800
NUNCA usar Get-Content arquivo -Skip N — não existe no PS 5.1 (S50a).

Descobrir onde está algo no projeto:

powershell
cd D:\Rumo\mobile\lib
Get-ChildItem -Recurse -Filter *.dart | Select-String -Pattern "termo" -CaseSensitive:$false | Select-Object Path, LineNumber, Line | Format-Table -AutoSize -Wrap
Contar linhas de um arquivo:

powershell
(Get-Content D:\Rumo\mobile\lib\caminho\arquivo.dart -Encoding UTF8).Count
SEÇÃO 8 — DÍVIDAS TÉCNICAS E BACKLOG DETALHADO

*8.1 Fechadas na S53*

Onda B validada comportamentalmente (S53a). ✅

Item 7 completo (todos os 10 fluxos validados no Redmi). ✅

Bug do FAB cobrindo cards no feed (S53c). ✅

Bug do mapa vazando atribuição/faixa amarela (S53d). ✅

Esclarecimento sobre a faixa "DEBUG" (S53e). ✅

8.2 Abertas / pendentes (S54)

Item 8 — Splash + ícone no launcher. Precisa de PNG 1024x1024 do ícone do Rumo. Usar flutter_launcher_icons e flutter_native_splash (dev dependencies). Detalhes na Seção 8.3 do handoff S51.

Item 10 — Keystore + signingConfigs. Só após o Item 8. Atenção: o BOM em build.gradle.kts (S43d / Item 13) pode atrapalhar — remover antes.

Item 13 — Remover BOM de build.gradle.kts e AndroidManifest.xml. Fazer junto com o Item 10 (mesmo arquivo).

Nota do mapa (S53d): antes do release, reintroduzir a atribuição do OSM no mapa de forma que não vaze (ex.: RichAttributionWidget dentro do Stack, ou Positioned com texto dentro do mapa).

8.3 Backlog para S54+ (passo a passo)

Item 8 — Splash + ícone no launcher (prioridade alta, ~0,5–1 sessão)

Bloqueio: precisa de um PNG 1024x1024 do ícone do Rumo (não existe — S42k).

Opções: (a) o usuário fornece o PNG; (b) definir um conceito simples (ex.: silhueta de corredor, seta de progresso, letra "R" estilizada) e gerar via ferramenta externa.

Adicionar ao pubspec.yaml:

yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1
  flutter_native_splash: ^2.4.0
Configurar flutter_launcher_icons (android + ios) e flutter_native_splash (cor de fundo + imagem).

Rodar dart run flutter_launcher_icons e dart run flutter_native_splash:create.

flutter analyze → No issues found!.

Build debug + install no Redmi para validar o ícone no launcher e a splash ao abrir.

Item 10 — Keystore + signingConfigs (prioridade média, só após Item 8, ~0,5 sessão)

Detalhes na Seção 8.3 do handoff S51.

Antes: remover BOM de build.gradle.kts (Item 13).

Gerar keystore (keytool -genkey), guardar em local seguro (não commitar).

Configurar signingConfigs no build.gradle.kts e key.properties.

Build --release e validar que a faixa "DEBUG" some.

Item 13 — Remover BOM de build.gradle.kts e AndroidManifest.xml (prioridade baixa, ~0,1 sessão)

Fazer junto com o Item 10 (mesmo arquivo).

Detalhes na Seção 8.3 do handoff S51.

SEÇÃO 9 — PEDIDO EXPLÍCITO DO USUÁRIO (histórico + S53)

S21–S52: acordos mantidos (código completo, handoff completo, aviso de limite, percentual, seguir recomendações).

S53 — o usuário reforçou os mesmos 5 pontos no início da sessão:

"sempre seguir suas recomendações" (mesmo que atualize só parte do código).
"sempre colocar o código completo".
"fazer o handoff completo e bem explicado para o próximo chat quando o limite estiver próximo de 70% a 80%".
"informar o percentual de quanto nosso projeto já está pronto, isso depois de fazermos o handoff no final do chat".
"gostaria que você avisasse se caso isso for ocorrer [o chat acabar no meio do código] — não estou falando apenas do limite do chat, mas sim o limite do site (IA)". O assistente respondeu com honestidade: o limite do site/IA não é mensurável pelo assistente. O que dá para fazer: entregar arquivo completo um por um, validar imediatamente, nunca deixar código pela metade entre duas mensagens, handoff enxuto e frequente. O resto está fora do alcance. A S52 confirmou isso na prática (usuário avisou "resta 37% da cota" — o assistente não teria como prever). O usuário aceitou a limitação.
S53 — decisão de fechamento: ao perceber que o contexto estava na faixa de 70–80% e que a Onda B + Item 7 estavam validados, o assistente propôs o handoff imediatamente, sem tentar "espremer" mais nada. O usuário concordou.

Acordos novos da S53: S53a–S53f (ver Seção 0).

SEÇÃO 10 — PERCENTUAL DE PRONTIDÃO DO PROJETO (fim da Sessão 53)

Área	%	Observação
Backend	~95%	inalterado (180 testes, ruff; prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,5%	subiu de ~99% → ~99,5% (Onda B validada + Item 7 completo + bugs de layout corrigidos)
Bloqueadores não-código	~25%	inalterado (contas Google Play/Apple, keystore)
MVP consolidado	~92,5%	subiu de ~92% → ~92,5% (Mobile subiu)
Variação em relação à S52: +0,5% no Mobile e +0,5% no MVP. A S53 foi de validação comportamental e correção de bugs de layout.

Estimativa até "pronto para submeter":

Item 8 (splash/ícone): ~0,5–1 sessão (precisa criar PNG do ícone).

Item 10 (keystore) + Item 13 (BOM): ~0,5–1 sessão.

Reintroduzir atribuição do OSM no mapa (S53d): ~0,1 sessão (junto com o Item 8 ou 10).

Total: ~1–2 sessões + 1 de review. ~2–3 sessões.

SEÇÃO 11 — BACKLOG DA SESSÃO 54 (planejamento)

Base: repo em dee0281 (fix FAB + mapa). Working tree limpo. api.dart limpo (bloco do 401 revertido).

Verificar git status (S48e). Esperado: working tree limpo (ou só o handoff S53 se ainda não commitado).

Perguntar ao usuário:

Quer começar o Item 8 (Splash + Ícone) agora?

Se sim: você tem um PNG 1024x1024 do ícone do Rumo, ou quer ajuda para definir um conceito (ex.: silhueta de corredor, seta de progresso, letra "R" estilizada)?

Se o usuário fornecer o PNG: seguir o roteiro do Item 8 (Seção 8.3).

Se o usuário quiser definir o conceito primeiro: propor 2–3 opções simples e gerar o PNG via ferramenta externa (ex.: Figma, Canva, ou descrever para o usuário criar).

Depois do Item 8: Item 10 (keystore) + Item 13 (BOM) juntos (mesmo arquivo build.gradle.kts).

Não esquecer: reintroduzir a atribuição do OSM no mapa (S53d) antes do release.

Ordem sugerida: verificar status → Item 8 (splash/ícone) → Item 10 + Item 13 → review final → release.

SEÇÃO 12 — RESUMO EXECUTIVO PARA A S54

Primeiro: git status (S48e). Esperado: working tree limpo (ou só o handoff S53).

Perguntar ao usuário: quer começar o Item 8 (Splash + Ícone) agora? Tem um PNG 1024x1024 ou quer ajuda para definir o conceito?

Se sim: seguir o roteiro do Item 8 (Seção 8.3) — flutter_launcher_icons + flutter_native_splash.

Depois: Item 10 (keystore) + Item 13 (BOM) juntos.

Não esquecer: reintroduzir a atribuição do OSM no mapa (S53d) antes do release.

O que NÃO fazer: reconstruir arquivo a partir de Select-String (S47a); assumir AuthService.instance (S47b); rodar pytest sem container (S47c); traduzir catch (_) silencioso/rollback/403 como erro (S48b); confiar no handoff sem git log/git status (S48e); usar ?key: value para valor opcional em map literal (S49b — é key: ?value); esquecer de incluir /register no redirect (S49c); usar Get-Content -Skip no PS 5.1 (S50a — usar | Select-Object -Skip); assumir que pull-to-refresh/spinner no upload precisam ser feitos (S50b/S50d — já existiam); esquecer de reverter o bloco temporário do api.dart (S52c — senão o app desloga toda vez); assumir que a faixa amarela/preta do mapa é bug (S52e — era vazamento do SimpleAttributionWidget, agora removido); usar attributionBuilder no TileLayer (S53d — não existe na versão atual do flutter_map; a solução foi remover o SimpleAttributionWidget); assumir que a faixa "DEBUG" é bug (S53e — é o banner padrão do build debug, some no release); esquecer de reintroduzir a atribuição do OSM antes do release (S53d — obrigatório por termos de uso do OSM).

Regra de ouro: não tenho acesso ao disco. Pedir Get-Content inteiro. Nunca inventar caminho. Nunca reescrever arquivo não recebido.