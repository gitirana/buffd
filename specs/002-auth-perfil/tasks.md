---

description: "Task list for 002-auth-perfil"
---

# Tasks: Conta e perfil

**Input**: Design documents from `/specs/002-auth-perfil/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/, quickstart.md

**Tests**: Obrigatórios (constitution, princípio II). No domínio, o teste é escrito antes e precisa falhar antes da implementação. Endpoints têm teste de integração com Postgres real; telas têm teste de widget e golden nos temas Gamer e Cozy.

**Organization**: Tarefas agrupadas por história de usuário da spec.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Pode rodar em paralelo (arquivos diferentes, sem dependência pendente)
- **[Story]**: História da spec (US1–US5)
- Caminhos relativos à raiz do repositório; `app/` = `packages/buffd_flutter/`, `server/` = `packages/buffd_server/`
- Tarefas marcadas **(manual)** exigem acesso às contas do autor e são feitas fora do código, seguindo o checklist da própria tarefa
- Telas seguem os frames da seção "Design" da spec, só com componentes do design system e textos em `app/lib/l10n/app_pt.arb`

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Componentes do D0, dependências e segredos

- [X] T001 Levar ao repositório os componentes do D0 da 002 já implementados (SocialButton, StatItem, FavoriteSlot, UserRow, Checkbox, PageIndicator, Switch, ListRow, Tabs, Callout e Button Danger em `app/lib/core/design_system/`), conferindo golden nos dois temas, use case no Widgetbook e linha em `docs/design/code-connect.md`, com `melos run analyze`, `melos run test` e `melos run test:golden` verdes · #62
- [X] T002 Adicionar ao `server/pubspec.yaml` `serverpod_auth_core_server` 4.1.2, `serverpod_auth_idp_server` 4.1.2, `image` e `http`, e rodar `serverpod generate` (plan.md, Technical Context) · #64
- [X] T003 [P] Adicionar ao `app/pubspec.yaml` `serverpod_auth_core_flutter` 4.1.2, `serverpod_auth_idp_flutter` 4.1.2, `flutter_web_auth_2`, `image_picker`, `crop_your_image` e `freezed` com `freezed_annotation`, e configurar o esquema `buffd://` no Android e no iOS (research.md R7, R8) · #64
- [X] T004 [P] Acrescentar a `server/config/passwords.example.yaml` as chaves do research.md R17 com valores vazios e documentar no README quais são obrigatórias para rodar localmente (`emailSecretHashPepper`, `serverSideSessionKeyHashPepper`) · #64

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Autenticação base no servidor e sessão no app; bloqueia todas as histórias

### Tests ⚠️

- [ ] T005 [P] Teste unitário da regra de idade em `server/test/unit/features/auth/domain/age_policy_test.dart`: menos de 13 recusa, 13 a 17 é menor, 18 ou mais é adulto, na data de hoje (data-model.md `Account.birthDate`, FR-012) · #65
- [ ] T006 [P] Teste unitário das versões vigentes em `server/test/unit/features/auth/domain/legal_versions_test.dart`: aceite pendente quando falta a versão vigente de `terms` ou `privacy` (data-model.md `TermsAcceptance.document`, `TermsAcceptance.version`, FR-003, FR-004) · #65
- [ ] T007 [P] Teste unitário do envio de e-mail em `server/test/unit/features/auth/data/brevo_mailer_test.dart` com cliente HTTP falso: corpo da API do Brevo para código de cadastro e de recuperação com o link `/nova-senha?request=...&code=...`, e registro no log quando não há `brevoApiKey` (research.md R6, contracts/auth-endpoints.md, "E-mails enviados") · #65
- [ ] T008 Teste de integração em `server/test/integration/features/auth/session_test.dart`: sessão vale após 29 dias sem uso, deixa de valer após 31, é renovada a cada chamada e `signOutEverywhere` revoga todas (research.md R5, FR-005, FR-006) · #65

### Implementation

