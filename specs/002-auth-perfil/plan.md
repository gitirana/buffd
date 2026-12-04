# Implementation Plan: Conta e perfil

**Branch**: `002-auth-perfil` | **Date**: 2026-12-03 | **Spec**: [spec.md](spec.md)

**Input**: Feature specification from `/specs/002-auth-perfil/spec.md`

## Summary

Contas e perfis do Buffd sobre os módulos de autenticação do Serverpod 4.1.2:
- e-mail com confirmação por código, Google e Apple do próprio módulo;
- Discord (OAuth2 com PKCE) e Steam (OpenID 2.0) como provedores próprios no mesmo formato;
- sessões no servidor com 30 dias de inatividade e revogação imediata.

Tabelas próprias para conta (data de nascimento), perfil, plataformas, aceites de termos, bloqueio, denúncia e contas de Discord e Steam. Avatar regravado no servidor e guardado no Postgres. No app, três features novas (`auth`, `profile`, `account`) e a `safety` no servidor, com as 18 telas aprovadas no Figma. Decisões em [research.md](research.md).

## Technical Context

**Language/Version**: Dart 3.14 e Flutter 3.50 (fixados na 001); Serverpod 4.1.2.

**Primary Dependencies**:
- **Servidor:** `serverpod_auth_core_server` 4.1.2, `serverpod_auth_idp_server` 4.1.2, `image` (regravar o avatar), `http` (Discord, Steam e Brevo).
- **App:** `serverpod_auth_core_flutter` 4.1.2, `serverpod_auth_idp_flutter` 4.1.2 (com `google_sign_in` e `sign_in_with_apple`), `flutter_web_auth_2` (Discord e Steam), `image_picker`, `crop_your_image`.
- **Já existentes:** Riverpod com geração, go_router, `shared_preferences`.

**Storage**: PostgreSQL (tabelas do módulo e as do [data-model.md](data-model.md)); avatares no armazenamento em banco do Serverpod; tema continua no `shared_preferences`.

**Testing**:
- `test` com `mocktail` no domínio, com teste antes do código.
- `serverpod_test` com Postgres real para os endpoints, o bloqueio, a exclusão e a expiração de sessão.
- Testes de widget e goldens das telas.
- Cliente HTTP falso para Discord, Steam e Brevo.

**Target Platform**: app web, Android e iOS; servidor no Render.

**Project Type**: mobile + web app com API própria (monorepo da 001).

**Performance Goals**: cadastro completo em até 2 min por e-mail e 1 min por provedor (SC-001); privacidade, bloqueio e exclusão valendo em até 5 s (SC-005, SC-006).

**Constraints**:
- Planos gratuitos (Brevo 300 e-mails por dia). Apple só com a conta paga do autor (research R16).
- Nenhum segredo no app nem no git.
- Textos em `lib/l10n`, só tokens e componentes do design system, sem comentários.

**Scale/Scope**: 18 telas com estados, 3 features no app (`auth`, `profile`, `account`) e 4 no servidor (`auth`, `profile`, `account`, `safety`), 7 tabelas próprias, 2 provedores próprios.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Princípio | Situação | Como |
| --- | --- | --- |
| I. Especificação antes do código | ✅ | spec, clarify, design e plan antes; tasks a seguir |
| II. Testes obrigatórios | ✅ | Regras de nome, idade, privacidade, bloqueio, denúncia, termos e exclusão com teste antes no domínio; integração com Postgres real; goldens das telas; cobertura ≥ 80% |
| III. Organização por feature | ✅ | `auth`, `profile` e `account` no app e no servidor, mais `safety` no servidor, cada uma com seu arquivo público; `check_conventions` barra imports internos |
| IV. Servidor é a fonte da verdade | ✅ | Unicidade do nome, idade, privacidade, bloqueio, versões dos termos e estatísticas decididos no servidor; o app só exibe |
| V. Registro offline-first | ➖ | Sem registro de jogatina; edição de perfil sem internet avisa e mantém o texto (caso de borda) |
| VI. Privacidade por padrão | ✅ | Consentimento versionado, exclusão definitiva, perfil privado para menores, EXIF removido, respostas que não revelam e-mails, segredos só no servidor |
| VII. Simplicidade | ✅ | Módulos oficiais em vez de auth própria; dependências novas justificadas abaixo; sem tela de moderação |
| VIII. Design antes do plano | ✅ | 18 telas com estados em celular e web, temas Gamer e Cozy, e protótipo, aprovados em 2026-12-03 |
| IX. Fonte única de tokens e componentes | ✅ | Telas só com componentes do design system; os do D0 da 002 já têm golden, Widgetbook e linha no `code-connect.md` |
| X. Documentação contínua | ✅ | ADR 0016 (autenticação), README, diário, estudo de caso, roadmap e CHANGELOG nas tarefas finais |
| Restrições técnicas | ✅ | Stack da constitution; `freezed` entra para os estados das telas de auth e perfil |

**Justificativa das dependências novas (princípio VII)**

