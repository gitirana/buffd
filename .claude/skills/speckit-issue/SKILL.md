---
name: "speckit-issue"
description: Recebe o link de uma issue ou sub-issue do GitHub Projects do Buffd e conduz a cadeia do Spec Kit até a entrega
argument-hint: <link da issue, ex.: https://github.com/gitirana/buffd/issues/15>
---

Você vai conduzir a issue abaixo pela cadeia de implementação do Buffd, seguindo o `CLAUDE.md`, a constitution (`.specify/memory/constitution.md`) e `docs/interno/github-projects.md`.

Issue: $ARGUMENTS

## 1. Ler a issue

1. Extraia o número da issue do link. Aceite também `#N` ou só `N`. O repositório é `gitirana/buffd`.
2. Leia a issue com `gh issue view N --repo gitirana/buffd --json number,title,body,labels,milestone,state,url`.
3. Descubra a hierarquia com GraphQL:
   `gh api graphql -f query='query { repository(owner:"gitirana", name:"buffd") { issue(number: N) { parent { number title labels(first:10){nodes{name}} } subIssues(first:50) { nodes { number title state } } } } }'`
4. Leia o item no projeto (Status, Priority, Size, Spec) com `gh project item-list 2 --owner gitirana --format json --limit 200` e filtre pelo número da issue.
5. Resuma para mim em poucas linhas: tipo (épico ou tarefa), marco, spec, status, critérios de aceite e o que você vai fazer. Se a issue estiver fechada, pare e avise.

## 2. Decidir o caminho

### A. Épico de spec (`type: epic` + `spec-kit`)

1. Identifique a spec pelo título (`[Epic] 004 · ...`) ou pelo campo Spec, e o prompt dela em `specs/README.md`.
2. Se `specs/NNN-*` não existir: rode `/speckit-specify` usando o prompt do `specs/README.md` mais os requisitos e o objetivo da issue. Depois `/speckit-clarify`.
3. Feature com interface: confira se a seção "Design" da spec está preenchida e aprovada (princípio VIII). Se não estiver, pare, marque a issue com `status: needs design` e me diga quais telas faltam no Figma.
4. Com o design aprovado: `/speckit-plan`, `/speckit-tasks` e `/speckit-analyze`. Não siga com pendências do analyze.
5. Crie uma sub-issue para cada tarefa do `tasks.md` (ou para cada grupo coeso de tarefas, se forem muito pequenas):
   - `gh issue create --repo gitirana/buffd --title "<tarefa>" --body "<descrição, critérios de aceite e IDs das tarefas do tasks.md>" --label "<type:*>,<area:*>,spec-kit" --milestone "<marco do épico>" --project "Buffd"`
   - Ligue ao épico: `gh api graphql -f query='mutation { addSubIssue(input:{issueId:"<id do épico>", subIssueId:"<id da tarefa>"}) { issue { number } } }'` (IDs com `gh issue view N --json id`).
   - Preencha Priority, Size e Spec no projeto com `gh project item-edit` (IDs dos campos e opções em `gh project field-list 2 --owner gitirana --format json`).
   - Anote o número da issue ao lado da tarefa no `tasks.md`.
6. Mova o épico para **In progress** e me mostre a lista de sub-issues criadas. Não implemente nada nesse passo.

### B. Tarefa (sub-issue)

1. Pelo épico pai, encontre a pasta `specs/NNN-*` e as tarefas do `tasks.md` ligadas a esta issue. Se a spec ainda não tiver `tasks.md`, pare e peça para rodar o caminho A no épico.
2. Confira se a tarefa está em **Ready**: critérios claros e design aprovado. Se não estiver, diga o que falta e pare.
3. Crie a branch `tipo/N-descricao-curta` a partir da `main` atualizada (tipo: `feat`, `fix`, `chore`, `docs`, `test`, `refactor`).
4. Mova a issue para **In progress** no projeto.
5. Rode `/speckit-implement` limitado às tarefas desta issue. Testes primeiro quando o plano pedir, sem comentários no código e só com tokens e componentes do design system.
6. Rode análise, formatação e testes. Corrija até passar.
7. Commits no padrão `[nome-da-feature][TNNN #N]: descrição em inglês` (ver `CLAUDE.md`).
8. Abra o PR com `gh pr create` usando o modelo do repositório, com `Closes #N`, o que mudou, como testar e prints quando houver interface.
9. Mova a issue para **In review** e me mande o link do PR.

### C. Outras issues (chore, docs, design sem spec)

Siga os critérios de aceite da própria issue com o mesmo fluxo de branch, PR e status do caminho B, sem passar pelo Spec Kit.

## 3. Fechar

- Atualize o diário (`docs/interno/diario.md`) e o `CHANGELOG.md` quando a entrega mudar algo visível ou uma decisão.
- Se algo bloquear (dependência, design, dúvida de requisito), adicione `status: blocked`, comente na issue o motivo e me avise.
- Nunca faça merge sozinho, nunca dê push na `main` e nunca feche a issue manualmente: o merge do PR fecha a issue e o projeto move para Done.