- [ ] T009 Inicializar os serviços de autenticação em `server/lib/server.dart`: `ServerSideSessions` com inatividade de 30 dias e sem prazo absoluto, peppers lidos do `passwords.yaml`, provedores ativos só quando a configuração existe; gerar a migração dos módulos com `serverpod create-migration` (research.md R1, R5, R16) · #65
- [ ] T010 [P] Criar os enums de data-model.md (`Platform`, `ProfileVisibility`, `LegalDocument`, `ReportReason`, `ReportStatus`, `LoginMethod`) em `server/lib/src/features/{auth,profile,safety}/models/*.spy.yaml` · #65
- [ ] T011 Criar os modelos `Account` e `TermsAcceptance` em `server/lib/src/features/auth/models/` com os campos e índices de data-model.md (`Account.authUserId`, `Account.birthDate`, `TermsAcceptance.authUserId`, `TermsAcceptance.document`, `TermsAcceptance.version`, `TermsAcceptance.acceptedAt`) e gerar a migração · #65
- [ ] T012 Implementar `server/lib/src/features/auth/domain/age_policy.dart` e `legal_versions.dart` até T005 e T006 passarem, com as versões vigentes como constantes do servidor (research.md R11, R12) · #65
- [ ] T013 Implementar `server/lib/src/features/auth/data/brevo_mailer.dart` até T007 passar · #65
- [ ] T014 Implementar `authConfig.enabledMethods` e `session.signOut`/`session.signOutEverywhere` em `server/lib/src/features/auth/endpoints/` até T008 passar (contracts/auth-endpoints.md, "Provedores ativos" e "Sessão") · #65
- [ ] T015 Criar `app/lib/core/auth/` com o gerenciador de sessão do `serverpod_auth_core_flutter` ligado ao cliente de `core/network`, um provider do estado de autenticação (sem sessão, com aceite pendente, sem perfil, pronto) e teste em `app/test/core/auth/auth_state_test.dart` escrito antes · #66
- [ ] T016 Reorganizar `app/lib/app/router.dart` com rotas públicas e guarda: sem sessão vai para Boas-vindas, aceite pendente para Novo aceite de termos, sem perfil para a configuração inicial, pronto para o Início; o Início usa o shell com BottomNavigation e o estado vazio do frame `Tela/006/Inicio/Inicio/Vazio/Mobile` (seção Design da spec) até a spec 006; teste em `app/test/app/router_test.dart` · #66

**Checkpoint**: servidor com auth e sessão de 30 dias; app redireciona conforme o estado da conta

---

## Phase 3: User Story 1 - Criar conta com e-mail e começar a usar (Priority: P1) 🎯 MVP

**Goal**: Cadastro por e-mail com consentimento, confirmação por código, configuração inicial, entrar, sessão e recuperação de senha

**Independent Test**: quickstart.md §1 e §2

### Tests for User Story 1 ⚠️

- [ ] T017 [P] [US1] Teste unitário do nome de usuário em `server/test/unit/features/profile/domain/username_test.dart`: formato e tamanho válidos, comparação sem maiúsculas, sugestões livres para um nome ocupado (data-model.md `Profile.username`, `Profile.usernameLower`, FR-014) · #67
- [ ] T018 [P] [US1] Teste unitário da visibilidade inicial em `server/test/unit/features/profile/domain/initial_visibility_test.dart`: privado de 13 a 17 anos e público a partir de 18 (data-model.md `Profile.visibility`, FR-021) · #67
- [ ] T019 [US1] Teste de integração do cadastro em `server/test/integration/features/auth/email_registration_test.dart`: idade menor que 13 recusada sem dado salvo, versões dos termos diferentes das vigentes recusadas, código errado recusado, código certo cria `Account` e duas linhas de `TermsAcceptance`, e-mail já cadastrado responde igual sem enviar código (contracts/auth-endpoints.md, "E-mail", FR-001, FR-003, FR-008, FR-012) · #67
- [ ] T020 [US1] Teste de integração de login e recuperação em `server/test/integration/features/auth/email_login_test.dart`: credencial errada genérica, bloqueio após 5 falhas em 15 min, recuperação com mesma resposta para e-mail inexistente e troca de senha que revoga todas as sessões (FR-007, FR-008, FR-009) · #67
- [ ] T021 [US1] Teste de integração do perfil inicial em `server/test/integration/features/profile/profile_create_test.dart`: `checkUsername`, `create` com plataformas, nome ocupado com sugestões, concorrência no mesmo nome e `mine` nulo antes da configuração (contracts/profile-endpoints.md, "Configuração inicial", FR-013, FR-014) · #67
- [ ] T022 [P] [US1] Testes de domínio do app em `app/test/features/auth/domain/` para as validações de formulário (e-mail, senha com 8 caracteres, data de nascimento, aceite obrigatório) com as mensagens do design · #68

