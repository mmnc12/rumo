HANDOFF — SESSÃO 56 (para a Sessão 57)
SEÇÃO 0 — LEIA PRIMEIRO (contexto operacional)
Regra de ouro (S21–S56, inalterada): Você não tem acesso ao disco do usuário. Toda informação chega por Get-Content -Encoding UTF8 ou saída de comando. Nunca inventar caminho. Nunca reescrever arquivo não recebido. Se precisar, pedir e esperar.

Acordos da Sessão 56 (registrados no início e mantidos):

Seguir as recomendações do assistente como plano padrão. Se recomendar A em vez de B, o plano é A. Para B, o usuário diz explicitamente.

Código sempre completo, mesmo em alteração parcial. Nada de diff parcial, nada de "… (resto igual)". Regra S47a continua: não reconstruir arquivo a partir de pedaço.

Handoff completo ao chegar em 70–80% do contexto. Não esperar 90%.

Percentual de prontidão ao final do chat, depois do handoff (Seção 10).

Aviso de limite do chat (mensurável) + declaração de que o limite do site/IA não é mensurável. O que garante: aviso de contexto alto + commits pequenos a cada etapa validada.

Regras críticas mantidas (S47–S55): S47a–g (auth, pytest, Docker, ApiException, AuthService); S48a–e (leitura em partes, friendlyErrorMessage, verificar antes de assumir); S49a–d; S50a–e (Get-Content -Skip no Select-Object, nunca no Get-Content); S51a–f; S52a–g; S53a–f; S54a–g; S55a–g (keystore, file_picker removido, Flutter 3.50.1, AGP 9).

Adições S56 (NOVAS — esta sessão):

S56a — Replay animado implementado e validado no Redmi (inline). O widget ActivityReplay foi criado, integrado ao activity_detail_page.dart e funcionou no Redmi Note 8: botão "▶ Reproduzir" no cabeçalho "Rota", troca inline para o replay, marcador percorrendo a polyline, play/pause, slider, chips de velocidade, texto tempo/distância, "⏹ Parar" volta ao mapa estático.

S56b — line_animator descartado (decisão técnica). O pacote está desatualizado (2.0.0, GPL-3.0, 27 downloads) e tem conflito direto com latlong2: ^0.10.1 do projeto (o line_animator pede ^0.9.1). Decisão: implementação manual da interpolação por distância em Dart puro (~40 linhas), dentro do activity_replay.dart. Zero dependência nova, zero GPL, zero conflito. A Etapa 1 (pubspec.yaml) foi cancelada.

S56c — Correção ao handoff da S55: o IgnorePointer do S54a não existe no código. O handoff da S55 registrou "S54a — precisa do IgnorePointer", mas o grep de IgnorePointer|HitTestBehavior em mobile/lib só encontrou um comentário em activity_card.dart:30 (mencionando HitTestBehavior.deferToChild). O fix real do toque no mapa foi feito no activity_card.dart (feed), não no detalhe, e não usa IgnorePointer. O replay não tem risco de colisão com o S54a (caminhos independentes). O texto "precisa do IgnorePointer" no handoff da S55 está errado e deve ser desconsiderado.

S56d — Warning deprecated_member_use do material.dart é conhecido do Flutter 3.50.1. O analyze acusa 'package:flutter/material.dart' is deprecated... Use package:material_ui/material_ui.dart instead em todos os arquivos que importam material.dart (confirmado no activity_map.dart, activity_replay.dart, activity_detail_page.dart). Não é problema do código novo — é warning do ecossistema. Não trocar para material_ui agora (quebraria consistência e possivelmente o build, já que o projeto todo usa material.dart). Registrar como dívida para sessão futura, quando o ecossistema estabilizar.

S56e — Melhoria solicitada: replay em tela cheia (estilo Strava). O usuário validou o replay inline e pediu, antes de encerrar a sessão: "quero que o play fique na tela e que quando aperta no play o mapa fique maior na tela, semelhante ao Strava". Decisão registrada para a S57: Leitura 1 (tela cheia) — página nova com mapa ocupando a tela inteira, controles flutuando por cima, botão X para fechar. Opção X (tocar "▶ Reproduzir" abre a tela cheia direto; o inline deixa de existir como caminho principal). A visão técnica está na Seção 8.4. NÃO implementado nesta sessão — fica para a S57.

SEÇÃO 1 — TL;DR para quem chega agora
Estado do repo no fim da S56: HEAD == origin/main == 529a717. Working tree limpo. O replay animado do percurso está implementado, commitado e validado no Redmi (inline, na página de detalhe).

