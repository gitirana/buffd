# CLAUDE.md

Contexto para agentes de IA que trabalham neste repositório.

## Projeto

Diário social de jogos (estilo Letterboxd) com rede social gamer. App Flutter para web, iOS e Android; backend próprio em Dart com Serverpod. Requisitos do MVP: `docs/requisitos-mvp.md`. Ordem das features: `specs/README.md`.

## Regras obrigatórias

- Siga a constitution em `.specify/memory/constitution.md`. Em caso de conflito, a constitution vence.
- Só implemente o que está em `specs/<NNN-feature>/tasks.md`. Mudança de escopo volta para a spec antes do código.
- Escreva o teste antes da implementação na camada de domínio. Nenhuma tarefa está pronta sem testes passando.
- Não adicione comentários no código. Nomes claros e funções pequenas explicam o código.
- Respeite a organização por feature: uma feature não importa arquivos internos de outra, só o que ela exporta em `<feature>.dart`.
- Regras de XP, ofensiva, ligas e status automático ficam só no servidor. O app apenas exibe.
- Nunca coloque chaves de API, tokens ou segredos no app nem em arquivos versionados.
- Textos visíveis ao usuário vão para os arquivos de tradução (`lib/l10n`), nunca direto no widget.
- Nenhum valor visual literal (cor, espaçamento, raio, fonte) fora de `lib/core/design_system/tokens`. Use os tokens com os mesmos nomes das variáveis do Figma.
- Não rode `/speckit-plan` de feature com interface sem a seção "Design" da spec preenchida e aprovada.
- Widget novo do design system: mesmo nome do componente no Figma, golden test, entrada no Widgetbook e linha em `docs/design/code-connect.md`.

## Design no Figma

- Arquivo: `https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd`
- Siga `docs/design/fluxo-de-design.md`. Use só variáveis e componentes do design system; componente faltando volta para a etapa D0.
- Frames nomeados `NNN/Feature/Tela/Estado`. Não crie telas antes da identidade visual definida (ver `docs/roadmap.md`).

## Documentação do projeto (obrigatória)

Ao concluir uma spec, um marco de design ou uma decisão relevante:

1. Adicione uma entrada em `docs/interno/diario.md` usando o modelo do arquivo, incluindo o que a IA gerou e o que foi decidido pelo autor.
2. Atualize a seção correspondente de `docs/interno/estudo-de-caso.md`, reescrevendo em vez de acumular.
3. Atualize `docs/roadmap.md`: marque o que foi feito e registre o que ficou para depois.
4. Atualize o `CHANGELOG.md`.

## Estrutura

```
packages/
  games_app_server/    backend Serverpod
  games_app_client/    cliente gerado pelo Serverpod (não editar à mão)
  games_app_flutter/   app Flutter
specs/                 especificações do Spec Kit (uma pasta por feature)
docs/adr/              decisões de arquitetura
docs/architecture/     C4, modelo de dados, estrutura de pastas
docs/design/           design system, fluxo de design, vínculo Figma ↔ código
docs/interno/          documentação interna do projeto (local, fora do git)
docs/roadmap.md        itens pendentes e o que os destrava
```

Estrutura interna de cada pacote: `docs/architecture/estrutura-de-pastas.md`.

## Comandos

```bash
melos bootstrap
melos run analyze
melos run format
melos run test
melos run test:golden
melos run coverage
```

```bash
cd packages/games_app_server
docker compose up -d
serverpod generate
serverpod create-migration
dart bin/main.dart --apply-migrations
```

```bash
cd packages/games_app_flutter
dart run build_runner build --delete-conflicting-outputs
flutter run -d chrome
```

## Fluxo com o Spec Kit

1. `/speckit-specify` com a descrição da feature (prompts prontos em `specs/README.md`)
2. `/speckit-clarify` para resolver ambiguidades
3. Fluxo de design (D1–D5) e seção "Design" da spec preenchida
4. `/speckit-plan` com as restrições técnicas da constitution
5. `/speckit-checklist` (opcional) para revisar a qualidade dos requisitos
6. `/speckit-tasks`
7. `/speckit-analyze` para checar consistência entre spec, plano e tarefas
8. `/speckit-implement`, depois `/speckit-converge` até reportar convergência
9. Documentação do projeto (seção abaixo)

Roteiro completo, com entradas, saídas e gates de cada etapa: `docs/interno/speckit/README.md`.

## Convenções

- Branch por feature: `NNN-nome-da-feature`, igual à pasta em `specs/`.
- Todo commit segue `[nome-da-feature][id-da-tarefa]: descrição em inglês`, inclusive a mensagem do squash:
  - Nome da feature sem o número da spec; ID da tarefa do `tasks.md` seguido do número da issue: `[biblioteca-diario][T012 #34]: add quick log sheet`.
  - Tarefa sem issue: `[biblioteca-diario][T012]: ...`.
  - Fora de uma spec (setup, docs, ferramentas): `[setup][-]: ...`.
- Toda mudança de arquitetura relevante gera um ADR novo em `docs/adr/`.

## Trabalhar a partir de uma issue

Use `/speckit-issue <link da issue>`. O comando lê a issue e a hierarquia no GitHub Projects ([gitirana/buffd](https://github.com/users/gitirana/projects/2)) e segue o caminho certo:

- **Épico de spec:** specify, clarify, gate de design, plan, tasks e analyze, e cria uma sub-issue para cada tarefa.
- **Tarefa:** branch `tipo/N-descricao`, `/speckit-implement` só das tarefas da issue, testes, PR com `Closes #N` e status no projeto.

Ele depende do GitHub CLI logado com o escopo `project` (`scripts/setup-github-speckit.ps1`). Detalhes em `docs/interno/github-projects.md`.

`docs/interno/` fica só na máquina, fora do repositório (`.gitignore`). Continue atualizando, mas nunca adicione a pasta ao git nem crie links para eles em arquivos públicos (README, CONTRIBUTING, CHANGELOG, docs).