### Implementation for User Story 1

- [ ] T023 [US1] Criar os modelos `Profile` e `ProfilePlatform` em `server/lib/src/features/profile/models/` com os campos e índices de data-model.md (`Profile.authUserId`, `Profile.username`, `Profile.usernameLower`, `Profile.bio`, `Profile.avatarPath`, `Profile.visibility`, `ProfilePlatform.profileId`, `ProfilePlatform.platform`) e gerar a migração · #67
- [ ] T024 [US1] Implementar `server/lib/src/features/profile/domain/username.dart` e `initial_visibility.dart` até T017 e T018 passarem · #67
- [ ] T025 [US1] Implementar o endpoint de e-mail em `server/lib/src/features/auth/endpoints/email_idp_endpoint.dart` estendendo a base do módulo: `startRegistration` com data de nascimento e versões aceitas presas ao pedido, gravação de `Account` e `TermsAcceptance` em `onAfterAccountCreated`, envio pelo `BrevoMailer` e limite de 5 falhas em 15 min, até T019 e T020 passarem · #67
- [ ] T026 [US1] Implementar `profile.checkUsername`, `profile.create` e `profile.mine` em `server/lib/src/features/profile/endpoints/profile_endpoint.dart` até T021 passar · #67
- [ ] T027 [P] [US1] Criar em `app/lib/features/auth/data/` o repositório de autenticação por e-mail sobre o cliente gerado, com os erros traduzidos para estados do domínio · #68
- [ ] T028 [US1] Implementar `app/lib/features/auth/domain/` até T022 passar · #68
- [ ] T029 [P] [US1] Tela Boas-vindas (3 passos com PageIndicator) em `app/lib/features/auth/presentation/welcome_page.dart` com teste de widget e golden · #68
- [ ] T030 [US1] Tela Criar conta (padrão, carregando, consentimento pendente, idade mínima) em `app/lib/features/auth/presentation/sign_up_page.dart` com teste de widget e golden · #68
- [ ] T031 [US1] Tela Confirmar e-mail (padrão, código incorreto ou expirado, carregando, reenviar código) em `app/lib/features/auth/presentation/confirm_email_page.dart` com teste de widget e golden · #68
- [ ] T032 [US1] Tela Entrar (padrão, carregando, erro, bloqueio temporário) em `app/lib/features/auth/presentation/sign_in_page.dart` com teste de widget e golden · #68
- [ ] T033 [US1] Telas Recuperar senha (pedido, enviado, link expirado) e Nova senha (padrão, senha curta, salvando), com a rota `/nova-senha` lendo `request` e `code` da URL ou do esquema `buffd://`, em `app/lib/features/auth/presentation/` com testes de widget e goldens (research.md R2, R8) · #68
- [ ] T034 [US1] Configuração inicial (nome com verificação e sugestões, plataformas, tema salvo na preferência local da 001) em `app/lib/features/profile/presentation/onboarding/` e repositório em `app/lib/features/profile/data/`, retomando o passo pendente ao reabrir o app, com testes de widget e goldens · #69
- [ ] T035 [US1] Validar quickstart.md §1 e §2 localmente e anotar o tempo do cadastro no PR (SC-001, SC-003, SC-004) · #69

**Checkpoint**: conta por e-mail criada, confirmada, com perfil inicial; entrar, sessão e recuperação funcionando

---

## Phase 4: User Story 2 - Entrar com Google, Apple, Discord ou Steam (Priority: P2)

**Goal**: Cadastro e login pelos quatro provedores, sem contas duplicadas

**Independent Test**: quickstart.md §3

