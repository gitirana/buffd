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

## Documentação do projeto

Diário (`docs/interno/diario.md`), estudo de caso, `docs/roadmap.md` e `CHANGELOG.md` são atualizados pelo Antigravity CLI (`.\ia docs`) depois das entregas. Não os leia nem edite durante uma issue.

## Estrutura

```
packages/
  buffd_server/        backend Serverpod
  buffd_client/        cliente gerado pelo Serverpod (não editar à mão)
  buffd_flutter/       app Flutter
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
cd packages/buffd_server
docker compose up -d
serverpod generate
serverpod create-migration
dart bin/main.dart --apply-migrations
```

```bash
cd packages/buffd_flutter
dart run build_runner build --delete-conflicting-outputs
flutter run -d chrome
```

## Fluxo de trabalho

Divisão entre Opus, subagentes, Antigravity CLI, Codex e scripts: `docs/workflow-ia.md`. Passo a passo de cada momento: `docs/almanaque-ia.md`.

- Spec nova: `/speckit-plan`, `/speckit-tasks` e `/speckit-analyze` aqui; spec, perguntas e sub-issues vêm do Antigravity CLI pelo `.\ia` (`scripts/ia/fluxo.py`).
- Issue ou sub-issue: `/buffd-tarefa <N> <tipo> <descricao>`, que termina nos commits; revisão e PR saem do `.\ia entregar`. Épico: `/speckit-issue <link>`.
- `/speckit-converge` só uma vez, ao fim da spec.

## Economia de contexto

- Comece pela `.ai/pacotes/<N>.md`; leia arquivos de `specs/` só por seção.
- Use o subagente `explorador` para localizar código e o `verificador` para format, analyze e testes. Não rode `melos` nem cole logs na conversa.
- Figma só pelo `figma-extrator`, que grava a ficha em `specs/<NNN>/design/`.
- Nunca leia `docs/assets/`, `pubspec.lock`, `packages/buffd_client/lib/src/protocol/`, `*.g.dart`, `*.freezed.dart` nem `goldens/`.

## Convenções

- Branch por feature: `NNN-nome-da-feature`, igual à pasta em `specs/`.
- Todo commit segue `[nome-da-feature][id-da-tarefa]: descrição em inglês`, inclusive a mensagem do squash:
  - Nome da feature sem o número da spec; ID da tarefa do `tasks.md` seguido do número da issue: `[biblioteca-diario][T012 #34]: add quick log sheet`.
  - Tarefa sem issue: `[biblioteca-diario][T012]: ...`.
  - Fora de uma spec (setup, docs, ferramentas): `[setup][-]: ...`.
- Toda mudança de arquitetura relevante gera um ADR novo em `docs/adr/`.

`docs/interno/` fica só na máquina, fora do repositório (`.gitignore`). Continue atualizando, mas nunca adicione a pasta ao git nem crie links para eles em arquivos públicos (README, CONTRIBUTING, CHANGELOG, docs).
