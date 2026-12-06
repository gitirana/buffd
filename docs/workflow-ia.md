# Workflow de IA do Buffd

Passo a passo do dia a dia: [almanaque-ia.md](almanaque-ia.md).

Como as IAs dividem o trabalho no Buffd para gastar o mínimo de tokens do Claude sem perder qualidade. O código, o DevOps e as decisões difíceis ficam com o Opus; texto, organização e tarefas pequenas saem dele.

## Onde o contexto era gasto

Medido nos arquivos do repositório e no histórico de commits das specs 001 e 002:

| Origem | Tamanho por execução | Frequência |
| --- | --- | --- |
| `speckit-implement` + `speckit-issue` carregados por issue | ~18 KB | toda sub-issue |
| `spec.md`, `plan.md`, `tasks.md`, `research.md`, `data-model.md`, contratos e quickstart da spec 002 | ~95 KB | lidos de novo a cada `/speckit-implement` e `/speckit-converge` |
| `gh project item-list --limit 200 --format json` | dezenas de KB | toda issue, só para ler o status |
| `speckit-converge` por issue | ~14 KB + releitura da spec | toda sub-issue |
| Saída completa de `melos run test`, `analyze` e goldens | variável, costuma ser a maior | várias vezes por issue, a cada tentativa de correção |
| Ritual de documentação (diário, estudo de caso, roadmap, CHANGELOG) | releitura dos quatro arquivos | 16 dos 97 commits são de registro |
| Figma MCP (`get_design_context`) | grande por frame | repetido quando a mesma tela é retomada |