O que a S56 fez:

Verificou o estado do repo (c7983f1, árvore limpa).

Leu activity_track.dart (46 linhas) — sem timestamp por ponto, confirmando a Opção A (velocidade constante).

Leu activity_map.dart (267 linhas) e activity_detail_page.dart (676 linhas) — mapeou os pontos de inserção.

Leu activity.dart (189 linhas) — confirmou durationS como int? (segundos), destravando o totalDuration.

Descartou o line_animator por conflito de dependência (S56b) e implementou interpolação manual.

Criou mobile/lib/widgets/activity_replay.dart (391 linhas) — commit ab25ca2.

Integrou no activity_detail_page.dart (import + _replaying + botão + condicional) — commit 529a717.

Validou no Redmi: replay funcionando (teste A passou; testes B e C não foram reportados explicitamente, mas o usuário disse "funcionou").

Registrou o pedido de tela cheia (S56e) para a S57.

O que a S56 NÃO fez (fica para a S57):

Replay em tela cheia (estilo Strava) — prioridade 1 da S57 (pedido explícito do usuário no fim da sessão).

Atribuição do OSM no mapa (S53d) — antes do release.

Teste de restauração do .jks — pendente.

Review final do release.

Migração material.dart → material_ui.dart (dívida do ecossistema, S56d).

Ação imediata da S57:

powershell
cd D:\Rumo
git log --oneline -3
git status --short --untracked-files=all
Esperado: HEAD == origin/main == 529a717, working tree limpo.

Depois: confirmar com o usuário que a prioridade é a tela cheia do replay (S56e) e seguir a Seção 8.4.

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

Git ao fim da S56:

text
529a717 (HEAD -> main, origin/main) feat(mobile): integra replay animado no detalhe da atividade (botao Reproduzir/Parar) (Sessao 56)
ab25ca2 feat(mobile): widget ActivityReplay (replay animado do percurso, interpolacao manual por distancia) (Sessao 56)
c7983f1 docs: handoff da Sessao 55 (Item 10 fechado, file_picker removido, replay animado como proxima prioridade)
SEÇÃO 3 — O QUE FOI FEITO NA SESSÃO 56 (detalhado)
3.1 Leitura e mapeamento (antes do código)
activity_track.dart (46 linhas): points: List<LatLng>, bbox, nPoints, simplified. Sem timestamp por ponto → Opção A confirmada.

activity_map.dart (267 linhas): FlutterMap sem MapController, TileLayer OSM, Polyline única, sem IgnorePointer.

activity_detail_page.dart (676 linhas): Activity? _activity, ActivityTrack? _track, _loadTrack() trata 404 como null. _buildTrackSection retorna List<Widget> e monta o mapa em ClipRRect + SizedBox(height: 280) + ActivityMap(track: track).

activity.dart (189 linhas): durationS é int? (segundos). durationLabel é getter formatado em cima dele. distanceLabel, paceLabel etc. confirmados.

3.2 Decisão técnica: sem line_animator (S56b)
O line_animator (2.0.0) declara latlong2: ^0.9.1, mas o projeto usa latlong2: ^0.10.1 (exigido pelo flutter_map 8.3.2). O pub get falharia. Alternativas: dependency_overrides (risco de runtime, API mudou) ou implementação manual. Escolhida a manual (~40 linhas: distância acumulada, segmento atual, interpolação lat/lng por regra de três, heading). Zero dependência nova.

3.3 activity_replay.dart (NOVO, 391 linhas) — commit ab25ca2
Estrutura:

ActivityReplay (StatefulWidget) com ActivityTrack track, Duration? totalDuration, double height = 280.

AnimationController (duração base 10s em 1×) + SingleTickerProviderStateMixin.

_computeDistances(): distância acumulada com latlong2 (Distance().as(LengthUnit.Meter, a, b)).

_buildSnapshot(t): retorna _ReplaySnapshot com progress, traveledM, currentPoint (interpolado), traveledPoints (polyline recortada até o progresso).

build: SizedBox(height) → ClipRRect → AnimatedBuilder(_controller) → Stack:

FlutterMap (mapa fixo, InteractiveFlag.none, initialCameraFit no bbox).

TileLayer OSM (userAgentPackageName: 'com.rumo.mobile').

PolylineLayer cinza (trajeto inteiro, Colors.grey.withValues(alpha: 0.4), stroke 4).

