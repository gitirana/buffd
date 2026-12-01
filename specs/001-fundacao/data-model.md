# Data Model: Fundação do projeto

A 001 não cria tabelas de negócio. As entidades abaixo são modelos trocados entre app e servidor, estado local do app e artefatos gerados.

## HealthCheckResult (modelo do Serverpod, `features/health/models/health_check_result.spy.yaml`)

Resposta do endpoint de health check. Gera a classe compartilhada no cliente.

| Campo | Tipo | Regra |
| --- | --- | --- |
| `status` | enum `HealthState` (`ok`, `degraded`) | `ok` quando o servidor responde e o banco aceita `SELECT 1`; `degraded` quando o banco falha |
| `serverVersion` | String | Semver do servidor, lido do `pubspec.yaml` no build |
| `apiVersion` | int | Começa em 1; sobe quando o contrato entre app e servidor quebra |
| `checkedAt` | DateTime (UTC) | Momento da verificação no servidor |

Sem dados de infraestrutura (host, versão do banco, dependências), conforme FR-037.

## ServerHealth (estado da tela no app, domínio de `features/health`)

| Estado | Quando | O que a tela mostra |
| --- | --- | --- |
| `checking` | Verificação em andamento, até o tempo limite de 30 s (cobre o servidor acordando no plano gratuito) | Skeleton e legenda "Verificando o servidor…" |
| `available(serverVersion)` | `status == ok` e `apiVersion` igual à do app | EmptyState com ícone `check`, "Servidor disponível" e a versão |
| `unavailable` | Tempo limite, erro de rede, HTTP 5xx, HTTP 429 ou `status == degraded` | EmptyState com ícone `x`, "Servidor indisponível" e botão "Tentar de novo" |
| `incompatible(serverApiVersion)` | `apiVersion` diferente da do app | EmptyState com ícone `link`, "Versão incompatível" e botão "Recarregar" |

Transições: `checking → available | unavailable | incompatible`; "Tentar de novo" (em `unavailable`) e "Recarregar" (em `incompatible`) voltam a `checking`. Na web, "Recarregar" recarrega a página para buscar a versão nova do app; no celular, refaz a verificação.

## ThemePreference (preferência local do app, `core/design_system`)

| Valor | Tema efetivo |
| --- | --- |
| `system` (padrão, sem valor salvo) | Brilho do sistema escuro → Gamer; claro → Cozy |
| `gamer` | Gamer |
| `cozy` | Cozy |

O botão "Trocar tema" do TopBar grava o oposto do tema efetivo atual. A preferência fica em `shared_preferences` com a chave `theme_preference`.

## Design tokens (gerados de `docs/design/tokens/temas.json`)

| Grupo | Origem no JSON | Por tema? | Exemplo de nome no código |
| --- | --- | --- | --- |
| Cores | `temas.<tema>.color.*` | Sim | `color/bg/canvas` → `colorBgCanvas` |
| Raio | `temas.<tema>.radius.*` | Sim | `radius/md` → `radiusMd` |
| Família e peso de fonte | `temas.<tema>.font.*` | Sim | `font/family/display` → `fontFamilyDisplay` |
| Espaçamento | `compartilhado.spacing.*` | Não | `spacing/lg` → `spacingLg` |
| Estilos de texto | `compartilhado.typography.*` (`[tamanho, altura de linha, peso]`) | Não, a família vem do tema | `typography/heading-h2` → `typographyHeadingH2` |
| Elevação | grupo `elevation` quando existir | Sim | ausente na versão 1.2.0 |

Regras: as mesmas chaves em todos os temas (o gerador falha se faltar uma); nomes únicos depois da conversão; a versão do arquivo (`versao`) é copiada para o código gerado.

## Componente do design system

| Atributo | Regra |
| --- | --- |
| Nome | Igual ao do componente no Figma (`Button`, `GameCard`, …); o arquivo segue `docs/design/code-connect.md` |
| Variantes e propriedades | Iguais às do Figma (`docs/design/componentes.md`), como parâmetros do widget |
| Golden | Um cenário por variante em cada tema |
| Catálogo | Um use case por variante no Widgetbook, com o link do frame do Figma |
| Vínculo | Linha em `docs/design/code-connect.md` com status "Implementado" |

Padrões (`SectionHeader`, `EmptyState`, …) seguem as mesmas regras e ficam em `lib/core/design_system/patterns/`.

## ErrorReport (evento enviado ao monitoramento)

| Campo | Regra |
| --- | --- |
| Mensagem e pilha | Do erro não tratado |
| `release` | Versão do app ou do servidor |
| `environment` | `staging` na homologação; envio desligado no ambiente local |
| Plataforma | Web, Android ou iOS (app); servidor |
| Removido antes do envio | Cabeçalhos `Authorization` e `Cookie`, corpo de requisição, IP, e chaves que contenham `password`, `token`, `secret` ou `email` |