### Tests for User Story 2 ⚠️

- [ ] T036 [P] [US2] Teste unitário do Discord em `server/test/unit/features/auth/data/discord_idp_test.dart` com cliente HTTP falso: URL com PKCE e `state`, troca do código, leitura de `/users/@me`, `state` inválido recusado (research.md R3) · #70
- [ ] T037 [P] [US2] Teste unitário da Steam em `server/test/unit/features/auth/data/steam_idp_test.dart` com cliente HTTP falso: URL do OpenID, `check_authentication` válido aceita o SteamID64 do `claimed_id`, resposta inválida ou `claimed_id` de outro domínio recusados (research.md R4) · #70
- [ ] T038 [US2] Teste de integração em `server/test/integration/features/auth/social_login_test.dart`: primeira entrada sem data de nascimento e aceites falha com `RegistrationDataRequiredException`, com eles cria `Account`; segunda entrada não pede dados; e-mail verificado de outra conta falha com `AccountLinkRequiredException`; Steam cria conta sem e-mail (contracts/auth-endpoints.md, FR-002, FR-010, FR-011) · #70

### Implementation for User Story 2

- [ ] T039 [US2] Criar os modelos `DiscordAccount` e `SteamAccount` em `server/lib/src/features/auth/models/` com os campos e índices de data-model.md (`DiscordAccount.authUserId`, `DiscordAccount.providerUserId`, `DiscordAccount.displayName`, `DiscordAccount.email`, `SteamAccount.authUserId`, `SteamAccount.providerUserId`, `SteamAccount.displayName`) e gerar a migração · #70
- [ ] T040 [US2] Implementar `DiscordIdp` em `server/lib/src/features/auth/data/discord_idp.dart` no formato do `GitHubIdp` do módulo até T036 passar · #70
- [ ] T041 [US2] Implementar `SteamIdp` em `server/lib/src/features/auth/data/steam_idp.dart`, com o nome público pelo `GetPlayerSummaries`, até T037 passar · #70
- [ ] T042 [US2] Implementar os endpoints de Google, Apple, Discord e Steam em `server/lib/src/features/auth/endpoints/` com a regra de dados de cadastro na primeira entrada e de ligação por e-mail verificado, até T038 passar · #70
- [ ] T043 [US2] No app, ligar os SocialButtons de Criar conta e Entrar aos provedores ativos (`authConfig.enabledMethods`): Google e Apple pelo `serverpod_auth_idp_flutter`, Discord e Steam pelo `flutter_web_auth_2`; em Criar conta, o provedor exige data e aceite preenchidos; em Entrar, identidade nova leva a Criar conta com Toast Info para completar data e aceite (spec US2, cenário 5); e-mail já usado pede a senha da conta existente, em `app/lib/features/auth/`, com testes de widget · #71
- [ ] T044 [US2] **(manual)** Google Cloud: clientes OAuth de web, Android e iOS com as origens e retornos do app publicado; client IDs públicos no `--dart-define` do `deploy.yml` e segredo no `passwords.yaml` e no Render · #72
- [ ] T045 [US2] **(manual)** Discord Developer Portal: aplicação "Buffd" com os retornos da web publicada e de `buffd://`, `discordClientId` e `discordClientSecret` no Render · #72
- [ ] T046 [US2] **(manual)** Steam: chave da Web API (`steamWebApiKey`) no Render · #72
- [ ] T047 [US2] **(manual)** Apple: só quando o autor criar a conta do Apple Developer Program; Service ID, chave e retorno configurados e variáveis `apple*` no Render (research.md R16) · #72

**Checkpoint**: provedores configurados aparecem e criam ou acham a conta certa

---

## Phase 5: User Story 3 - Meu perfil (Priority: P3)

**Goal**: Perfil próprio com avatar, bio, plataformas, espaços de favoritos e estatísticas, e edição

**Independent Test**: quickstart.md §4

### Tests for User Story 3 ⚠️