| Dependência | Por quê |
| --- | --- |
| `serverpod_auth_*` | Autenticação, sessões e provedores mantidos pelo Serverpod (R1) |
| `image` | Redimensionar e regravar o avatar sem metadados (R9) |
| `http` | Chamadas a Discord, Steam e Brevo pelo servidor |
| `google_sign_in`, `sign_in_with_apple` | Exigidos pelo `serverpod_auth_idp_flutter` |
| `flutter_web_auth_2` | Um só fluxo de navegador para Discord e Steam nas 3 plataformas (R7) |
| `image_picker`, `crop_your_image` | Escolher e recortar a foto em quadrado (FR-016) |
| `freezed` | Estados selados dos fluxos de auth e perfil (já previsto na constitution) |

**Re-check pós-design**: ✅ sem violações. O data model guarda o mínimo (data de nascimento só para a regra de idade), os contratos não devolvem dados de perfis privados nem revelam bloqueios, e a exclusão apaga tudo na mesma transação.

## Project Structure

### Documentation (this feature)

```text
specs/002-auth-perfil/
├── spec.md
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   ├── auth-endpoints.md
│   ├── profile-endpoints.md
│   └── account-endpoints.md
├── checklists/requirements.md
└── tasks.md              (/speckit-tasks)
```

### Source Code (repository root)

```text
docs/legal/{termos,privacidade}.md          textos do autor, publicados no Pages
docs/adr/0016-autenticacao.md
packages/
├── buffd_server/
│   ├── config/passwords.yaml               chaves do research R17 (fora do git)
│   ├── lib/server.dart                     initializeAuthServices, provedores ativos
│   ├── lib/src/features/
│   │   ├── auth/
│   │   │   ├── endpoints/                  email, google, apple, discord, steam, session, auth_config
│   │   │   ├── domain/                     idade, versões dos termos, cadastro pendente
│   │   │   ├── data/                       DiscordIdp, SteamIdp, BrevoMailer
│   │   │   └── models/                     account, discord_account, steam_account, terms_acceptance
│   │   ├── profile/
│   │   │   ├── endpoints/profile_endpoint.dart
│   │   │   ├── domain/                     nome de usuário, sugestões, visibilidade, estatísticas
│   │   │   ├── data/                       repositório e armazenamento do avatar
│   │   │   └── models/                     profile, profile_platform, platform, profile_view
│   │   ├── account/
│   │   │   ├── endpoints/                  legal, login_methods, account
│   │   │   └── domain/                     última forma de entrar, exclusão
│   │   └── safety/
│   │       ├── endpoints/safety_endpoint.dart
│   │       ├── domain/                     regra de bloqueio usada pelo perfil
│   │       └── models/                     block, report
│   ├── migrations/                         módulos de auth e tabelas da 002
│   └── test/{unit,integration}/features/{auth,profile,account,safety}/
└── buffd_flutter/
    ├── lib/app/router.dart                 rotas públicas, guarda de sessão, aceite pendente e configuração inicial
    ├── lib/core/auth/                      cliente de sessão do Serverpod e estado de autenticação
    ├── lib/features/
    │   ├── auth/                           boas-vindas, entrar, criar conta, confirmar e-mail, recuperar e nova senha, novo aceite
    │   ├── profile/                        configuração inicial, meu perfil, outro usuário, editar, denunciar
    │   └── account/                        configurações, formas de entrar, aparência, privacidade, bloqueados, excluir conta
    └── test/features/{auth,profile,account}/{domain,data,presentation}/
```

**Structure Decision**: Segue `docs/architecture/estrutura-de-pastas.md` e o padrão da feature `health` da 001. Os componentes do D0 da 002 já estão implementados no design system:
- SocialButton, StatItem, FavoriteSlot, UserRow;
- Checkbox, PageIndicator, Switch, ListRow;
- Tabs, Callout e Button Danger.

Esse código ainda não tem commit, e entra num PR próprio antes das telas.

## Ordem de implementação

1. **Componentes do D0:** PR dos componentes da 002 já implementados (goldens, Widgetbook e `code-connect.md`).
2. **Base de auth no servidor:** módulos instalados e migrações, sessões de 30 dias, e-mail com Brevo, conta com data de nascimento e aceites (US1). No app: cliente de sessão, rotas e guarda.
3. **Telas de entrada (US1):** Boas-vindas, Criar conta, Confirmar e-mail, Entrar, Recuperar senha e Nova senha.
4. **Perfil (US1 e US3):** configuração inicial e perfil próprio, com avatar e edição.
5. **Provedores sociais (US2):** Google, Apple, Discord e Steam, com ligação por e-mail igual.
6. **Outros perfis (US4):** perfil de outra pessoa, privacidade, bloqueio e denúncia.
7. **Configurações (US5):** configurações, formas de entrar, aparência, termos e novo aceite, sair de todos e exclusão da conta.
8. **Documentação:** ADR 0016, textos legais publicados, README, diário, estudo de caso, roadmap e CHANGELOG.

## Tarefas manuais (fora do código)

Exigem as contas do autor e entram no `tasks.md` como tarefas de configuração:
- **Brevo:** remetente verificado e chave.
- **Google Cloud:** clientes OAuth de web, Android e iOS.
- **Discord Developer Portal:** aplicação e URLs de retorno.
- **Steam:** chave da Web API.
- **Apple Developer:** só quando o autor criar a conta paga (R16).
- **Render:** variáveis das chaves.
- **Textos:** dos termos de uso e da política de privacidade.

## Complexity Tracking

Sem violações da constitution a justificar.