PolylineLayer colorida (percorrida, theme.colorScheme.primary, stroke 5), só se traveledPoints.length >= 2.

MarkerLayer com marcador circular (colorScheme.primary, borda branca 3, sombra).

_buildControls (Positioned bottom): IconButton play/pause, Slider, ChoiceChip 1×/2×/10×/60×, textos "tempo · distância".

_formatElapsed: totalDuration * progresso formatado (h/min ou min/s). Se totalDuration == null, mostra "—".

_formatDistance: km percorridos / km totais.

dispose: remove status listener e descarta controller.

Sem MapController (mapa fixo, decisão do MVP).

Sem IgnorePointer (o replay é interativo por natureza).

3.4 Integração no activity_detail_page.dart — commit 529a717
4 mudanças cirúrgicas (33 inserções, 22 remoções):

Import ../widgets/activity_replay.dart (após activity_map.dart).

Estado bool _replaying = false; (junto de _track).

Em _buildTrackSection, no Row do cabeçalho "Rota": TextButton.icon "▶ Reproduzir"/"⏹ Parar" condicionado a track.hasPolyline, antes do nPoints.

child: do SizedBox(height: 280) vira _replaying ? ActivityReplay(track: track, totalDuration: _activity?.durationS != null ? Duration(seconds: _activity!.durationS!) : null, height: 280) : ActivityMap(track: track).

_loadTrack, initState, dispose, build, _buildBody e o resto não mudaram. O dispose da página não mexe no replay (o controller vive no ActivityReplay).

3.5 Validação no Redmi (S56a)
Build release: APK gerado em android\app\build\outputs\apk\release\app-release.apk. O Copy-Item para build\app\outputs\flutter-apk\ NÃO foi rodado (o Test-Path deu False nesse caminho). O APK correto é o do primeiro caminho.

Instalação manual no Redmi (adb não funciona).

Teste A (atividade com rota): passou. Botão "▶ Reproduzir" aparece, replay inline funciona, controles funcionam, "⏹ Parar" volta ao mapa.

Testes B (sem rota) e C (não regressão): não reportados explicitamente, mas o usuário confirmou "funcionou".

3.6 Pedido de melhoria (S56e) — fica para S57
Usuário: "quero que o play fique na tela e que quando aperta no play o mapa fique maior na tela, semelhante ao Strava". Decisão: tela cheia (Seção 8.4). Não implementado nesta sessão.

SEÇÃO 4 — CONTRATOS DO BACKEND (INALTERADOS)
Nenhuma mudança no backend desde S39. 180 testes passando. Contratos: POST /auth/register (público, 3/hour), PUT /users/me, ApiException.message, 401 sem revogação.

O replay NÃO tocou no backend. A Opção A (velocidade constante) usa só a geometria que o TrackResponse já devolve. O ActivityTrack continua sem timestamp por ponto. A Opção B (pace variável, timestamp por ponto) fica no backlog pós-release (exigiria mudar parser GPX/FIT + TrackResponse + ActivityTrack.fromJson + o replay — ~2–3 sessões, risco médio em prod).

SEÇÃO 5 — TESTE MANUAL — STATUS NA S56
#	Fluxo	Status
7.1–7.10	Item 7 completo (S53)	✅ Validado
—	Fix toque no mapa (S54a)	✅ Validado no Redmi (mecanismo real: activity_card.dart, não IgnorePointer — ver S56c)
—	Item 8 (ícone + splash)	✅ Validado visualmente
—	Item 10 (build release assinado)	✅ Validado no Redmi (faixa DEBUG sumiu)
—	Upload de GPX/FIT	⚠️ Indisponível (file_picker removido, S55d)
—	Replay animado (inline)	✅ Validado no Redmi (S56a)
—	Replay em tela cheia	❌ Não implementado (S57, S56e)
—	Atribuição OSM (S53d)	❌ Pendente
SEÇÃO 6 — COMMITS PENDENTES / ESTADO DO REPO
Estado no início da S57:

powershell
cd D:\Rumo
git log --oneline -3
git status --short --untracked-files=all
Esperado: HEAD == origin/main == 529a717. Working tree limpo.

Commit deste handoff (quando colar em docs/HANDOFF.md):

powershell
cd D:\Rumo
git add docs/HANDOFF.md
git commit -m "docs: handoff da Sessao 56 (replay animado inline validado, tela cheia como proxima prioridade)"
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
& "C:\Users\nasci\flutter\bin\flutter.bat" analyze lib\pages\activity_detail_page.dart
# Esperado: 1 issue (deprecated_member_use do material.dart, conhecido — S56d)
Build APK release (com workaround S55e):