- [ ] T048 [P] [US3] Teste unitário do avatar em `server/test/unit/features/profile/data/avatar_processor_test.dart`: JPEG com EXIF de localização sai em 512 × 512 sem metadados; formato fora de JPEG, PNG e WebP e arquivo acima de 5 MB recusados (research.md R9, FR-016) · #73
- [ ] T049 [P] [US3] Teste unitário das estatísticas em `server/test/unit/features/profile/domain/profile_stats_test.dart`: zeros e nota nula sem registros (research.md R15, FR-019) · #73
- [ ] T050 [US3] Teste de integração em `server/test/integration/features/profile/profile_update_test.dart`: `update` com nome ocupado, bio acima do limite de data-model.md `Profile.bio`, troca de plataformas, `uploadAvatar` com nome de arquivo novo a cada troca e o antigo apagado, `removeAvatar` (contracts/profile-endpoints.md, "Meu perfil e edição") · #73

### Implementation for User Story 3

- [ ] T051 [US3] Implementar `server/lib/src/features/profile/data/avatar_processor.dart` e o armazenamento em banco do Serverpod com a rota pública `/avatars/` até T048 passar · #73
- [ ] T052 [US3] Implementar `server/lib/src/features/profile/domain/profile_stats.dart` até T049 passar e incluir `stats` no `ProfileView` · #73
- [ ] T053 [US3] Implementar `profile.update`, `profile.uploadAvatar` e `profile.removeAvatar` em `server/lib/src/features/profile/endpoints/profile_endpoint.dart` até T050 passar · #73
- [ ] T054 [US3] Tela Meu perfil (padrão, conta nova com espaços de favoritos vazios e estatísticas zeradas, carregando, erro) em `app/lib/features/profile/presentation/my_profile_page.dart` com teste de widget e golden · #74
- [ ] T055 [US3] Tela Editar perfil (padrão, bio longa, salvando, erro; escolha e recorte da foto com `image_picker` e `crop_your_image`; texto mantido quando falha sem internet) em `app/lib/features/profile/presentation/edit_profile_page.dart` com teste de widget e golden · #74

**Checkpoint**: perfil próprio completo e editável

---

## Phase 6: User Story 4 - Perfil de outra pessoa, privacidade, bloqueio e denúncia (Priority: P4)

**Goal**: Ver perfis de outras pessoas conforme a privacidade, bloquear e denunciar

**Independent Test**: quickstart.md §5

### Tests for User Story 4 ⚠️

- [ ] T056 [P] [US4] Teste unitário da regra de bloqueio em `server/test/unit/features/safety/domain/block_policy_test.dart`: bloqueio em qualquer sentido esconde o perfil, bloquear a si mesmo é recusado (data-model.md `Block.blockerId`, `Block.blockedId`, FR-023) · #75
- [ ] T057 [P] [US4] Teste unitário da projeção do perfil em `server/test/unit/features/profile/domain/profile_projection_test.dart`: perfil privado visto por outra pessoa só com nome, avatar e visibilidade (FR-022) · #75
- [ ] T058 [US4] Teste de integração em `server/test/integration/features/safety/safety_test.dart`: `byUsername` com perfil público, privado, inexistente e bloqueado em cada sentido respondendo a mesma `ProfileUnavailableException`; `block`, `unblock` e `blocked`; `report` repetido com `alreadyReported` e detalhes acima do limite de data-model.md `Report.details` recusados (contracts/profile-endpoints.md, contracts/account-endpoints.md, "Bloqueio" e "Denúncia", FR-026) · #75

### Implementation for User Story 4

- [ ] T059 [US4] Criar os modelos `Block` e `Report` em `server/lib/src/features/safety/models/` com os campos e índices de data-model.md (`Block.blockerId`, `Block.blockedId`, `Block.createdAt`, `Report.reporterId`, `Report.reportedId`, `Report.reportedUsername`, `Report.reason`, `Report.details`, `Report.status`) e gerar a migração · #75
- [ ] T060 [US4] Implementar `server/lib/src/features/safety/domain/block_policy.dart` e a projeção em `server/lib/src/features/profile/domain/profile_projection.dart` até T056 e T057 passarem; o perfil consulta a regra pelo arquivo público da feature `safety` · #75
- [ ] T061 [US4] Implementar `profile.byUsername` e `server/lib/src/features/safety/endpoints/safety_endpoint.dart` até T058 passar · #75
- [ ] T062 [US4] Tela Perfil de outro usuário (público, privado, indisponível, carregando, erro) com as ações de bloquear e denunciar em `app/lib/features/profile/presentation/user_profile_page.dart` com teste de widget e golden · #76
- [ ] T063 [US4] Folha Denunciar (motivos, detalhes, enviando, enviado, já denunciado) em `app/lib/features/profile/presentation/report_sheet.dart` com teste de widget e golden · #76

