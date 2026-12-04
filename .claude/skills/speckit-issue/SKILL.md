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
4. Não liste os itens do projeto: o JSON é grande. Status e campos são alterados por `scripts/ia/projeto.sh`.
5. Resuma para mim em poucas linhas: tipo (épico ou tarefa), marco, spec, status, critérios de aceite e o que você vai fazer. Se a issue estiver fechada, pare e avise.

## 2. Decidir o caminho

### A. Épico de spec (`type: epic` + `spec-kit`)

1. Identifique a spec pelo título (`[Epic] 004 · ...`) ou pelo campo Spec, e o prompt dela em `specs/README.md`.
2. Se `specs/NNN-*` não existir: rode `/speckit-specify` usando o prompt do `specs/README.md` mais os requisitos e o objetivo da issue. Depois `/speckit-clarify`.
3. Feature com interface: confira se a seção "Design" da spec está preenchida e aprovada (princípio VIII). Se não estiver, pare, marque a issue com `status: needs design` e me diga quais telas faltam no Figma.
4. Com o design aprovado: `/speckit-plan`, `/speckit-tasks` e `/speckit-analyze`. Não siga com pendências do analyze.
5. Pare aqui e peça ao autor para rodar no Gemini CLI `/buffd:subissues specs/NNN-*` e depois `python scripts/ia/criar_subissues.py .ai/subissues-NNN.json <épico>`. O agrupamento e a criação das sub-issues não passam por esta conversa.
6. Mova o épico para **In progress** com `bash scripts/ia/projeto.sh <épico> Status "In progress"`. Não implemente nada nesse passo.

### B. Tarefa (sub-issue)

Use `/buffd-tarefa <N> <tipo> <descricao-curta>`. Ele trabalha só com o pacote da issue (`.ai/pacotes/<N>.md`) e não carrega o `speckit-implement`.

### C. Outras issues (chore, docs, design sem spec)

Siga os critérios de aceite da própria issue com o mesmo fluxo de branch, PR e status do caminho B, sem passar pelo Spec Kit.

## 3. Fechar

- Diário, estudo de caso, roadmap e `CHANGELOG.md` são atualizados pelo Gemini com `/buffd:docs`, não nesta conversa.
- Se algo bloquear (dependência, design, dúvida de requisito), adicione `status: blocked`, comente na issue o motivo e me avise.
- Nunca faça merge sozinho, nunca dê push na `main` e nunca feche a issue manualmente: o merge do PR fecha a issue e o projeto move para Done.