powershell
cd D:\Rumo\mobile
& "C:\Users\nasci\flutter\bin\flutter.bat" clean
& "C:\Users\nasci\flutter\bin\flutter.bat" pub get
& "C:\Users\nasci\flutter\bin\flutter.bat" build apk --release
# APK gerado em: android\app\build\outputs\apk\release\app-release.apk
# NÃO é copiado automaticamente para build\app\outputs\flutter-apk\ (bug Flutter CLI + AGP 9)
# Copiar manualmente:
Copy-Item "D:\Rumo\mobile\android\app\build\outputs\apk\release\app-release.apk" "$env:USERPROFILE\Desktop\rumo-replay-test.apk" -Force
# Depois: arrastar o APK da Área de Trabalho para o celular e instalar manualmente
Leitura de arquivos: <250 linhas: Get-Content <arquivo> -Encoding UTF8; 250–600: 2 partes (| Select-Object -First 250 e | Select-Object -Skip 250); 600+: 3 partes. NUNCA Get-Content arquivo -Skip N (S50a).

SEÇÃO 8 — DÍVIDAS TÉCNICAS E BACKLOG DETALHADO
8.1 Fechadas na S56
Replay animado inline implementado e validado no Redmi (S56a). ✅

line_animator descartado com justificativa técnica (S56b). ✅

Correção do handoff da S55 sobre o IgnorePointer (S56c). ✅

Warning material.dart identificado como conhecido do ecossistema (S56d). ✅

8.2 Abertas / pendentes (S57)
Prioridade 1 — Replay em tela cheia (estilo Strava). Pedido explícito do usuário no fim da S56 (S56e). Visão técnica na Seção 8.4. ~0,5–1 sessão. Não é bloqueador do release.

Prioridade 2 — Atribuição do OSM no mapa (S53d). Antes do release. Usar RichAttributionWidget dentro do Stack ou Positioned — não attributionBuilder no TileLayer. ~0,1 sessão.

Prioridade 3 — Teste de restauração do .jks. Extrair do .rar, rodar keytool -list -v, confirmar SHA256 81:C8:.... ~0,1 sessão.