A spec 002 tem 82 tarefas em 17 sub-issues. Com o fluxo antigo, cada sub-issue começava com perto de 130 KB de instruções e documentos antes da primeira linha de código. Com o pacote da issue, o contexto inicial fica entre 3 e 10 KB (medido nas issues #65 a #80).

## Quem faz o quê

| Executor | Onde roda | Tarefas |
| --- | --- | --- |
| **Opus** (Claude Code, conversa principal) | terminal | plan, tasks, analyze, implementação, testes de domínio, servidor, CI/CD, deploy, depuração difícil, decisões de arquitetura |
| **Haiku** (subagentes `verificador` e `explorador`) | dentro do Claude Code | rodar e resumir testes e análise, localizar código |
| **Sonnet** (subagente `figma-extrator`) | dentro do Claude Code | converter frames do Figma em ficha de implementação, uma vez por tela |
| **Antigravity CLI** (`agy`, lê o `GEMINI.md`) | terminal, conta Google | rascunho de spec e perguntas, agrupamento de sub-issues, descrição de PR, diário, estudo de caso, roadmap, CHANGELOG, ADR de decisão já tomada |
| **App Gemini** (Google AI Plus) | navegador | segunda leitura de spec longa, pesquisa de bibliotecas e serviços (Deep Research), textos do app |
| **Codex CLI** (ChatGPT gratuito, `AGENTS.md`) | terminal | `/review` da branch antes do PR, avisos de analyze e format, chaves do ARB, use case do Widgetbook, linha do code-connect |
| **Scripts** (`scripts/ia/`) | terminal | tudo que é mecânico: branch, status no projeto, pacote de contexto, criação de sub-issues, PR, verificação |

Os limites do Antigravity e do Codex gratuitos mudam com frequência. Quando um deles acabar no dia, a tarefa volta para o executor de cima na tabela (Codex → Antigravity → Haiku → Opus), nunca direto para o Opus por padrão.

## Fluxo automatizado

`scripts/ia/fluxo.py` é um atalho para o motor de rotas do Orquestra, que escolhe a IA de cada ação a partir de `scripts/ia/rotas.json`. No Windows, da raiz do repositório: `.\ia <ação> <argumentos>` (atalho para `python scripts/ia/fluxo.py`). O atalho acha o Orquestra pela variável `ORQUESTRA` ou pelo `~/.orquestra/instalacao.json`, gravado quando o app é aberto. A aba Fluxo do Orquestra roda as mesmas ações, com log ao vivo.

| Comando | Executor (em ordem de tentativa) | O que sobra para você |
| --- | --- | --- |
| `ia spec 003` | Antigravity → Sonnet | responder `perguntas.md` |
| `ia clarificar 003` | Antigravity → Sonnet | fluxo de design D1–D5 e aprovação da seção Design |
| `ia plano 003` | Opus (sessão interativa), bloqueado se o design não estiver aprovado | conferir plan e tasks |
| `ia subissues 003 <épico>` | Antigravity → Haiku, depois script | confirmar o JSON antes de criar as issues |
| `ia design 003` | Sonnet (interativo, usa o Figma MCP) | — |
| `ia tarefa 65 feat auth-servidor` | Opus (sessão interativa com `/buffd-tarefa`) | acompanhar e encerrar a sessão |
| `ia revisar 65` | Codex CLI (somente leitura) → Antigravity → Sonnet | decidir quais apontamentos corrigir |
| `ia pr 65 "<título>"` | Antigravity → Haiku, depois script | — |
| `ia entregar 65 "<título>"` | revisar, confirmação, pr | confirmar que a revisão está resolvida |
| `ia docs "<o que foi entregue>"` | Antigravity → Haiku | conferir o diff e commitar |
| `ia pequena "<descrição>"` | Codex CLI → Sonnet | — |
| `ia verificar` | script | — |
| `ia converge 003` | Opus (sessão interativa) | — |

- Quando um executor termina com erro de cota (429, quota, usage limit) ou não está instalado, o fluxo passa para o próximo da lista. Qualquer outro erro para o fluxo, para não gastar um modelo mais caro com um problema real.
- O Antigravity roda em modo de impressão com `--dangerously-skip-permissions` dentro do repositório, porque sem isso não consegue gravar arquivos sem interação. O `GEMINI.md` o proíbe de mexer em `packages/`, fazer commit ou push; confira sempre o `git diff` depois.
- Desde a versão 1.5.24 o Antigravity não lê o prompt pelo stdin: o `-p` recebe o prompt como argumento. O executor `agy` passa por `scripts/ia/agy.py`, que lê o prompt do stdin e o repassa no `-p`; acima de 24 mil caracteres (limite da linha de comando do Windows) grava o prompt num arquivo temporário em `.ai/prompts/` e pede ao agy que o leia. Como o motor vê `python` como comando, um agy não instalado para o fluxo em vez de passar ao próximo; nesse caso use `--executor`.
- O Google desligou o login com conta Google do Gemini CLI para contas pessoais em 18/06/2026; o substituto é o Antigravity CLI. Com o Google AI Plus a cota do Antigravity é a básica, renovada por semana (os limites maiores são do AI Pro e Ultra), então o fallback para o Haiku tende a acontecer no fim da semana.
- O Opus nunca é fallback automático: as ações dele são as que exigem o Opus.
- `ia rotas` lista as ações, `ia <ação> ... --simular` mostra o que seria executado e `ia uso` resume quantas vezes cada executor rodou ou foi pulado (`.ai/logs/fluxo.jsonl`).
- Para mudar um executor, edite a lista `executores` da etapa em `rotas.json`; os comandos de cada executor ficam na chave `executores` do mesmo arquivo.
- O que é só do Buffd fica em `scripts/ia/ganchos.py`: `preparar()` normaliza `spec`, `pasta_spec`, `issue` e `epico`, e `design_aprovado()` é o bloqueio do `plano`.

## Fluxo por spec (uma vez por feature)

1. `.\ia spec 003` → `specs/003-*/spec.md` e `perguntas.md`.
2. Autor responde `perguntas.md`; `.\ia clarificar 003` incorpora as respostas na seção Clarifications.
3. Fluxo de design D1–D5 no Figma e seção "Design" aprovada (inalterado).
4. `.\ia plano 003`: Opus roda `/speckit-plan`, `/speckit-tasks` e `/speckit-analyze` numa sessão nova.
5. `.\ia subissues 003 <épico>`: o Antigravity agrupa as tarefas em `.ai/subissues-003.json`, você confirma e o script cria as issues.
6. `.\ia design 003`: Sonnet (`figma-extrator`) grava uma ficha por tela em `specs/003-*/design/`, que entra no git.

## Fluxo por sub-issue

1. Sessão nova do Claude Code (ou `/clear`). Figma MCP desligado em `/mcp` se a issue não tiver interface.
2. `.\ia tarefa 65 feat auth-servidor` abre o Opus com `/buffd-tarefa`. O skill:
   - roda `scripts/ia/iniciar-tarefa.sh` (branch, status In progress, pacote `.ai/pacotes/65.md`);
   - lê só o pacote e as fichas de design;
   - implementa com testes primeiro;
   - chama o `verificador` (Haiku) a cada bloco e corrige só o que ele lista;
   - termina nos commits com "Pronto para entregar" e o comando de entrega. Feche a sessão com `/exit`.
3. `.\ia entregar 65 "[auth-perfil][T005-T014 #65]: add auth server foundation"`: o Codex revisa a branch (`.ai/revisao/65.md`), você confirma que os apontamentos foram resolvidos, o Antigravity escreve `.ai/pr/65.md` e o script abre o PR.

## Depois da entrega

- Ao fazer merge de um conjunto de PRs ou ao fechar um marco: `.\ia docs "<o que foi entregue>"`.
- Ao fim da spec: `.\ia converge 003`, uma única vez.

## Regras de economia no Claude Code

- Uma issue por sessão. `/clear` entre issues; evite `--continue` em sessões longas.
- Nunca colar logs na conversa: `scripts/ia/verificar.sh` e o `verificador` resumem.
- Arquivos grandes são lidos por seção (Grep pelo título), nunca inteiros.
- Busca no código vai para o `explorador`; leitura direta só do arquivo que vai ser editado.
- Edit em vez de reescrever arquivos.
- `/context` no início da sessão mostra o que está ocupando espaço (MCPs e skills incluídos).
- `/cost` ao fim de cada issue para acompanhar a evolução.

## Configuração local sugerida

`.claude/settings.json` (crie ou mescle com o seu; ele bloqueia leituras que não ajudam e libera os scripts sem pedir confirmação):

```json
{
  "permissions": {
    "allow": [
      "Bash(bash scripts/ia/*)",
      "Bash(python scripts/ia/*)",
      "Bash(git status*)",
      "Bash(git diff*)",
      "Bash(git add*)",
      "Bash(git commit*)",
      "Bash(serverpod generate*)",
      "Bash(dart run build_runner*)"
    ],
    "deny": [
      "Read(./docs/assets/**)",
      "Read(./pubspec.lock)",
      "Read(./packages/buffd_client/lib/src/protocol/**)",
      "Read(./packages/**/*.g.dart)",
      "Read(./packages/**/*.freezed.dart)",
      "Read(./packages/**/goldens/**)",
      "Read(./packages/buffd_flutter/lib/l10n/app_localizations*.dart)",
      "Read(./.specify/scripts/**)"
    ]
  }
}
```

Instalação numa máquina nova: `powershell -ExecutionPolicy Bypass -File scripts\setup-ia.ps1` (Node, Python, Antigravity CLI, Codex CLI, escopo `project` do GitHub CLI, logins e teste dos executores).