**Checkpoint**: privacidade, bloqueio e denúncia valendo em até 5 s (SC-005)

---

## Phase 7: User Story 5 - Configurações e exclusão da conta (Priority: P5)

**Goal**: Configurações da conta, formas de entrar, aparência, privacidade, bloqueados, termos, sair de todos e exclusão

**Independent Test**: quickstart.md §6

### Tests for User Story 5 ⚠️

- [ ] T064 [P] [US5] Teste unitário em `server/test/unit/features/account/domain/login_methods_test.dart`: desligar a última forma recusado, senha só para conta com e-mail, confirmação de identidade com mais de 5 minutos recusada (contracts/account-endpoints.md, "Formas de entrar", FR-011a, FR-011b) · #78
- [ ] T065 [US5] Teste de integração em `server/test/integration/features/account/legal_test.dart`: `legal.pending` depois de mudar a versão vigente, demais endpoints respondendo `TermsAcceptanceRequiredException`, `legal.accept` libera (FR-004) · #78
- [ ] T066 [US5] Teste de integração em `server/test/integration/features/account/login_methods_test.dart`: listar, ligar, desligar e `setPassword`, com `IdentityInUseException` e `LastLoginMethodException` · #78
- [ ] T067 [US5] Teste de integração em `server/test/integration/features/account/delete_account_test.dart`: depois de `account.delete`, nenhuma linha com o id da conta em `account`, `profile`, `profile_platform`, `terms_acceptance`, `block`, `discord_account`, `steam_account` nem nas tabelas do módulo; nenhum avatar no armazenamento; sessões revogadas; denúncias feitas pela conta mantidas com `Report.reporterId` nulo e denúncias contra ela com `Report.reportedId` nulo e `Report.reportedUsername` como "conta excluída" (data-model.md `Report.reporterId`, `Report.reportedId`, `Report.reportedUsername`, research.md R14, FR-030, FR-031, SC-006) · #78

### Implementation for User Story 5

- [ ] T068 [US5] Implementar `legal.current`, `legal.pending`, `legal.accept` e a verificação de aceite vigente em todos os endpoints autenticados, em `server/lib/src/features/account/`, até T065 passar · #78
- [ ] T069 [US5] Implementar `server/lib/src/features/account/domain/login_methods.dart` e os endpoints de formas de entrar até T064 e T066 passarem · #78
- [ ] T070 [US5] Implementar `account.delete` em uma transação, anonimizando as denúncias como em data-model.md `Report.reporterId`, `Report.reportedId` e `Report.reportedUsername`, com o avatar apagado em seguida, até T067 passar · #78
- [ ] T071 [US5] Tela Configurações (com a folha "Sair de todos os aparelhos?" e "Sair") em `app/lib/features/account/presentation/settings_page.dart` com teste de widget e golden · #79
- [ ] T072 [US5] Tela Formas de entrar (padrão, ligando, última forma ativa, provedor já usado, erro) em `app/lib/features/account/presentation/login_methods_page.dart` com teste de widget e golden · #79
- [ ] T073 [P] [US5] Telas Aparência (Gamer, Cozy, sistema, na preferência local da 001) e Privacidade (público e privado por `profile.setVisibility`) em `app/lib/features/account/presentation/` com testes de widget e goldens (FR-021, FR-027) · #79
- [ ] T074 [P] [US5] Tela Usuários bloqueados (padrão, vazio) em `app/lib/features/account/presentation/blocked_users_page.dart` com teste de widget e golden (FR-024) · #79
- [ ] T075 [US5] Tela Excluir conta (padrão, senha incorreta, excluindo, volta a Boas-vindas) em `app/lib/features/account/presentation/delete_account_page.dart` com teste de widget e golden · #79
- [ ] T076 [US5] Tela Novo aceite de termos (celular e web, links para os documentos, aceite obrigatório, sair da conta) em `app/lib/features/auth/presentation/terms_update_page.dart` com teste de widget e golden; o item "Termos e política de privacidade" das configurações abre os mesmos links (FR-004, FR-028) · #79

