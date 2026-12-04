---
name: buffd-tarefa
description: Implementa uma sub-issue de tarefa do Buffd com contexto mínimo (pacote da issue), verificação delegada e PR. Substitui o caminho B do speckit-issue e o speckit-implement por issue.
argument-hint: <número da issue> <tipo> <descricao-curta>   ex.: 65 feat auth-servidor
---

Implemente a issue abaixo (sub-issue de spec ou issue avulsa) gastando o mínimo de contexto. Regras do `CLAUDE.md` e da constitution continuam valendo.

Argumentos: $ARGUMENTS

## 1. Preparar (sem ler a spec)

1. Rode `bash scripts/ia/iniciar-tarefa.sh $ARGUMENTS`. Ele cria a branch, move a issue para In progress e gera `.ai/pacotes/<N>.md`.
2. Leia só `.ai/pacotes/<N>.md`. Não abra `spec.md`, `plan.md`, `tasks.md` ou `research.md` inteiros. Se faltar algo, leia apenas a seção citada (Grep pelo título).
3. Se a tarefa tem interface e não existe `specs/<NNN>/design/<tela>.md`, chame o subagente `figma-extrator` para cada tela antes de codar. Não chame o Figma nesta conversa.
4. Para descobrir onde algo está no código, use o subagente `explorador` em vez de abrir vários arquivos.

## 2. Implementar

- Ordem do pacote: testes de domínio primeiro, falhando, depois a implementação.
- Edite com Edit, não reescreva arquivos inteiros.
- Rode geradores (`serverpod generate`, `build_runner`) com saída silenciosa: `... >.ai/logs/gerar.log 2>&1 || tail -20 .ai/logs/gerar.log`.
- Não rode `melos` direto. Ao fim de cada bloco de tarefas, chame o subagente `verificador` e corrija só o que ele listar.
- Marque `[X]` no `tasks.md` apenas nas linhas das tarefas desta issue.

## 3. Encerrar

1. Commits no padrão `[nome-da-feature][TNNN #N]: descrição em inglês`. Não faça push nem abra PR.
2. Não atualize diário, estudo de caso, roadmap nem CHANGELOG (é do `.\ia docs`). Não rode `/speckit-converge`.
3. Termine com exatamente estas linhas, preenchendo o título no padrão de commit:

```
Pronto para entregar. Feche esta sessão (/exit) e rode:
.\ia entregar <N> "[nome-da-feature][TNNN-TNNN #N]: resumo em inglês"
```

Pare e avise se a tarefa exigir mudança de escopo, componente ausente no design system ou ação manual nas contas do autor.
