# Workflow de IA do Buffd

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
| **Gemini CLI** (`GEMINI.md`, `/buffd:*`) | terminal, conta Google | rascunho de spec e perguntas, agrupamento de sub-issues, descrição de PR, diário, estudo de caso, roadmap, CHANGELOG, ADR de decisão já tomada |
| **App Gemini** (Google AI Plus) | navegador | segunda leitura de spec longa, pesquisa de bibliotecas e serviços (Deep Research), textos do app |
| **Codex CLI** (ChatGPT gratuito, `AGENTS.md`) | terminal | `/review` da branch antes do PR, avisos de analyze e format, chaves do ARB, use case do Widgetbook, linha do code-connect |
| **Scripts** (`scripts/ia/`) | terminal | tudo que é mecânico: branch, status no projeto, pacote de contexto, criação de sub-issues, PR, verificação |

Os limites do Gemini e do Codex gratuitos mudam com frequência. Quando um deles acabar no dia, a tarefa volta para o executor de cima na tabela (Codex → Gemini → Haiku → Opus), nunca direto para o Opus por padrão.

## Fluxo automatizado

`scripts/ia/fluxo.py` escolhe a IA de cada ação a partir de `scripts/ia/rotas.json`. No Windows, da raiz do repositório: `.\ia <ação> <argumentos>` (atalho para `python scripts/ia/fluxo.py`).

| Comando | Executor (em ordem de tentativa) | O que sobra para você |
| --- | --- | --- |
| `ia spec 003` | Gemini CLI → Sonnet | responder `perguntas.md` |
| `ia clarificar 003` | Gemini CLI → Sonnet | fluxo de design D1–D5 e aprovação da seção Design |
| `ia plano 003` | Opus (sessão interativa), bloqueado se o design não estiver aprovado | conferir plan e tasks |
| `ia subissues 003 <épico>` | Gemini CLI → Haiku, depois script | confirmar o JSON antes de criar as issues |
| `ia design 003` | Sonnet (interativo, usa o Figma MCP) | — |
| `ia tarefa 65 feat auth-servidor` | Opus (sessão interativa com `/buffd-tarefa`) | acompanhar e encerrar a sessão |
| `ia revisar 65` | Codex CLI (somente leitura) → Gemini CLI → Sonnet | decidir quais apontamentos corrigir |
| `ia pr 65 "<título>"` | Gemini CLI → Haiku, depois script | — |
| `ia entregar 65 "<título>"` | revisar, confirmação, pr | confirmar que a revisão está resolvida |
| `ia docs "<o que foi entregue>"` | Gemini CLI → Haiku | conferir o diff e commitar |
| `ia pequena "<descrição>"` | Codex CLI → Sonnet | — |
| `ia verificar` | script | — |
| `ia converge 003` | Opus (sessão interativa) | — |

- Quando um executor termina com erro de cota (429, quota, usage limit) ou não está instalado, o fluxo passa para o próximo da lista. Qualquer outro erro para o fluxo, para não gastar um modelo mais caro com um problema real.
- O Opus nunca é fallback automático: as ações dele são as que exigem o Opus.
- `ia rotas` lista as ações, `ia <ação> ... --simular` mostra o que seria executado e `ia uso` resume quantas vezes cada executor rodou ou foi pulado (`.ai/logs/fluxo.jsonl`).
- Para mudar um executor, edite a lista `executores` da etapa em `rotas.json`; os comandos de cada executor ficam no topo de `fluxo.py`.

## Fluxo por spec (uma vez por feature)

1. **Gemini CLI** `/buffd:spec 003` → `specs/003-*/spec.md` e `perguntas.md`.
2. Autor responde `perguntas.md`. **Gemini CLI** incorpora as respostas na seção Clarifications.
3. Fluxo de design D1–D5 no Figma e seção "Design" aprovada (inalterado).
4. **Opus**, numa sessão nova: `/speckit-plan`, `/speckit-tasks`, `/speckit-analyze`. Corrija o que o analyze apontar e encerre com `/clear`.
5. **Gemini CLI** `/buffd:subissues specs/003-*` → `.ai/subissues-003.json`. Confira a tabela.
6. Terminal: `python scripts/ia/criar_subissues.py .ai/subissues-003.json <épico>`.
7. **Sonnet** (`figma-extrator`), uma vez por tela da spec, se a feature tiver interface. As fichas ficam em `specs/003-*/design/` e entram no git.

## Fluxo por sub-issue

1. Sessão nova do Claude Code (ou `/clear`). Figma MCP desligado em `/mcp` se a issue não tiver interface.
2. **Opus** `/buffd-tarefa 65 feat auth-servidor`. O skill:
   - roda `scripts/ia/iniciar-tarefa.sh` (branch, status In progress, pacote `.ai/pacotes/65.md`);
   - lê só o pacote e as fichas de design;
   - implementa com testes primeiro;
   - chama o `verificador` (Haiku) a cada bloco e corrige só o que ele lista.
3. **Codex CLI** `/review` na branch. Opus corrige só o que for procedente.
4. **Gemini CLI** `/buffd:pr 65` → `.ai/pr/65.md`.
5. Terminal: `bash scripts/ia/abrir-pr.sh 65 "[auth-perfil][T005-T014 #65]: add auth server foundation"`.

## Depois da entrega

- Ao fazer merge de um conjunto de PRs ou ao fechar um marco: **Gemini CLI** `/buffd:docs <o que foi entregue>`.
- Ao fim da spec: **Opus** roda `/speckit-converge` uma única vez, numa sessão nova.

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

Ferramentas: Gemini CLI (`npm i -g @google/gemini-cli`, login com a conta Google) e Codex CLI (`npm i -g @openai/codex`, login com a conta do ChatGPT). Os scripts usam Git Bash, Python e o GitHub CLI com o escopo `project`, já exigidos pelo Spec Kit.