**Checkpoint**: configurações completas e LGPD atendida (consentimento versionado e exclusão)

---

## Phase 8: Polish & Cross-Cutting Concerns

- [ ] T077 [P] Escrever `docs/adr/0016-autenticacao.md` a partir de research.md R1–R5, R16 e R17 e acrescentar a linha no README · #80
- [ ] T078 **(manual)** Escrever os textos dos termos de uso e da política de privacidade em `docs/legal/termos.md` e `docs/legal/privacidade.md` (autor) · #80
- [ ] T079 Publicar `docs/legal/` no GitHub Pages pelo `.github/workflows/deploy.yml` em `/buffd/termos/` e `/buffd/privacidade/` e apontar `legal.current` para essas URLs (research.md R12) · #80
- [ ] T080 **(manual)** Brevo: conta gratuita sem cartão, remetente verificado e `brevoApiKey` no Render; demais chaves do research.md R17 e peppers novos gerados no Render · #80
- [ ] T081 Validar quickstart.md completo na homologação e anotar o resultado no PR · #80
- [ ] T082 Registrar no quickstart.md o procedimento manual de análise de denúncias (consulta ao banco, troca do avatar impróprio pelo padrão e mudança de `Report.status`) e atualizar o README (como rodar com as chaves locais), `docs/roadmap.md`, `CHANGELOG.md`, `docs/interno/diario.md` e `docs/interno/estudo-de-caso.md` · #80

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (1)** → **Foundational (2)** → histórias
- **US1 (P1)**: depende da fase 2
- **US2 (P2)**: depende de US1 (Criar conta, Entrar e configuração inicial)
- **US3 (P3)**: depende de US1 (perfil criado)
- **US4 (P4)**: depende de US3 (projeção do perfil)
- **US5 (P5)**: depende de US1; Formas de entrar (T069, T072) depende de US2; Privacidade (T073) e Usuários bloqueados (T074) dependem de US4
- **Polish (8)**: T077, T078 e T080 podem andar em paralelo com as histórias; T079 e T081 depois de US5

### Within Each User Story

- Testes antes e falhando
- Servidor: modelo → domínio → endpoint; app: domínio → dados → apresentação
- Tela: teste de widget e golden nos dois temas junto da tela

### Parallel Opportunities

- Fase 1: T003 e T004 enquanto T002 anda
- Fase 2: T005, T006, T007 e T010
- US1: T017, T018 e T022; depois T027 e T029
- US2: T036 e T037; T044–T046 a qualquer momento
- US3: T048 e T049
- US4: T056 e T057
- US5: T064; depois T073 e T074
- Polish: T077, T078 e T080

---

## Parallel Example: User Story 1

```bash
Task: "Teste do nome de usuário em server/test/unit/features/profile/domain/username_test.dart"
Task: "Teste da visibilidade inicial em server/test/unit/features/profile/domain/initial_visibility_test.dart"
Task: "Testes de domínio do app em app/test/features/auth/domain/"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Fases 1 e 2
2. US1 → validar quickstart.md §1 e §2 localmente

### Incremental Delivery

1. US1: conta por e-mail e perfil inicial
2. US2: provedores sociais, conforme as contas de cada provedor ficam prontas
3. US3: perfil próprio completo
4. US4: perfis de outras pessoas e segurança
5. US5: configurações e LGPD
6. Polish e validação na homologação

---

## Notes

- Cada tarefa vira uma sub-issue do épico #13 ou entra num grupo coeso de tarefas
- Commits no padrão `[auth-perfil][TNNN #N]: descrição em inglês`
- Sem comentários no código, só tokens e componentes do design system, textos em `lib/l10n`
