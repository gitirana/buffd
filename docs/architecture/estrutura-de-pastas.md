# Estrutura de pastas

Monorepo gerenciado com Melos. A divisão por feature vale para o app e para o servidor ([ADR 0003](../adr/0003-organizacao-por-feature.md)).

## Raiz

```
buffd/
├── .github/
│   └── workflows/
├── .specify/
│   ├── memory/constitution.md
│   ├── scripts/
│   └── templates/
├── docs/
│   ├── adr/
│   ├── architecture/
│   ├── assets/
│   ├── design/
│   ├── interno/            (local, fora do git)
│   ├── pull_request_template.md
│   ├── requisitos-mvp.md
│   └── roadmap.md
├── packages/
│   ├── games_app_server/
│   ├── games_app_client/
│   └── games_app_flutter/
├── specs/
│   ├── README.md
│   └── 001-fundacao/
│       ├── spec.md
│       ├── plan.md
│       ├── data-model.md
│       ├── contracts/
│       └── tasks.md
├── CLAUDE.md
├── CHANGELOG.md
├── CONTRIBUTING.md
├── README.md
└── pubspec.yaml
```

## App Flutter (`packages/games_app_flutter`)

```
lib/
├── app/
│   ├── app.dart
│   ├── bootstrap.dart
│   └── router.dart
├── core/
│   ├── design_system/
│   │   ├── tokens/
│   │   ├── theme/
│   │   ├── icons/
│   │   ├── components/
│   │   └── patterns/
│   ├── network/
│   ├── offline_queue/
│   └── errors/
├── l10n/
├── features/
│   ├── auth/
│   ├── catalog/
│   ├── library/
│   ├── diary/
│   ├── reviews/
│   ├── lists/
│   ├── social/
│   ├── notifications/
│   ├── gamification/
│   ├── steam/
│   ├── partners/
│   ├── status_automation/
│   └── import_export/
└── main.dart
```

Cada feature:

```
features/diary/
├── data/
│   ├── diary_remote_source.dart
│   ├── diary_local_source.dart
│   └── diary_repository_impl.dart
├── domain/
│   ├── entities/
│   ├── diary_repository.dart
│   └── use_cases/
├── presentation/
│   ├── providers/
│   ├── screens/
│   └── widgets/
└── diary.dart
```

`diary.dart` é o único arquivo que outras features podem importar. Ele exporta entidades, providers públicos e rotas.

## Servidor Serverpod (`packages/games_app_server`)

```
lib/
├── server.dart
└── src/
    ├── core/
    │   ├── auth/
    │   ├── rate_limit/
    │   └── idempotency/
    └── features/
        ├── catalog/
        │   ├── endpoints/catalog_endpoint.dart
        │   ├── domain/
        │   ├── data/
        │   ├── jobs/igdb_sync_job.dart
        │   └── models/game.spy.yaml
        ├── diary/
        ├── gamification/
        │   ├── endpoints/
        │   ├── domain/xp_calculator.dart
        │   ├── data/
        │   ├── jobs/streak_job.dart
        │   └── models/
        ├── status_automation/
        │   └── jobs/inactivity_job.dart
        └── steam/
            └── jobs/steam_sync_job.dart
test/
├── unit/features/<feature>/
└── integration/features/<feature>/
```

Os modelos `.spy.yaml` de cada feature geram as classes compartilhadas e o cliente em `games_app_client`.

## Testes do app

```
test/
├── features/<feature>/
│   ├── domain/
│   ├── data/
│   └── presentation/
├── core/
├── tool/
└── goldens/
integration_test/
└── flows/
tool/
├── generate_tokens.dart
└── check_conventions.dart
widgetbook/
```

Os testes espelham a pasta da feature testada. `widgetbook/` é o app do catálogo de componentes, membro do workspace.
