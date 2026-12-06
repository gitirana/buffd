# Contrato: CI, publicação e ambientes

## Workflows (`.github/workflows/`)

| Workflow | Gatilho | Permissões | Segredos |
| --- | --- | --- | --- |
| `ci.yml` | `pull_request` e `push` na `main` | `contents: read` | Nenhum |
| `deploy.yml` | `push` na `main`, depois do `ci.yml` verde (`workflow_run`) | `contents: read`, `pages: write`, `id-token: write` | Nenhum (OIDC) |

Todas as actions fixadas por SHA de commit. Nenhum workflow usa `pull_request_target`.

## Jobs do `ci.yml` (todos bloqueiam o merge)

| Job | Verifica | Falha quando |
| --- | --- | --- |
| `analyze` | `melos run analyze` (very_good_analysis) e `tool/check_conventions.dart` | Aviso de lint, import interno entre features, texto literal ou valor visual literal |
| `format` | `melos run format` em modo de verificação | Arquivo fora do formato |
| `tokens` | Gerador de tokens + `git diff --exit-code` | Tokens gerados desatualizados |
| `test-app` | Testes unitários, de widget e golden do app (goldens de CI do alchemist no Ubuntu) | Teste ou golden falhando |
| `test-server` | Testes unitários e de integração do servidor com container `postgres` | Teste falhando |
| `coverage` | lcov de `lib/**/domain/**` do app e do servidor | Cobertura abaixo de 80% |

## Jobs do `deploy.yml`

| Job | Saída |
| --- | --- |
| `web` | `flutter build web --release --base-href /buffd/` com `--dart-define` de `API_URL` e `SENTRY_DSN` (variáveis do repositório, não segredos) + `widgetbook` em `/catalogo/`; enviados juntos como artefato do Pages |
| `deploy-web` | Publica no GitHub Pages o artefato do job `web` |
| `android` | `app-release.apk` como artefato (retenção de 30 dias), compilado com JDK 21 |

O servidor não é publicado pelo GitHub: o Render faz o auto-deploy da `main` depois que os checks passam.

## Ambientes

| Ambiente | App | Servidor | Banco | Monitoramento |
| --- | --- | --- | --- | --- |
| Local | `flutter run`, `API_URL` = `http://localhost:8080/` | `dart bin/main.dart` (modo development) | Postgres do `docker compose` | Desligado (sem DSN) |
| Homologação | GitHub Pages (`https://gitirana.github.io/buffd/`) | Render Web Service, modo `staging`, `--apply-migrations` | Neon, `sslmode=require` | Sentry, ambiente `staging` |

## Variáveis de ambiente do Render (cofre do serviço)

| Nome | Conteúdo |
| --- | --- |
| `SERVERPOD_PASSWORD_database` | Senha do usuário do app no Neon |
| `SERVERPOD_PASSWORD_serviceSecret` | Segredo de serviço gerado (32+ caracteres) |
| `SENTRY_DSN` | DSN do projeto Sentry do servidor |

Host, porta, nome do banco e usuário ficam em `config/staging.yaml`, sem senha.

## Configuração do repositório (fora do código)

- Secret scanning com push protection e alertas do Dependabot ativados.
- Ambiente `github-pages` restrito à `main`.
- Render: auto-deploy "After CI checks pass" na `main`; health check em `/`.
- Sentry: domínios permitidos do projeto do app restritos a `gitirana.github.io`.
- Neon: usuário `buffd_app` dono só do banco da homologação, sem `CREATEROLE` nem `CREATEDB`.
