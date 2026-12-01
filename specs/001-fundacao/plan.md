# Implementation Plan: Fundação do projeto

**Branch**: `001-fundacao` | **Date**: 2026-12-01 | **Spec**: [spec.md](spec.md)

**Input**: Feature specification from `/specs/001-fundacao/spec.md`

## Summary

Criar o monorepo do Buffd (app Flutter, servidor Serverpod e cliente gerado) com a organização por feature e a feature `health` ponta a ponta; gerar os tokens do Flutter a partir de `docs/design/tokens/temas.json` e implementar os 16 componentes e 11 padrões do Figma com golden tests e catálogo no Widgetbook; tema inicial pelo sistema com troca no TopBar; i18n pt-BR; CI que bloqueia o merge; publicação a cada merge da web e do catálogo no GitHub Pages, do APK como artefato e do servidor no Render com banco no Neon; monitoramento com Sentry e logs estruturados; tudo em planos gratuitos e com os controles de segurança do FR-029 ao FR-038. Decisões em [research.md](research.md).

## Technical Context

**Language/Version**: Dart 3 e Flutter stable (versão fixada no `pubspec.yaml` da raiz e no CI); Serverpod na última versão estável no início da implementação, fixada.

**Primary Dependencies**: app: `flutter_riverpod` + `riverpod_annotation`/`riverpod_generator`, `go_router`, `shared_preferences`, `sentry_flutter`, `flutter_tabler_icons`, `flutter_localizations`/`intl`, `games_app_client`; servidor: `serverpod`, `sentry`; desenvolvimento: `melos`, `very_good_analysis`, `mocktail`, `alchemist`, `serverpod_test`, `widgetbook` + `widgetbook_annotation` + `widgetbook_generator`, `build_runner`.

**Storage**: PostgreSQL (Docker local, Neon na homologação); sem tabelas de negócio na 001. `shared_preferences` para a preferência de tema. Redis desligado (R3).

**Testing**: `test` + `mocktail` (domínio, teste antes do código), `flutter_test` (widget), `alchemist` (golden), `serverpod_test` com Postgres real (integração). Cobertura de `lib/**/domain/**` ≥ 80% no CI.

**Target Platform**: app em web, Android e iOS; servidor em container Linux (Render).

**Project Type**: mobile + web app com API própria, em monorepo Melos com pub workspaces.

**Performance Goals**: status do servidor visível em até 30 s mesmo com o servidor acordando; publicação completa em até 15 min após o merge (SC-005, SC-009).

**Constraints**: só planos gratuitos sem cobrança possível (FR-030); nenhum segredo no repositório nem no app; nenhum valor visual literal fora dos tokens; nenhum texto literal fora de `lib/l10n`; sem comentários no código.

**Scale/Scope**: 3 pacotes, 1 feature (`health`), 27 widgets do design system (16 componentes e 11 padrões) com goldens em 2 temas, 2 workflows, 1 ambiente publicado.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Princípio | Situação | Como |
| --- | --- | --- |
| I. Especificação antes do código | ✅ | spec, clarify e plan antes; tasks a seguir |
| II. Testes obrigatórios | ✅ | Domínio do `health`, rate limit, preferência de tema, gerador de tokens e verificações com teste antes; goldens de todos os widgets; integração com Postgres real; cobertura ≥ 80% bloqueia o merge |
| III. Organização por feature | ✅ | `features/health` no app e no servidor com arquivo público; violação detectada por `tool/check_conventions.dart` |
| IV. Servidor é a fonte da verdade | ✅ | Sem regras de gamificação na 001; compatibilidade decidida pelo `apiVersion` do servidor |
| V. Registro offline-first | ➖ | Sem registro de jogatina na 001; `drift` e a fila offline entram na 004 |
| VI. Privacidade por padrão | ✅ | Sem dados pessoais; Sentry com `sendDefaultPii: false` e remoção de campos sensíveis; segredos só no Render |
| VII. Simplicidade | ✅ | Dependências novas justificadas abaixo; Redis desligado; scripts próprios no lugar de plugins de lint |
| VIII. Design antes do plano | ✅ | Componentes aprovados no Figma; tela de status do `health` com os 4 estados em celular e web, nos temas Gamer e Cozy, aprovada em 2026-12-01; TopBar ajustado em D0 |
| IX. Fonte única de tokens e componentes | ✅ | Tokens gerados do arquivo exportado com verificação no CI; nomes do Figma; goldens, Widgetbook e `code-connect.md` |
| X. Documentação contínua | ✅ | ADRs novos, README, diário, estudo de caso, roadmap e CHANGELOG nas tarefas finais |
| Restrições técnicas | ✅ | Flutter, Riverpod com geração, go_router, Serverpod, PostgreSQL, Melos, very_good_analysis, Widgetbook. Redis segue na stack, desligado até uma feature precisar; `freezed` e `drift` entram quando houver modelo ou persistência que os peça |

**Justificativa das dependências novas (princípio VII)**

