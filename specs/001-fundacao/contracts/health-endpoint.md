# Contrato: endpoint `health`

Endpoint Serverpod da feature `health` (`packages/games_app_server/lib/src/features/health/endpoints/health_endpoint.dart`). O cliente é gerado em `games_app_client`.

## `health.check() → HealthCheckResult`

- **Autenticação**: nenhuma.
- **Limite**: sujeito ao limite por IP do servidor (R7). Acima dele a chamada falha com recusa por limite (HTTP 429).
- **Resposta**: `HealthCheckResult` ([data-model](../data-model.md#healthcheckresult-modelo-do-serverpod-featureshealthmodelshealth_check_resultspyyaml)).

| Cenário | Resposta |
| --- | --- |
| Servidor e banco ok | `status: ok`, `serverVersion`, `apiVersion: 1`, `checkedAt` |
| Banco indisponível | `status: degraded` com os mesmos campos; o erro vai para o monitoramento e para o log |
| Erro inesperado | Erro genérico do Serverpod, sem pilha nem detalhes internos |

## Raiz da API (`GET /`)

Resposta padrão do Serverpod, usada pelo health check do Render. Não depende do banco.

## Portas

| Porta | Uso | Exposta na homologação? |
| --- | --- | --- |
| API (`PORT` do Render, 8080 local) | RPC do app | Sim, só por HTTPS |
| Insights (8081 local) | Ferramentas internas do Serverpod | Não |
| Web server (8082 local) | Não usado na 001 | Não |

## Testes de contrato

- Integração (`test/integration/features/health/`), com Postgres real: `check()` devolve `ok` com os campos preenchidos e `apiVersion == 1`.
- Integração: com o banco inacessível, `check()` devolve `degraded`.
- Unitário: o limite por IP recusa a requisição 61 dentro da mesma janela e libera na janela seguinte.
