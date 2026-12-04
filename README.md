<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/brand/logo-horizontal-gamer.svg">
    <img src="docs/assets/brand/logo-horizontal-cozy.svg" alt="Buffd" width="288">
  </picture>
</p>

# Buffd

> Diário social de jogos: registre o que você joga, avalie, monte listas e descubra quem da sua rede joga junto com você.

[![CI](https://github.com/gitirana/buffd/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/gitirana/buffd/actions/workflows/ci.yml) ![Flutter](https://img.shields.io/badge/Flutter-web%20%7C%20iOS%20%7C%20Android-02569B) ![Serverpod](https://img.shields.io/badge/backend-Serverpod-1F8FFF) ![Licença](https://img.shields.io/badge/licen%C3%A7a-MIT-green)

![Tela de Início no celular nos estados padrão, vazio, carregando e XP ganho](docs/assets/fase1-inicio-mobile.png)

**[App web](https://gitirana.github.io/buffd/)** · **[Catálogo do design system](https://gitirana.github.io/buffd/catalogo/)** · **[APK Android](https://github.com/gitirana/buffd/actions/workflows/deploy.yml)** · **[Requisitos](docs/requisitos-mvp.md)** · **[Design system](docs/design/README.md)** · **[Decisões de arquitetura](docs/adr)** · **[Especificações](specs)** · **[Workflow de IA](docs/workflow-ia.md)** · **[Planejamento](https://github.com/users/gitirana/projects/2)**

---

## Destaques

- **Produto completo, de ponta a ponta:** app Flutter para web, iOS e Android, backend próprio em Dart com Serverpod e deploy contínuo em homologação.
- **Engenharia com rede de segurança:** testes antes da implementação no domínio, golden tests do design system, testes de integração com PostgreSQL real e merge bloqueado abaixo de 80% de cobertura do domínio.
- **Design system ligado ao código:** tokens e componentes do Figma chegam ao Flutter com os mesmos nomes, verificados no CI.
- **Desenvolvimento guiado por especificação:** cada feature passa por spec, plano e tarefas antes do código, com 16 decisões de arquitetura registradas.
- **Workflow de IA multimodelo:** um orquestrador manda cada ação para o modelo certo (Claude Opus, Haiku e Sonnet, Antigravity CLI e Codex CLI) e reduziu o contexto inicial de cada tarefa de cerca de 130 KB para 3 a 10 KB.

<details>
<summary>In English</summary>

Buffd is a social game diary (Letterboxd for games) with gamification and Steam integration, built solo as a full product: Flutter app for web, iOS and Android, Dart backend with Serverpod and PostgreSQL, continuous deployment, Sentry monitoring and a Figma design system wired to code. Every feature goes through spec-driven development with GitHub Spec Kit, test-first domain code and architecture decision records. Development runs on a multi-model AI workflow that routes each action to the cheapest model that handles it well, with automatic fallback when a free quota runs out.

</details>

## Andamento

| Spec | Feature | Situação |
| --- | --- | --- |
| [001](specs/001-fundacao) | Fundação: monorepo, design system, CI/CD, monitoramento | Concluída |
| [002](specs/002-auth-perfil) | Conta e perfil | Em desenvolvimento |
| 003–014 | Catálogo, diário, social, gamificação, Steam e outras | Planejadas em [specs/README.md](specs/README.md) |

## O que é

Uma mistura de Letterboxd para jogos com rede social gamer. O usuário mantém um diário do que joga, dá notas, escreve reviews e segue amigos. Três ideias guiam o produto:

- **Registrar tem que ser rápido.** Registro em até 3 toques no celular, inclusive offline.
- **O hábito é recompensado.** XP, ofensiva semanal, ligas e conquistas no estilo Duolingo.
- **Jogar junto fica fácil.** A conta Steam conectada mostra quais amigos já estão no app e quem topa jogar cada jogo.

## Funcionalidades

| Área | MVP (1.0) |
| --- | --- |
| Catálogo | Busca com filtros, página do jogo, edições agrupadas |
| Diário | Status, sessões com horas, plataforma, dificuldade e nota |
| Reviews e listas | Reviews com spoiler, listas ranqueadas, backlog e wishlist |
| Social | Seguir, feed, "Jogando agora", notificações |
| Gamificação | XP, ofensiva semanal, ligas, conquistas, fichas e cosméticos |
| Steam | Importação da biblioteca, amigos no app, parceiros de jogo |
| Automação | Status muda para Pausado ou Abandonado por inatividade |

Próxima versão (1.1): sorteador "O que jogar hoje?". Roadmap completo em [specs/README.md](specs/README.md).

## Stack

| Camada | Tecnologia |
| --- | --- |
| App (web, iOS, Android) | Flutter, Riverpod, go_router, freezed, drift |
| Backend | Dart com Serverpod, PostgreSQL, Redis |
| Dados de jogos | IGDB (com cache próprio) |
| Integrações | Steam Web API |
| Design | Figma (variáveis e componentes), Widgetbook |
| Qualidade | flutter_test, golden tests, serverpod_test, GitHub Actions |
| Desenvolvimento com IA | Claude Code (Opus, Sonnet, Haiku), Antigravity CLI, Codex CLI, GitHub Spec Kit, Figma MCP |
| Observabilidade | Sentry, logs estruturados |

## Arquitetura

O app e o servidor são organizados **por feature**: cada funcionalidade tem suas próprias camadas de dados, domínio e apresentação. As regras de negócio sensíveis (XP, ofensiva, ligas, status automático) rodam só no servidor.

```mermaid
flowchart LR
  U[Usuário] --> A[App Flutter<br/>web · iOS · Android]
  A -- RPC tipado --> S[Servidor Serverpod]
  S --> DB[(PostgreSQL)]
  S --> R[(Redis)]
  S -- sync periódico --> IGDB[IGDB API]
  S -- amigos e tempo jogado --> ST[Steam Web API]
  S -- push --> P[FCM / APNs]
```

Detalhes em [docs/architecture](docs/architecture): diagramas C4, modelo de dados e estrutura de pastas.

## Como rodar

Pré-requisitos: Flutter stable com Dart 3.14, [Melos](https://melos.invertase.dev), a [CLI do Serverpod](https://docs.serverpod.dev) e o Chrome. O Docker só é necessário para os testes de integração do servidor.

```bash
git clone https://github.com/gitirana/buffd.git
cd buffd
dart pub global activate melos
melos bootstrap
```

As senhas locais ficam em `packages/buffd_server/config/passwords.yaml`, fora do git. Copie o modelo e preencha uma senha para o banco de cada modo e um `serviceSecret` com 32 caracteres ou mais. A senha de `test.database` precisa ser a mesma do `.env` dos testes:

```bash
cp packages/buffd_server/config/passwords.example.yaml packages/buffd_server/config/passwords.yaml
```

Para a conta e o perfil (spec 002), preencha também nos modos `development` e `test`:
- `emailSecretHashPepper` e `serverSideSessionKeyHashPepper`, com 32 caracteres ou mais cada. Eles são obrigatórios.
- `brevoApiKey`, opcional. Sem ela, os códigos de confirmação e de recuperação de senha aparecem no log do servidor.
- As chaves de Google, Apple, Discord e Steam, opcionais. Sem elas, os botões desses provedores não aparecem no app.

Na homologação, as mesmas chaves ficam nas variáveis do Render, com o prefixo `SERVERPOD_PASSWORD_`.

Servidor, com o Postgres embutido do Serverpod no modo de desenvolvimento:

```bash
cd packages/buffd_server
dart bin/main.dart --apply-migrations
```

App, em outro terminal:

```bash
cd packages/buffd_flutter
flutter run -d chrome
```

A tela de status mostra "Verificando o servidor…" e depois "Servidor disponível" com a versão. Com o servidor parado, "Tentar de novo" leva a "Servidor indisponível". Para apontar o app para outro servidor, use `--dart-define=API_URL=<url>`.

Catálogo do design system:

```bash
cd packages/buffd_flutter/widgetbook
flutter run -d chrome
```

O roteiro completo de validação está no [quickstart da spec 001](specs/001-fundacao/quickstart.md).

## Testes

Os testes de integração do servidor usam um PostgreSQL real em container. Copie `packages/buffd_server/.env.example` para `.env`, com a mesma senha de `test.database` do `passwords.yaml`, e suba o banco:

```bash
cd packages/buffd_server
docker compose up -d
```

Na raiz do repositório:

```bash
melos run analyze
melos run format
melos run test
melos run test:golden
melos run coverage
```

O `analyze` também roda as verificações próprias do projeto: import interno entre features, texto literal, valor visual literal fora dos tokens e chave de tradução sem uso ([ADR 0015](docs/adr/0015-tokens-e-verificacoes.md)). Os goldens de referência são gerados no Ubuntu do CI, então podem divergir em outros sistemas.

## Ambientes

| Ambiente | App | Servidor | Banco | Erros |
| --- | --- | --- | --- | --- |
| Local | `flutter run` | `dart bin/main.dart` | Postgres embutido do Serverpod | Sentry desligado |
| Homologação | [GitHub Pages](https://gitirana.github.io/buffd/) | Render, modo `staging` | Neon com TLS | Sentry, ambiente `staging` |

A cada merge verde na `main`, o `deploy.yml` publica a web e o catálogo e gera o APK, e o Render publica o servidor. Tudo roda em planos gratuitos, sem cartão ([ADR 0013](docs/adr/0013-homologacao-gratuita.md)). Os erros vão para o Sentry sem dados pessoais, e o servidor grava logs JSON de cada requisição ([ADR 0014](docs/adr/0014-monitoramento-e-logs.md)).

A `main` só aceita merge com os checks `analyze`, `format`, `tokens`, `test-app`, `test-server` e `coverage` verdes. A cobertura da camada de domínio do app e do servidor precisa ficar em 80% ou mais.

## Como o projeto é construído

O desenvolvimento é **guiado por especificação** com o [GitHub Spec Kit](https://github.com/github/spec-kit). Cada feature nasce como uma spec em [`specs/`](specs), vira um plano técnico e uma lista de tarefas, e só então é implementada. As regras que valem para todo o projeto estão na [constitution](.specify/memory/constitution.md).

Antes do plano técnico, cada feature passa por um [fluxo de design](docs/design/fluxo-de-design.md) próprio no Figma: fluxo, wireframe, alta fidelidade, estados e protótipo.

### Workflow de IA

O projeto também é um laboratório de desenvolvimento assistido por IA com custo controlado. Cada ação vai para o executor mais barato que a resolve bem, e eu reviso e aprovo cada etapa ([ADR 0016](docs/adr/0016-workflow-de-ia-multimodelo.md)).

```mermaid
flowchart LR
  I[Issue] --> F{"ia ação"}
  F -- spec, PR, docs --> AG[Antigravity CLI]
  F -- plano, código, CI/CD --> O[Claude Opus]
  F -- revisão, ajustes --> CX[Codex CLI]
  O -- testes e busca --> H[Subagentes Haiku]
  O -- telas do Figma --> SN[Subagente Sonnet]
  AG -. sem cota .-> H
  CX -. sem cota .-> AG
```

- **Pacote por tarefa:** o agente recebe só as tarefas da issue e os trechos da spec que elas citam, não a spec inteira.
- **Verificação fora da conversa principal:** um subagente roda format, analyze e testes e devolve só as falhas.
- **Troca automática de modelo:** quando a cota de um executor acaba, o orquestrador passa para o próximo.
- **Burocracia automatizada:** branch, status no GitHub Projects, criação de sub-issues e PR saem de scripts.

| Documento | Conteúdo |
| --- | --- |
| [docs/workflow-ia.md](docs/workflow-ia.md) | Quem faz o quê, onde o contexto era gasto e regras de economia |
| [docs/almanaque-ia.md](docs/almanaque-ia.md) | Que comando rodar em cada momento: épico, sub-issue, issue avulsa, merge |
| [CLAUDE.md](CLAUDE.md), [GEMINI.md](GEMINI.md), [AGENTS.md](AGENTS.md) | Contexto de cada agente |
| [scripts/ia](scripts/ia) | Orquestrador, rotas e scripts de apoio |

As telas e o design system no Figma também são gerados por IA via MCP, só com os tokens e componentes do projeto. O planejamento fica no [GitHub Projects](https://github.com/users/gitirana/projects/2).

## Do Figma ao código

![Página de cores do catálogo do design system, gerada dos tokens do Figma](docs/assets/catalogo-cores-gamer.png)

Os tokens nascem como variáveis no Figma e chegam ao Flutter com os mesmos nomes. O catálogo no Widgetbook mostra cada componente nos temas Gamer e Cozy, com o link para o Figma; o GIF do protótipo lado a lado com o app entra depois do M1. Cada componente do design system tem um widget correspondente e um golden test ([design system](docs/design/README.md), [vínculo Figma ↔ código](docs/design/code-connect.md)).

## Decisões de arquitetura

| ADR | Decisão |
| --- | --- |
| [0001](docs/adr/0001-flutter-cross-platform.md) | Flutter para web, iOS e Android |
| [0002](docs/adr/0002-backend-serverpod.md) | Backend próprio com Serverpod |
| [0003](docs/adr/0003-organizacao-por-feature.md) | Organização por feature |
| [0004](docs/adr/0004-riverpod.md) | Riverpod para estado e injeção de dependência |
| [0005](docs/adr/0005-igdb-com-cache.md) | IGDB como fonte de dados, com cache próprio |
| [0006](docs/adr/0006-gamificacao-no-servidor.md) | Gamificação calculada no servidor |
| [0007](docs/adr/0007-testes-obrigatorios.md) | Testes obrigatórios |
| [0008](docs/adr/0008-desenvolvimento-guiado-por-spec.md) | Desenvolvimento guiado por especificação |
| [0009](docs/adr/0009-design-system-figma-como-fonte.md) | Figma como fonte de tokens e componentes |
| [0010](docs/adr/0010-figma-temas-como-modos.md) | Temas como modos e uma página por componente no Figma |
| [0011](docs/adr/0011-tipografia-e-icones-por-tema.md) | Tipografia por tema e ícones da Tabler |
| [0012](docs/adr/0012-interface-minimalista.md) | Interface minimalista |
| [0013](docs/adr/0013-homologacao-gratuita.md) | Homologação gratuita com Render, Neon e GitHub Pages |
| [0014](docs/adr/0014-monitoramento-e-logs.md) | Monitoramento com Sentry e logs JSON no servidor |
| [0015](docs/adr/0015-tokens-e-verificacoes.md) | Tokens gerados do Figma e verificações próprias no CI |
| [0016](docs/adr/0016-workflow-de-ia-multimodelo.md) | Workflow de IA multimodelo com roteamento por ação |

## Créditos

Dados de jogos fornecidos pelo [IGDB](https://www.igdb.com). Este projeto não é afiliado à Valve nem à Steam.

## Autor

Feito por **Tauã Gitirana**, engenheiro de software em Recife. [LinkedIn](https://www.linkedin.com/in/gitirana) · [GitHub](https://github.com/gitirana)

## Licença

MIT. Veja [LICENSE](LICENSE).
