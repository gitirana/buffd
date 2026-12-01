---

description: "Task list for 001-fundacao"
---

# Tasks: Fundação do projeto

**Input**: Design documents from `/specs/001-fundacao/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/, quickstart.md

**Tests**: Obrigatórios (constitution, princípio II). No domínio, o teste é escrito antes e precisa falhar antes da implementação. Cada componente visual tem golden test.

**Organization**: Tarefas agrupadas por história de usuário da spec.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Pode rodar em paralelo (arquivos diferentes, sem dependência pendente)
- **[Story]**: História da spec (US1–US5)
- Caminhos relativos à raiz do repositório; `app/` = `packages/buffd_flutter/`, `server/` = `packages/buffd_server/`
- Tarefas marcadas **(manual)** exigem acesso às contas do autor e são feitas fora do código, seguindo o checklist da própria tarefa

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Criar o monorepo e os pacotes

- [X] T001 Criar o workspace na raiz em `pubspec.yaml` (pub workspaces com `packages/*`) e os scripts do Melos `analyze`, `format`, `test`, `test:golden`, `coverage` e `tokens`, com as versões de Dart e Flutter fixadas (plan.md, Technical Context) · #6
- [X] T002 [P] Criar `analysis_options.yaml` na raiz com `very_good_analysis` e incluí-lo nos três pacotes · #6
- [X] T003 Gerar `packages/buffd_server`, `packages/buffd_client` e `packages/buffd_flutter` com `serverpod create`, remover o código de exemplo e registrar os pacotes no workspace · #6
- [X] T004 Configurar `app/` para web, Android e iOS e criar o esqueleto de pastas do plan.md (`lib/app`, `lib/core/{design_system/{tokens,theme,icons,components,patterns},network,errors}`, `lib/features`, `lib/l10n`, `test/goldens`, `tool/`) · #6
- [X] T005 [P] Configurar `server/config/development.yaml` e `server/config/test.yaml` com `redis.enabled: false` explícito e `server/docker-compose.yaml` só com o Postgres de teste, senha lida do `.env`; o desenvolvimento usa o Postgres embutido do Serverpod 4 (research.md R3, R16) · #6
- [X] T006 [P] Atualizar `.gitignore` para ignorar `server/config/passwords.yaml`, arquivos `.env`, `build/`, `coverage/` e goldens de falha · #6
- [X] T007 [P] Atualizar `docs/architecture/estrutura-de-pastas.md` com `lib/l10n`, `core/design_system/{theme,icons,patterns}` e `app/widgetbook/` (plan.md, Structure Decision) · #6

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Base que todas as histórias usam: verificações de convenção, i18n, bootstrap do app, fontes e CI de PR

**⚠️ CRITICAL**: Nenhuma história começa antes desta fase

- [X] T008 Escrever os testes de `tool/check_conventions.dart` em `app/test/tool/check_conventions_test.dart`: import de arquivo interno de outra feature, texto literal visível em widget e valor visual literal fora de `lib/core/design_system/tokens` (research.md R11); devem falhar · #37
- [X] T009 Implementar `app/tool/check_conventions.dart` até T008 passar e incluí-lo no script `analyze` do Melos (FR-004, FR-014, FR-018) · #37
- [X] T010 [P] Configurar i18n com `app/l10n.yaml`, `app/lib/l10n/app_pt.arb` e `flutter_localizations`, com `pt_BR` como único locale (research.md R12, FR-017) · #37
- [X] T011 [P] Adicionar as fontes Chakra Petch, Inter, Fredoka e Nunito em `app/assets/fonts/` com as licenças OFL, registrá-las em `app/pubspec.yaml` e carregá-las nos testes em `app/test/flutter_test_config.dart` (research.md R9) · #7
- [ ] T012 Criar `app/lib/main.dart`, `app/lib/app/bootstrap.dart`, `app/lib/app/app.dart` e `app/lib/app/router.dart` com `ProviderScope`, `go_router`, localizações e rota inicial · #6
- [X] T013 [P] Criar `app/lib/core/network/api_client_provider.dart` com o cliente do Serverpod usando `API_URL` de `--dart-define` (padrão `http://localhost:8080/`) · #6
- [ ] T014 Criar `.github/workflows/ci.yml` com os jobs `analyze`, `format`, `test-app` e `test-server` (container `postgres`), `permissions: contents: read`, actions fixadas por SHA e sem segredos (contracts/ci-deploy.md) · #10

**Checkpoint**: Base pronta; as histórias podem começar

---

## Phase 3: User Story 1 - Base ponta a ponta funcionando (Priority: P1) 🎯 MVP

**Goal**: App web mostra o status do servidor via feature `health`, seguindo a organização por feature

**Independent Test**: Seguir o README, subir servidor e app web e ver "disponível"; derrubar o servidor e ver "indisponível" (quickstart.md §1)

### Tests for User Story 1 ⚠️

> Escrever antes e garantir que falham

- [X] T015 [P] [US1] Teste unitário do domínio do servidor em `server/test/unit/features/health/health_service_test.dart`: `ok` com banco respondendo e `degraded` com banco falhando (data-model.md `HealthCheckResult.status`) · #6
- [X] T016 [P] [US1] Teste de integração com Postgres real em `server/test/integration/features/health/health_endpoint_test.dart` cobrindo os cenários de contracts/health-endpoint.md (data-model.md `HealthCheckResult.serverVersion`, `HealthCheckResult.apiVersion`, `HealthCheckResult.checkedAt`) · #6
- [X] T017 [P] [US1] Teste unitário do domínio do app em `app/test/features/health/domain/check_server_health_test.dart`: transições e regras de data-model.md `ServerHealth` (`checking`, `available`, `unavailable`, `incompatible`), incluindo tempo limite de 30 s e comparação de `HealthCheckResult.apiVersion` · #6
- [X] T018 [P] [US1] Teste da camada de dados em `app/test/features/health/data/health_repository_impl_test.dart`: tempo limite, erro de rede, HTTP 5xx e HTTP 429 viram `ServerHealth.unavailable` · #6
- [ ] T019 [US1] Teste de widget em `app/test/features/health/presentation/health_screen_test.dart`: cada valor de data-model.md `ServerHealth` mostra o conteúdo dos frames da seção Design da spec, e "Tentar de novo" e "Recarregar" voltam a `checking` (depois de T034, T045, T051 e T052) · #6

### Implementation for User Story 1

- [X] T020 [US1] Criar `server/lib/src/features/health/models/health_check_result.spy.yaml` com os campos de data-model.md `HealthCheckResult.status`, `HealthCheckResult.serverVersion`, `HealthCheckResult.apiVersion` e `HealthCheckResult.checkedAt` e rodar `serverpod generate` para atualizar `packages/buffd_client` · #6
- [X] T021 [US1] Implementar o domínio e os dados do servidor em `server/lib/src/features/health/domain/health_service.dart` e `server/lib/src/features/health/domain/database_probe.dart` (tipo da sonda) e `server/lib/src/features/health/data/session_database_probe.dart` (`SELECT 1`) até T015 passar · #6
- [X] T022 [US1] Implementar `server/lib/src/features/health/endpoints/health_endpoint.dart` com `check()` até T016 passar, sem expor dados de infraestrutura (FR-037) · #6
- [X] T023 [US1] Implementar o domínio do app em `app/lib/features/health/domain/` (entidade `ServerHealth` com os estados e transições de data-model.md `ServerHealth`, `HealthRepository`, caso de uso `CheckServerHealth` e `kApiVersion = 1`) até T017 passar · #6
- [X] T024 [US1] Implementar `app/lib/features/health/data/health_repository_impl.dart` com o cliente gerado e o tempo limite até T018 passar · #6
- [ ] T025 [US1] Implementar `app/lib/features/health/presentation/` (provider e `HealthScreen`) conforme os frames `001/Fundacao/Status/*` da seção Design da spec: TopBar Main sem notificações e avatar, com "Trocar tema" ligado ao controller de T031; Skeleton em `checking`; EmptyState com ícones `check`, `x` e `link` nos demais estados; textos do `app_pt.arb`. Depende de T031, T032, T034, T045, T051 e T052; até T019 passar · #6
- [ ] T026 [US1] Criar `app/lib/features/health/health.dart` exportando só a rota e o provider públicos e registrar a rota em `app/lib/app/router.dart` · #6

**Checkpoint**: US1 funcional e testável sozinha

---

## Phase 4: User Story 2 - Design system no código igual ao Figma (Priority: P2)

**Goal**: Tokens gerados, temas Gamer e Cozy, todos os componentes e padrões do Figma com goldens e catálogo

**Independent Test**: Abrir o catálogo, alternar os temas e comparar com o Figma; goldens passando nos dois temas (quickstart.md §3–5)

### Tokens e tema

- [X] T027 [US2] Escrever `app/test/tool/generate_tokens_test.dart` com as regras de validação e a conversão de nomes de contracts/tokens-json.md; devem falhar · #7
- [X] T028 [US2] Implementar `app/tool/generate_tokens.dart` até T027 passar, seguindo as regras de data-model.md "Design tokens" e contracts/tokens-json.md (research.md R8) · #7
- [X] T029 [US2] Rodar o gerador e versionar `app/lib/core/design_system/tokens/app_tokens.g.dart`, `app_spacing.g.dart` e `app_typography.g.dart` (FR-008) · #7
- [X] T030 [P] [US2] Escrever `app/test/core/design_system/theme/theme_preference_test.dart` com os valores de data-model.md `ThemePreference` (`system`, `gamer`, `cozy`), a resolução pelo brilho do sistema e a persistência da troca; devem falhar · #7
- [ ] T031 [US2] Implementar `app/lib/core/design_system/theme/app_theme.dart` e `theme_preference.dart` (controller Riverpod com `shared_preferences`, valores e chave de data-model.md `ThemePreference`) até T030 passar e aplicar o tema em `app/lib/app/app.dart` (FR-010, research.md R13); tema e controller prontos, a aplicação no `app.dart` entra com a T012 · #7
- [X] T032 [P] [US2] Implementar `app/lib/core/design_system/icons/app_icons.dart` com os 27 ícones da Tabler de docs/design/componentes.md e o golden em `app/test/goldens/design_system/icon_test.dart` · #8
- [ ] T033 [US2] Criar o catálogo em `app/widgetbook/` (`pubspec.yaml`, `lib/main.dart` com `widgetbook_generator`, add-on de tema Gamer e Cozy), com a página de fundamentos gerada dos tokens de T029 (cores com as tintas, tipografia, raios e espaçamento), e registrá-lo como membro do workspace em `pubspec.yaml` (research.md R10, FR-039) · #9

### Componentes

Cada tarefa segue contracts/design-system-component.md: golden test primeiro (variantes × 2 temas) em `app/test/goldens/design_system/`, widget no caminho de `docs/design/code-connect.md`, use case no Widgetbook com o link do Figma e linha do `code-connect.md` com status "Implementado".

- [X] T034 [P] [US2] Button (18 variantes) em `app/lib/core/design_system/components/app_button.dart` · #8
- [ ] T035 [P] [US2] TextField (8 variantes) em `app/lib/core/design_system/components/app_text_field.dart` · #8
- [ ] T036 [P] [US2] StatusChip (6 variantes) em `app/lib/core/design_system/components/status_chip.dart` · #8
- [ ] T037 [P] [US2] GameBadge (XP, Streak, Coins) em `app/lib/core/design_system/components/game_badge.dart` · #8
- [X] T038 [P] [US2] Avatar (6 variantes) em `app/lib/core/design_system/components/app_avatar.dart` · #8
- [ ] T039 [P] [US2] Star e RatingStars em `app/lib/core/design_system/components/rating_stars.dart` · #8
- [ ] T040 [P] [US2] ProgressBar (5 variantes) em `app/lib/core/design_system/components/app_progress_bar.dart` · #8
- [ ] T041 [P] [US2] GameCover (3 variantes) em `app/lib/core/design_system/components/game_cover.dart` · #8
- [ ] T042 [US2] GameCard (2 variantes, usa GameCover) em `app/lib/core/design_system/components/game_card.dart` · #8
- [ ] T043 [P] [US2] NavItem (4 variantes) em `app/lib/core/design_system/components/app_navigation.dart` · #8
- [ ] T044 [US2] BottomNavigation e SideNavigation (usam NavItem) em `app/lib/core/design_system/components/app_navigation.dart` · #8
- [X] T045 [P] [US2] TopBar (Main com "Trocar tema", notificações e avatar; Back) em `app/lib/core/design_system/components/top_bar.dart`, com os parâmetros `showThemeToggle`, `showNotifications` e `showAvatar` (padrão `true`, como as propriedades do Figma), callback `onThemeToggle` e ícone do tema ativo pelo brilho (lua no Gamer, sol no Cozy) · #8
- [ ] T046 [P] [US2] Toast (XP, Success, Error, Info) em `app/lib/core/design_system/components/app_toast.dart` · #8
- [ ] T047 [P] [US2] Sheet em `app/lib/core/design_system/components/app_sheet.dart` · #8

### Padrões

Mesmo contrato, em `app/lib/core/design_system/patterns/`.

- [ ] T048 [P] [US2] SectionHeader em `app/lib/core/design_system/patterns/section_header.dart` · #38
- [ ] T049 [P] [US2] NowPlayingCard em `app/lib/core/design_system/patterns/now_playing_card.dart` · #38
- [ ] T050 [P] [US2] ActivityItem em `app/lib/core/design_system/patterns/activity_item.dart` · #38
- [ ] T051 [P] [US2] EmptyState em `app/lib/core/design_system/patterns/empty_state.dart` · #38
- [ ] T052 [P] [US2] Skeleton (Line, Block, Circle, Cover) em `app/lib/core/design_system/patterns/skeleton.dart` · #38
- [ ] T053 [P] [US2] FilterChip em `app/lib/core/design_system/patterns/app_filter_chip.dart` · #38
- [ ] T054 [P] [US2] SelectionRow em `app/lib/core/design_system/patterns/selection_row.dart` · #38
- [ ] T055 [P] [US2] Stepper em `app/lib/core/design_system/patterns/app_stepper.dart` · #38
- [ ] T056 [P] [US2] Tooltip em `app/lib/core/design_system/patterns/app_tooltip.dart` · #38
- [ ] T057 [P] [US2] FavoriteToggle em `app/lib/core/design_system/patterns/favorite_toggle.dart` · #38
- [ ] T058 [P] [US2] AchievementBadge em `app/lib/core/design_system/patterns/achievement_badge.dart` · #38

### Integração

- [ ] T059 [US2] Escrever `app/test/core/design_system/accessibility_test.dart` cobrindo semântica, área de toque de 48 px, texto em 200% e `disableAnimations` em todos os componentes e padrões, e corrigir o que falhar (FR-015) · #38
- [ ] T060 [US2] Acrescentar a `app/test/features/health/presentation/health_screen_test.dart` os cenários 6 e 7 da US2 (tema inicial pelo brilho do sistema e troca persistida pelo botão do TopBar) e corrigir o que falhar · #7
- [ ] T061 [US2] Conferir `docs/design/code-connect.md` com uma linha por componente e padrão (padrões incluídos), com widget, golden test e status (FR-016) · #38

**Checkpoint**: US1 e US2 funcionam sozinhas

---

## Phase 5: User Story 3 - Qualidade garantida a cada PR (Priority: P3)

**Goal**: CI completo bloqueando o merge; publicação da web, do catálogo, do APK e do servidor de homologação com os controles de segurança

**Independent Test**: PR com erro de formatação bloqueado; merge publica web, catálogo e servidor (quickstart.md §6–7)

### Tests for User Story 3 ⚠️

- [ ] T062 [P] [US3] Teste unitário do limite por IP em `server/test/unit/core/rate_limit/rate_limiter_test.dart`: a requisição 61 na mesma janela é recusada, a janela seguinte libera e o IP vem do primeiro valor de `X-Forwarded-For` (research.md R7) · #39
- [ ] T063 [P] [US3] Teste de integração em `server/test/integration/core/error_response_test.dart`: erro inesperado devolve resposta genérica sem pilha no modo `staging` (FR-037) · #39

### Implementation for User Story 3

- [ ] T064 [US3] Implementar `server/lib/src/core/rate_limit/` e aplicá-lo a todos os endpoints até T062 passar (FR-036) · #39
- [ ] T065 [US3] Configurar o modo `staging` do servidor para que exceções não tratadas devolvam só o erro genérico do Serverpod, sem mensagem nem pilha, enviando o detalhe ao log, até T063 passar · #39
- [ ] T066 [US3] Completar `.github/workflows/ci.yml` com os jobs `tokens` (gerador + `git diff --exit-code`), golden e `coverage` (lcov de `lib/**/domain/**` do app e do servidor ≥ 80%), e adicionar ao `README.md` o badge de status do `ci.yml` na `main` (FR-009, FR-019, FR-020, FR-040) · #10
- [ ] T067 [P] [US3] Criar `server/Dockerfile` (build AOT, porta `PORT`, `--mode staging --apply-migrations`) e `server/config/staging.yaml` com host, banco e usuário do Neon, `sslmode` obrigatório, `redis.enabled: false` e sem senhas (contracts/ci-deploy.md, FR-031, FR-032) · #39
- [ ] T068 [US3] Criar `.github/workflows/deploy.yml` disparado pelo `ci.yml` verde na `main`: job `web` (app em `/` com `--base-href /buffd/`, `API_URL` e `SENTRY_DSN` de variáveis do repositório, Widgetbook em `/catalogo/`, publicação com `actions/deploy-pages` via OIDC) e job `android` (artefato `app-release.apk`, 30 dias), com permissões mínimas e actions fixadas por SHA (FR-021, FR-022, FR-035) · #10
- [ ] T069 [P] [US3] Criar `.github/dependabot.yml` para `pub` (cada pacote) e `github-actions` (FR-034) · #39
- [ ] T070 [US3] **(manual)** GitHub: Pages com origem "GitHub Actions"; ambiente `github-pages` restrito à `main`; secret scanning, push protection e alertas do Dependabot ativos; variável de repositório `API_URL` (FR-033, FR-034) · #39
- [ ] T071 [US3] **(manual)** Neon, plano gratuito sem cartão: projeto de homologação, banco `buffd`, papel `buffd_app` sem `CREATEROLE`/`CREATEDB`, senha gerada com 32+ caracteres; copiar o host para `server/config/staging.yaml` (FR-030, FR-032, FR-038) · #39
- [ ] T072 [US3] **(manual)** Render, plano gratuito sem cartão: Web Service com o `server/Dockerfile`, variáveis `SERVERPOD_PASSWORD_database` e `SERVERPOD_PASSWORD_serviceSecret`, auto-deploy "After CI checks pass" na `main`, health check em `/` (FR-029, FR-030, FR-033) · #39
- [ ] T073 [US3] **(manual)** Proteção da `main` com os checks obrigatórios `analyze`, `format`, `tokens`, `test-app`, `test-server` e `coverage` (FR-020, SC-004); o restante da proteção (histórico linear, push direto) segue na #4 · #10
- [ ] T074 [US3] Validar quickstart.md §6 e §7 na homologação (merge bloqueado com check falhando, HTTPS, portas 8081/8082 fechadas, banco recusando sem TLS, 429 no limite, nenhum segredo no histórico, nenhuma cobrança possível) e anotar o resultado no PR (SC-004, SC-005, SC-009, SC-010, SC-011) · #39

**Checkpoint**: US1–US3 funcionam; a homologação está no ar

---

## Phase 6: User Story 4 - Erros visíveis fora da máquina local (Priority: P4)

**Goal**: Erros do app e do servidor no Sentry sem dados sensíveis; logs estruturados no servidor

**Independent Test**: Erro de teste do app e do servidor aparecem no Sentry em até 5 minutos (quickstart.md §8)

### Tests for User Story 4 ⚠️

- [ ] T075 [P] [US4] Teste unitário da limpeza de eventos do servidor em `server/test/unit/core/monitoring/event_scrubber_test.dart` com os campos removidos de data-model.md `ErrorReport` (cabeçalhos, corpo, IP e chaves sensíveis) · #11
- [ ] T076 [P] [US4] Teste unitário da limpeza de eventos do app em `app/test/core/errors/event_scrubber_test.dart` com as mesmas regras de data-model.md `ErrorReport` · #11
- [ ] T077 [P] [US4] Teste unitário do formato de log em `server/test/unit/core/logging/json_logger_test.dart`: JSON com nível, horário, endpoint, duração, status e id da requisição, sem dados sensíveis · #11

### Implementation for User Story 4

- [ ] T078 [US4] Implementar `server/lib/src/core/monitoring/` (Sentry com `SENTRY_DSN` do ambiente, remoção dos campos de data-model.md `ErrorReport`, `environment: staging`, `release`, desligado sem DSN, erro de teste quando `SENTRY_TEST_ERROR=true` ao subir) até T075 passar (FR-023, FR-025, FR-026) · #11
- [ ] T079 [US4] Implementar `server/lib/src/core/logging/` com log JSON no stdout por requisição e erro até T077 passar (FR-024) · #11
- [ ] T080 [US4] Implementar `app/lib/core/errors/` (Sentry no `bootstrap.dart` com DSN de `--dart-define`, `sendDefaultPii: false`, remoção dos campos de data-model.md `ErrorReport`, `FlutterError.onError` e `PlatformDispatcher.onError`, erro de teste com `SENTRY_TEST_ERROR`) até T076 passar · #11
- [ ] T081 [US4] **(manual)** Sentry, plano Developer gratuito: projetos `buffd-app` e `buffd-server`, domínios permitidos do app restritos a `gitirana.github.io`, `SENTRY_DSN` no Render e como variável de repositório · #11
- [ ] T082 [US4] Validar quickstart.md §8 e anotar o resultado no PR (SC-006) · #11

**Checkpoint**: US1–US4 funcionam

---

## Phase 7: User Story 5 - Textos prontos para tradução (Priority: P5)

**Goal**: Nenhum texto visível fora do `app_pt.arb`, com verificação automática

**Independent Test**: Textos da tela de status vêm do pt-BR e a análise aponta texto literal (quickstart.md §2)

- [ ] T083 [P] [US5] Teste de widget em `app/test/l10n/pt_br_test.dart`: o app abre em `pt_BR` e os textos da `HealthScreen` correspondem às chaves de `app_pt.arb` · #37
- [ ] T084 [US5] Adicionar ao job `analyze` do `.github/workflows/ci.yml` o `flutter gen-l10n` com falha em mensagens não traduzidas ou chaves sem uso, e confirmar que a regra de texto literal de T009 roda no CI (FR-018) · #37

**Checkpoint**: Todas as histórias funcionam

---

## Phase 8: Polish & Cross-Cutting Concerns

- [ ] T085 [P] Escrever `docs/adr/0013-homologacao-gratuita.md` (Render, Neon, GitHub Pages, Redis desligado, limitações aceitas) a partir de research.md R1–R5 · #40
- [ ] T086 [P] Escrever `docs/adr/0014-monitoramento-e-logs.md` a partir de research.md R6 · #40
- [ ] T087 [P] Escrever `docs/adr/0015-tokens-e-verificacoes.md` a partir de research.md R8 e R11 · #40
- [ ] T088 Atualizar `README.md`: preparação do ambiente, como rodar app, servidor e testes, links da web e do catálogo publicados, linhas dos ADRs 0013–0015 (FR-027, FR-028) · #40
- [ ] T089 Atualizar `docs/roadmap.md` e `CHANGELOG.md` e registrar a 001 em `docs/interno/diario.md` e `docs/interno/estudo-de-caso.md` (local, fora do git) · #40
- [ ] T090 Rodar o quickstart.md completo num clone limpo e anotar no PR o tempo até o status "disponível" (SC-001) · #40

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (1)** → **Foundational (2)** → histórias
- **US1 (P1)**: domínio, dados e servidor dependem só da fase 2; a tela (T019, T025) depende de T031, T032, T034, T045, T051 e T052 da US2, porque segue os frames aprovados
- **US2 (P2)**: tokens, tema e componentes dependem só da fase 2; T060 depende de T025
- **US3 (P3)**: T062–T066 dependem da fase 2; a publicação (T067–T074) depende de US1 e, para o catálogo, de T033
- **US4 (P4)**: depende de US1; a validação (T082) depende da homologação (T072)
- **US5 (P5)**: depende de US1
- **Polish (8)**: depois das histórias

### Within Each User Story

- Testes antes e falhando
- Servidor: modelo → domínio → endpoint; app: domínio → dados → apresentação
- Componente: golden → widget → catálogo → `code-connect.md`

### Parallel Opportunities

- Fase 1: T002, T005, T006, T007
- Fase 2: T010, T011, T013 enquanto T008–T009 andam
- US1: T015–T018 juntos
- US2: todos os componentes e padrões marcados [P] depois de T029, T031 e T033
- US3: T062, T063, T067, T069
- US4: T075–T077
- Polish: T085–T087

---

## Parallel Example: User Story 2

```bash
Task: "Button (18 variantes) em app/lib/core/design_system/components/app_button.dart"
Task: "TextField (8 variantes) em app/lib/core/design_system/components/app_text_field.dart"
Task: "StatusChip (6 variantes) em app/lib/core/design_system/components/status_chip.dart"
Task: "Skeleton (Line, Block, Circle, Cover) em app/lib/core/design_system/patterns/skeleton.dart"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Fases 1 e 2
2. US1 (servidor e domínio) com os componentes de que a tela depende (T031, T032, T034, T045, T051, T052) → validar quickstart.md §1 localmente

### Incremental Delivery

1. US1: base ponta a ponta local
2. US2: design system e tema
3. US3: CI completo e homologação no ar
4. US4: monitoramento
5. US5: verificação de i18n
6. Polish: ADRs, README e documentação

---

## Notes

- Commits no padrão `[fundacao][TNNN #N]: descrição em inglês`
- Sem comentários no código; só tokens e componentes do design system nas telas
- Nenhuma tarefa está pronta sem os testes passando