| Dependência | Por quê |
| --- | --- |
| `shared_preferences` | Menor persistência local para a preferência de tema (FR-010) |
| `sentry_flutter`, `sentry` | Monitoramento exigido pela RNF19 |
| `flutter_tabler_icons` | Ícones do ADR 0011 com os mesmos nomes |
| `alchemist` | Goldens estáveis entre máquinas (ADR 0007) |
| `widgetbook*` | Catálogo exigido pela constitution |
| `serverpod_test`, `mocktail` | Testes do ADR 0007 |

**Re-check pós-design**: ✅ sem violações novas. O data model não cria tabelas, os contratos não expõem dados sensíveis e o pipeline não guarda segredos.

## Project Structure

### Documentation (this feature)

```text
specs/001-fundacao/
├── spec.md
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── health-endpoint.md
│   ├── tokens-json.md
│   ├── design-system-component.md
│   └── ci-deploy.md
├── checklists/requirements.md
└── tasks.md              (/speckit-tasks)
```

### Source Code (repository root)

```text
pubspec.yaml                          workspace + melos
analysis_options.yaml                 very_good_analysis
.github/
├── workflows/ci.yml
├── workflows/deploy.yml
└── dependabot.yml
packages/
├── games_app_server/
│   ├── Dockerfile
│   ├── docker-compose.yaml           postgres de teste (desenvolvimento usa o embutido)
│   ├── config/{development,test,staging}.yaml   redis.enabled: false
│   ├── lib/server.dart
│   ├── lib/src/core/
│   │   ├── rate_limit/
│   │   ├── logging/
│   │   └── monitoring/
│   ├── lib/src/features/health/
│   │   ├── endpoints/health_endpoint.dart
│   │   ├── domain/
│   │   ├── data/
│   │   └── models/health_check_result.spy.yaml
│   └── test/{unit,integration}/features/health/
├── games_app_client/                 gerado
└── games_app_flutter/
    ├── assets/fonts/                 Chakra Petch, Inter, Fredoka, Nunito
    ├── tool/generate_tokens.dart
    ├── tool/check_conventions.dart
    ├── lib/
    │   ├── main.dart
    │   ├── app/{app,bootstrap,router}.dart
    │   ├── l10n/app_pt.arb
    │   ├── core/
    │   │   ├── design_system/
    │   │   │   ├── tokens/           *.g.dart gerados
    │   │   │   ├── theme/            AppTheme, ThemePreference
    │   │   │   ├── icons/app_icons.dart
    │   │   │   ├── components/       16 componentes
    │   │   │   └── patterns/         11 padrões
    │   │   ├── network/              cliente Serverpod e API_URL
    │   │   └── errors/               Sentry e tratamento global
    │   └── features/health/
    │       ├── data/
    │       ├── domain/
    │       ├── presentation/
    │       └── health.dart
    ├── test/
    │   ├── features/health/{domain,data,presentation}/
    │   ├── core/design_system/
    │   ├── tool/
    │   └── goldens/design_system/
    └── widgetbook/                   app do catálogo
docs/adr/
├── 0013-homologacao-gratuita.md      Render, Neon, GitHub Pages, sem Redis
├── 0014-monitoramento-e-logs.md      Sentry e logs estruturados
└── 0015-tokens-e-verificacoes.md     gerador de tokens e check_conventions
```

**Structure Decision**: Segue `docs/architecture/estrutura-de-pastas.md`, com dois ajustes que entram no mesmo PR da estrutura: i18n em `lib/l10n` (como no `CLAUDE.md`), e `patterns/`, `theme/` e `icons/` dentro de `core/design_system`. O catálogo é um app Flutter separado em `packages/games_app_flutter/widgetbook/`, membro do workspace.

## Ordem de implementação

1. Monorepo, servidor e cliente gerados, domínio e dados da feature `health` (US1); a tela entra depois dos componentes de que depende (passo 4).
2. Verificações (`check_conventions`), i18n e CI de PR (US3 parcial, US5), para que todo o resto já nasça verificado.
3. Gerador de tokens, tema, fontes e ícones (US2).
4. Componentes e padrões com goldens e catálogo, em lotes por dependência: Icon → Button, TextField, StatusChip, GameBadge, Avatar, Star/RatingStars, ProgressBar → GameCover, GameCard, NavItem, BottomNavigation, SideNavigation, TopBar, Toast, Sheet → padrões (US2).
5. Homologação: Render, Neon, deploy da web, do catálogo e do APK, e configurações de segurança (US3, FR-029 a FR-038).
6. Sentry e logs estruturados (US4).
7. ADRs, README, `code-connect.md`, `estrutura-de-pastas.md`, diário, estudo de caso, roadmap e CHANGELOG.

## Tarefas manuais (fora do código)

Exigem acesso às contas do autor e entram no `tasks.md` como tarefas de configuração com checklist: criar o serviço no Render, o projeto e o usuário no Neon, os projetos no Sentry, ativar GitHub Pages, secret scanning, push protection e Dependabot, e conferir que nenhuma plataforma tem cartão ou cobrança ativa.

## Complexity Tracking

Sem violações da constitution a justificar.
