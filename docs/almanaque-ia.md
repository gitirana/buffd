# Almanaque do workflow de IA

O que rodar em cada momento. Todos os comandos rodam no PowerShell, na raiz do buffd. O `.\ia` chama o motor de rotas do Orquestra; detalhes de quem executa cada ação: [workflow-ia.md](workflow-ia.md).

## Antes de começar qualquer issue

- Feche sessões antigas do Claude Code. Uma issue por sessão.
- Identifique o tipo da issue:
  - **Épico:** labels `type: epic` + `spec-kit`, título `[Epic] NNN · nome`.
  - **Sub-issue:** tem um épico como pai e tarefas `TNNN` no corpo.
  - **Issue avulsa:** bug, chore, docs ou design sem épico.
- Tipo da branch: `feat`, `fix`, `chore`, `docs`, `test` ou `refactor`.

## Ao receber um épico

Use o número da spec do título (`[Epic] 003 · catalogo` → `003`).

| Momento | Comando | Você faz |
| --- | --- | --- |
| 1. Início | `.\ia spec 003` | responde `specs/003-*/perguntas.md` |
| 2. Respostas prontas | `.\ia clarificar 003` | — |
| 3. Feature com interface | — | fluxo de design D1–D5 no Figma e `Status do design: Aprovado` na spec |
| 4. Design aprovado (ou spec sem interface) | `.\ia plano 003` | acompanha o Opus; feche a sessão quando o analyze não tiver pendências |
| 5. Plano conferido | `.\ia subissues 003 <nº do épico>` | confere o JSON e responde `s` |
| 6. Feature com interface | `.\ia design 003` | feche a sessão quando ele listar as fichas |
| 7. Commit dos artefatos da spec | — | branch `docs/<épico>-spec-003`, PR e merge |

Depois, cada sub-issue segue a seção abaixo, na ordem das fases do `tasks.md`.

## Ao receber uma sub-issue

| Momento | Comando | Você faz |
| --- | --- | --- |
| 1. Início | `.\ia tarefa 65 feat auth-servidor` | acompanha o Opus e aprova o que ele pedir |
| 2. O Opus escreveu "Pronto para entregar" | — | `/exit` para fechar o Claude Code |
| 3. Sessão fechada | copie o `.\ia entregar ...` que o Opus mostrou | lê `.ai/revisao/65.md` quando ele perguntar |
| 4a. Revisão sem problemas | responda `s` | o PR é aberto e a issue vai para In review |
| 4b. Revisão com problemas | responda `n`, depois `.\ia corrigir 65` | `/exit` quando aparecer "Correções feitas" |
| 5. Depois do 4b | `.\ia pr 65 "<título>"` | — |
| 6. PR aprovado | — | merge no GitHub (fecha a issue e move o card para Done) |

- A sessão caiu ou você fechou antes da hora: rode o mesmo `.\ia tarefa ...`. Ele retoma a branch existente.
- A tarefa pede mudança de escopo, componente ausente no design system ou ação nas suas contas: o Opus para e avisa. Resolva isso antes de continuar.

## Ao receber uma issue avulsa

Mesmo roteiro da sub-issue, com `.\ia tarefa <nº> <tipo> <descricao>`. Sem spec, o escopo são os critérios de aceite da issue.

Se for um ajuste mínimo dentro da branch atual (aviso do analyze, texto do ARB, use case do Widgetbook, linha do code-connect), use `.\ia pequena "<descrição>"` em vez de abrir uma sessão do Opus.

## PR já aberto sem passar pelo `entregar`

1. `.\ia revisar <nº>`
2. Com apontamentos: `.\ia corrigir <nº>`. O push atualiza o PR aberto.

## Depois de merges

| Quando | Comando |
| --- | --- |
| Fechou um grupo de PRs ou um marco | `.\ia docs "<o que foi entregue>"`, confira o `git diff` e commite |
| Todas as sub-issues da spec com merge | `.\ia converge 003` |
| Converge criou tarefas novas | `.\ia subissues 003 <nº do épico>` e volte para as sub-issues |
| Converge reportou convergência | `.\ia docs "spec 003 concluída"` e feche o épico |

## Quando algo sai do esperado

| Situação | O que fazer |
| --- | --- |
| "sem cota. Passando para o próximo executor" | nada: o fluxo já trocou de IA |
| "Nenhum executor disponível" | espere a cota renovar ou faça a etapa numa sessão do Opus |
| `⛔` no `plano` | o design não está aprovado na spec |
| "Não achei o Orquestra" | abra o app do Orquestra uma vez ou defina a variável `ORQUESTRA` com a pasta dele |
| Script falhou (gh, git, melos) | leia a mensagem, corrija e rode o mesmo comando de novo |
| Testes falhando fora de uma tarefa | `.\ia verificar` |
| Não sabe o que um comando vai fazer | acrescente `--simular` |
| Quer ver o consumo por IA | `.\ia uso` |

## Referência rápida

| Comando | Quando |
| --- | --- |
| `.\ia spec NNN` | início de um épico |
| `.\ia clarificar NNN` | perguntas da spec respondidas |
| `.\ia plano NNN` | design aprovado |
| `.\ia subissues NNN <épico>` | plano conferido ou converge com tarefas novas |
| `.\ia design NNN` | spec com interface, antes das sub-issues de tela |
| `.\ia tarefa <nº> <tipo> <descricao>` | início ou retomada de qualquer issue |
| `.\ia entregar <nº> "<título>"` | depois de fechar a sessão da tarefa |
| `.\ia revisar <nº>` | PR aberto sem revisão |
| `.\ia corrigir <nº>` | revisão com apontamentos |
| `.\ia pr <nº> "<título>"` | depois do `corrigir`, se ainda não há PR |
| `.\ia pequena "<descrição>"` | ajuste mínimo na branch atual |
| `.\ia docs "<resumo>"` | depois de merges relevantes |
| `.\ia converge NNN` | todas as sub-issues da spec com merge |
| `.\ia verificar` | checar format, analyze e testes |
| `.\ia rotas` / `.\ia uso` | listar ações / ver consumo |
