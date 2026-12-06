# Data Model: Conta e perfil

As tabelas do módulo de autenticação do Serverpod (`serverpod_auth_core` e `serverpod_auth_idp`) guardam usuário, sessões e contas de e-mail, Google e Apple. As tabelas abaixo são da feature e se ligam ao `AuthUser` do módulo pelo `authUserId` (UUID).

## Enums

| Enum | Valores |
| --- | --- |
| `Platform` | `pc`, `ps5`, `ps4`, `xboxSeries`, `nintendoSwitch`, `nintendoSwitch2`, `steamDeck`, `mobile` |
| `ProfileVisibility` | `public`, `private` |
| `LegalDocument` | `terms`, `privacy` |
| `ReportReason` | `spam`, `harassment`, `inappropriateContent`, `impersonation`, `other` |
| `ReportStatus` | `pending`, `reviewed`, `dismissed` |
| `LoginMethod` | `email`, `google`, `apple`, `discord`, `steam` |

## Account (`account`)

Dados da conta que o módulo não guarda.

| Campo | Tipo | Regra |
| --- | --- | --- |
| `authUserId` | UUID | único; referência ao `AuthUser` |
| `birthDate` | date | obrigatório; idade ≥ 13 na criação (FR-012) |
| `createdAt` | timestamp | |

## Profile (`profile`)

| Campo | Tipo | Regra |
| --- | --- | --- |
| `authUserId` | UUID | único |
| `username` | string | 3–20 caracteres em `[A-Za-z0-9_.]` (FR-014) |
| `usernameLower` | string | `username` em minúsculas; índice único |
| `bio` | string? | até 160 caracteres (FR-017) |
| `avatarPath` | string? | caminho no armazenamento; nulo usa o avatar padrão |
| `visibility` | `ProfileVisibility` | `public` para maiores de 18, `private` de 13 a 17 (FR-021) |
| `createdAt`, `updatedAt` | timestamp | |

O perfil só existe depois da configuração inicial. Conta sem perfil volta para a configuração inicial ao entrar (FR-013).

## ProfilePlatform (`profile_platform`)

| Campo | Tipo | Regra |
| --- | --- | --- |
| `profileId` | int | referência a `profile`, apaga junto |
| `platform` | `Platform` | único por perfil |

## TermsAcceptance (`terms_acceptance`)

| Campo | Tipo | Regra |
| --- | --- | --- |
| `authUserId` | UUID | |
| `document` | `LegalDocument` | |
| `version` | string | versão aceita, ex. `2026-12-03` |
| `acceptedAt` | timestamp | |

Índice único em (`authUserId`, `document`, `version`). Há aceite pendente quando falta a linha da versão vigente de algum documento (FR-003, FR-004).

## PendingRegistration (`pending_registration`)

Data de nascimento e aceites de um cadastro por e-mail ainda não confirmado. O módulo cria a conta sem esses dados; a linha é lida e apagada em `onAfterAccountCreated`, e linhas mais velhas que a validade do código são apagadas no próximo cadastro.

| Campo | Tipo | Regra |
| --- | --- | --- |
| `email` | string | normalizado pelo módulo; único |
| `birthDate` | date | idade ≥ 13 já conferida |
| `termsVersion`, `privacyVersion` | string | iguais às vigentes no pedido |
| `createdAt` | timestamp | |

## Block (`block`)

| Campo | Tipo | Regra |
| --- | --- | --- |
| `blockerId` | UUID | quem bloqueou |
| `blockedId` | UUID | quem foi bloqueado; diferente de `blockerId` |
| `createdAt` | timestamp | |

Índice único em (`blockerId`, `blockedId`). Dois usuários estão bloqueados entre si se existir a linha em qualquer sentido (FR-023).

## Report (`report`)

| Campo | Tipo | Regra |
| --- | --- | --- |
| `reporterId` | UUID? | nulo se quem denunciou excluiu a conta |
| `reportedId` | UUID? | nulo se o denunciado excluiu a conta (FR-031) |
| `reportedUsername` | string | nome do perfil no momento da denúncia; vira "conta excluída" quando o denunciado exclui a conta (FR-030) |
| `reason` | `ReportReason` | |
| `details` | string? | até 500 caracteres (FR-025) |
| `status` | `ReportStatus` | começa `pending` |
| `createdAt` | timestamp | |

Índice único parcial em (`reporterId`, `reportedId`, `reason`) enquanto ambos existirem (FR-026).

## DiscordAccount (`discord_account`) e SteamAccount (`steam_account`)

Contas dos provedores próprios, no formato das contas do módulo.

| Campo | Tipo | Regra |
| --- | --- | --- |
| `authUserId` | UUID | |
| `providerUserId` | string | id do Discord ou SteamID64; único por tabela |
| `displayName` | string? | nome no provedor, exibido em "Formas de entrar" |
| `email` | string? | só Discord, quando verificado |
| `createdAt` | timestamp | |

## Estatísticas (sem tabela)

`ProfileStats { completedGames: int, hoursPlayed: double, averageRating: double? }`, calculado pelo servidor a partir dos registros da spec 004; devolve zeros e nota nula até lá (FR-019).

## Transições

- **Conta**: criada (sem perfil) → configuração inicial concluída (com perfil) → excluída (todas as linhas acima apagadas na mesma transação; nas denúncias, `reporterId` ou `reportedId` ficam nulos e `reportedUsername` vira "conta excluída").
- **Sessão**: ativa → expira após 30 dias sem uso, ou é revogada ao sair, ao sair de todos, ao trocar a senha ou ao excluir a conta.
- **Denúncia**: `pending` → `reviewed` ou `dismissed`, só pelo mantenedor.
