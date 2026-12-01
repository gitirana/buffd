# Modelo de dados

Visão inicial do MVP. Cada feature detalha suas tabelas no `plan.md` (seção `data-model.md` gerada pelo Spec Kit) e este documento é atualizado ao final de cada feature.

## Núcleo: usuários, catálogo e diário

```mermaid
erDiagram
  users ||--o{ library_entries : possui
  users ||--o{ user_platforms : tem
  platforms ||--o{ user_platforms : escolhida_em
  users ||--o| steam_accounts : vincula
  games ||--o{ library_entries : aparece_em
  games ||--o{ game_editions : agrupa
  games }o--o{ platforms : disponivel_em
  library_entries ||--o{ play_sessions : registra
  library_entries ||--o{ status_changes : historico

  users {
    uuid id PK
    string username UK
    string bio
    bool is_private
    string timezone
  }
  games {
    bigint id PK
    bigint igdb_id UK
    string title
    date release_date
    int avg_time_to_beat_min
    timestamp synced_at
  }
  game_editions {
    bigint id PK
    bigint game_id FK
    bigint igdb_id UK
    string kind
  }
  library_entries {
    uuid id PK
    uuid user_id FK
    bigint game_id FK
    string status
    decimal rating
    bool liked
    timestamp last_activity_at
  }
  play_sessions {
    uuid id PK
    uuid library_entry_id FK
    date played_on
    int minutes
    string platform
    string difficulty
    int playthrough
    string source
    string idempotency_key UK
  }
  status_changes {
    uuid id PK
    uuid library_entry_id FK
    string from_status
    string to_status
    string reason
    timestamp created_at
  }
  user_platforms {
    uuid user_id PK
    bigint platform_id PK
  }
  steam_accounts {
    uuid user_id PK
    string steam_id UK
    bool discoverable
    timestamp last_sync_at
  }
```

`user_platforms` guarda as plataformas que o usuário possui; sorteio e sugestões filtram por ela. `play_sessions.platform` guarda onde cada sessão foi jogada. `play_sessions.source` diferencia registro manual (`manual`) de tempo detectado (`steam`). `status_changes.reason` registra se a mudança foi do usuário ou automática (`inactivity_14d`, `inactivity_28d`).

## Conteúdo e social

```mermaid
erDiagram
  users ||--o{ reviews : escreve
  users ||--o{ lists : cria
  users ||--o{ follows : segue
  reviews ||--o{ review_likes : recebe
  reviews ||--o{ comments : recebe
  lists ||--o{ list_items : contem
  users ||--o{ activities : gera
  users ||--o{ notifications : recebe
  users ||--o{ reports : denuncia
  users ||--o{ coop_availability : marca

  reviews {
    uuid id PK
    uuid user_id FK
    bigint game_id FK
    text body
    bool has_spoiler
  }
  lists {
    uuid id PK
    uuid user_id FK
    string kind
    bool is_ranked
    bool is_public
  }
  follows {
    uuid follower_id PK
    uuid followee_id PK
  }
  activities {
    uuid id PK
    uuid user_id FK
    string type
    uuid subject_id
  }
  coop_availability {
    uuid user_id PK
    bigint game_id PK
    string platform
    string preferred_times
  }
```

`lists.kind` distingue `custom`, `backlog` e `wishlist`.

## Gamificação

```mermaid
erDiagram
  users ||--o{ xp_events : ganha
  users ||--o| streaks : mantem
  users ||--o{ user_achievements : conquista
  achievements ||--o{ user_achievements : concedida
  users ||--o{ token_transactions : movimenta
  users ||--o{ inventory_items : possui
  leagues ||--o{ league_memberships : agrupa
  users ||--o{ league_memberships : participa
  xp_rules ||--o{ xp_events : define

  xp_events {
    uuid id PK
    uuid user_id FK
    string rule_key FK
    int amount
    uuid source_id
    string idempotency_key UK
    bool reversed
  }
  xp_rules {
    string key PK
    int amount
    int daily_cap
    int weekly_cap
  }
  streaks {
    uuid user_id PK
    int current_weeks
    int longest_weeks
    int freezes_available
    date last_active_week
  }
  token_transactions {
    uuid id PK
    uuid user_id FK
    int amount
    string reason
  }
  leagues {
    uuid id PK
    string division
    date week_start
  }
  league_memberships {
    uuid league_id PK
    uuid user_id PK
    int weekly_xp
    string result
  }
```

O saldo de XP e de fichas é a soma dos eventos não estornados. Para leitura rápida, o total semanal fica em cache no Redis.