Prioridade 4 — Reativar o file_picker quando o ecossistema Flutter/plugin migrar para AGP 9 (issue flutter/flutter#180137). Restaurar file_picker: ^13.3.3 no pubspec e o upload_page.dart original (commit c0ce0dd).

Prioridade 5 — Migração material.dart → material_ui.dart (S56d). Dívida do ecossistema. Só quando o Flutter estabilizar a API do material_ui. Não fazer agora.

Backlog pós-release — Replay fiel com pace variável (Opção B). Exige timestamp por ponto no ActivityTrack + parser GPX/FIT + TrackResponse. ~2–3 sessões, risco médio em prod.

Backlog pós-release — Replay no web. Sessão separada. O ActivityReplay é puro Dart (sem código nativo), então deve funcionar no web, mas precisa validar o flutter_map web.

Backlog pós-release — Marcador com seta orientada pelo heading (em vez de círculo). Refinamento visual.

8.3 (Histórico) Replay animado — visão técnica da S55
Registrada na S55 (Seção 8.3 do handoff anterior). A S56 executou a Opção A (velocidade constante, sem backend). A visão da S55 permanece válida como referência histórica.

8.4 Replay em tela cheia (estilo Strava) — visão técnica para a S57
Objetivo: ao tocar "▶ Reproduzir" na página de detalhe, abrir uma tela dedicada com o mapa ocupando a tela inteira, controles flutuando por cima (play/pause, slider, velocidades, tempo/distância), botão X para fechar. É o comportamento do Flyby do Strava.

Decisões já tomadas (S56e):

Leitura 1 (tela cheia), não Leitura 2 (inline maior). Motivo: é o que o Strava faz, evita overflow no ListView do detalhe, e o ActivityReplay já está pronto para ser reaproveitado com height = tela inteira.

Opção X: tocar "▶ Reproduzir" abre a tela cheia direto. O inline deixa de existir como caminho principal (o _replaying inline atual vira código morto e deve ser removido na S57, ou mantido como fallback se o usuário quiser — decidir na S57).

Botão de fechar: X visível no canto superior esquerdo + Navigator.pop no back do Android (padrão com Navigator.push).

Controles: os mesmos do inline, flutuando na parte de baixo com fundo semi-transparente.

Arquitetura proposta (3 arquivos):

NOVO — mobile/lib/pages/activity_replay_page.dart

ActivityReplayPage (StatelessWidget ou StatefulWidget leve) recebendo ActivityTrack track e Duration? totalDuration.

Scaffold com body: Stack:

ActivityReplay(track: track, totalDuration: totalDuration, height: MediaQuery.sizeOf(context).height) — ocupa a tela inteira.

Positioned(top: 0, left: 0, child: SafeArea(child: IconButton(Icons.close, onPressed: () => Navigator.of(context).pop()))) — botão X.

Atenção: o ActivityReplay atual monta os controles em Positioned(bottom: 0) dentro do Stack dele. Na tela cheia, isso já funciona (os controles ficam no rodapé da tela). O botão X é o único widget novo por cima. Não precisa mudar o ActivityReplay — ele é reaproveitado como está.

Atenção 2: o ActivityReplay atual tem ClipRRect(borderRadius: 12) e SizedBox(height: widget.height). Na tela cheia, o borderRadius é indesejado (mapa colado nas bordas). Duas opções: (a) adicionar um parâmetro borderRadius no ActivityReplay (default 12, tela cheia passa 0); (b) na tela cheia, envolver em ClipRRect(borderRadius: 0) por fora — mas o interno ainda aplica 12. Recomendação: (a) — adicionar this.borderRadius = 12 no ActivityReplay e usar BorderRadius.circular(widget.borderRadius). Mudança pequena e retrocompatível.

EDITAR — mobile/lib/pages/activity_detail_page.dart

O botão "▶ Reproduzir" deixa de fazer setState(() => _replaying = !_replaying) e passa a fazer Navigator.of(context).push(MaterialPageRoute(builder: (_) => ActivityReplayPage(track: track, totalDuration: ...))).

O estado _replaying e a condicional no SizedBox(height: 280) saem (o inline deixa de existir). O SizedBox volta a ter sempre ActivityMap(track: track).

O botão "⏹ Parar" inline some (o fechamento é o X da tela cheia).

Decidir na S57: manter o botão "▶ Reproduzir" no cabeçalho "Rota" (recomendado) ou mover para outro lugar.

EDITAR — mobile/lib/widgets/activity_replay.dart

Adicionar final double borderRadius; no construtor (default 12).

Trocar BorderRadius.circular(12) por BorderRadius.circular(widget.borderRadius).

Nada mais muda. A lógica de interpolação, controles, marcador, polylines ficam intactos.

Ordem de execução sugerida para a S57:

Editar activity_replay.dart (adicionar borderRadius). Analyze. Commit.

Criar activity_replay_page.dart. Analyze. Commit.

Editar activity_detail_page.dart (navegação em vez de inline). Analyze. Commit.

Build release + validação no Redmi (mesmo roteiro da S56: build → copiar APK manualmente → instalar → testar).

Se validar: atualizar handoff, calcular prontidão.

Riscos e mitigações:

Risco: o ActivityReplay na tela cheia pode ter os controles sobrepostos pela barra de navegação do Android (gestos). Mitigação: envolver os controles em SafeArea ou adicionar MediaQuery.paddingOf(context).bottom no padding do container de controles.

Risco: o initialCameraFit do FlutterMap pode não recalcular ao mudar de altura (inline 280 → tela cheia). Mitigação: o FlutterMap é reconstruído na nova tela (nova instância), então o initialCameraFit roda de novo. Baixo risco.

Risco: o botão X sobreposto ao mapa pode brigar com o gesto do mapa. Mitigação: o mapa na tela cheia tem InteractiveFlag.none (já é o padrão do ActivityReplay), então não há gesto de mapa para brigar. O X é o único hit target no topo.

SEÇÃO 9 — PEDIDO EXPLÍCITO DO USUÁRIO (histórico + S56)
S21–S55: acordos mantidos. S54/S55 — 5 pontos reforçados. S55 — replay animado confirmado como prioridade 1 da S56.

S56 — pedido executado: replay animado inline (S56a). O usuário confirmou "funcionou".

S56 — pedido novo (S56e): "quero que o play fique na tela e que quando aperta no play o mapa fique maior na tela, semelhante ao Strava". Decisão: tela cheia (Seção 8.4). Fica para a S57.

S56 — decisão de fechamento: ao perceber o contexto em ~64-65% e o usuário sinalizar que continuaria amanhã, o assistente propôs o handoff. O usuário concordou.

SEÇÃO 10 — PERCENTUAL DE PRONTIDÃO DO PROJETO (fim da Sessão 56)
Área	%	Observação
Backend	~95%	inalterado (180 testes, ruff; prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,5%	inalterado em relação à S55. O replay inline é feature nova validada, mas não muda o % de "pronto para submeter" (não é bloqueador). O upload de GPX/FIT continua indisponível (file_picker removido).
Bloqueadores não-código	~25%	inalterado (contas Google Play/Apple; keystore OK)
MVP consolidado	~95%	inalterado em relação à S55. O replay inline soma valor, mas o caminho até "pronto para submeter" continua dependendo da atribuição do OSM (S53d) + review final.
Estimativa até "pronto para submeter":

Atribuição do OSM (S53d): ~0,1 sessão.

Review final (build release + teste no Redmi): ~0,5 sessão.

Total: ~0,6 sessão.

Replay em tela cheia (S56e): feature nova, ~0,5–1 sessão. Não é bloqueador do release — pode ser pós-release, se o usuário preferir. Mas é o pedido explícito dele para a S57.

SEÇÃO 11 — BACKLOG DA SESSÃO 57 (planejamento)
Base: repo em 529a717. Working tree limpo. Replay inline validado no Redmi.

Ordem sugerida:

Verificar git status (S48e). Esperado: limpo em 529a717.

Confirmar com o usuário: tela cheia do replay (S56e) é a prioridade 1 da S57? Recomendação: sim (pedido explícito).

Se tela cheia: seguir a Seção 8.4 (3 arquivos, ordem: activity_replay.dart → activity_replay_page.dart → activity_detail_page.dart, com analyze + commit a cada etapa).

Build release + validação no Redmi (roteiro da S56).

Se validar: atualizar handoff, calcular prontidão.

Depois da tela cheia: atribuição do OSM (S53d) e review final do release.

Não esquecer: teste de restauração do .jks; reativar o file_picker quando o ecossistema migrar; migração material.dart → material_ui.dart (dívida do ecossistema, S56d).

SEÇÃO 12 — RESUMO EXECUTIVO PARA A S57
Primeiro: git status (S48e). Esperado: limpo em 529a717.

Segundo: confirmar com o usuário que a prioridade é a tela cheia do replay (S56e).

Se tela cheia: seguir a Seção 8.4. Ordem: activity_replay.dart (adicionar borderRadius) → activity_replay_page.dart (novo) → activity_detail_page.dart (navegação em vez de inline). Analyze + commit a cada etapa. Build + validação no Redmi no fim.

Se OSM: RichAttributionWidget no Stack do mapa.

Não esquecer: teste de restauração do .jks; reativar o file_picker quando o ecossistema migrar (issue flutter/flutter#180137); migração material.dart → material_ui.dart (S56d).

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

Assumir que o IgnorePointer do S54a existe no código (S56c — não existe; o fix real está no activity_card.dart, não é IgnorePointer).

Tentar adicionar line_animator (S56b — conflito de dependência com latlong2: ^0.10.1; a interpolação é manual no activity_replay.dart).

Trocar material.dart por material_ui.dart agora (S56d — warning do ecossistema, quebraria consistência; registrar como dívida).

Rodar o Copy-Item do APK sem conferir o Test-Path (S56 — o APK correto está em android\app\build\outputs\apk\release\, não em build\app\outputs\flutter-apk\; conferir com Test-Path antes de copiar).

Regra de ouro: não tenho acesso ao disco. Pedir Get-Content inteiro. Nunca inventar caminho. Nunca reescrever arquivo não recebido.

Percentual de prontidão (acordo 4 — entrega após o handoff)
Área	% atual	Estimativa até "pronto para submeter"
Backend	~95%	inalterado (180 testes, ruff, prod OK)
Web	~99%	inalterado (prod OK)
Mobile	~99,5%	inalterado em relação à S55. O replay inline valida, mas não muda o % de "pronto para submeter" (não é bloqueador). Upload GPX/FIT indisponível (file_picker removido).
Bloqueadores não-código	~25%	inalterado (contas Google Play/Apple; keystore OK)
MVP consolidado	~95%	inalterado. Falta atribuição OSM (S53d) + review final.
Estimativa até "pronto para submeter": ~0,6 sessão (OSM ~0,1 + review final ~0,5). Tela cheia do replay: ~0,5–1 sessão, não é bloqueador — pode ser pós-release, mas é o pedido explícito para a S57.