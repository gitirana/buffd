# 0016. Workflow de IA multimodelo com roteamento por ação

- **Status:** Aceito
- **Data:** 2026-12-04

## Contexto

Na spec 002, cada sub-issue começava com cerca de 130 KB de instruções e documentos da spec no contexto do agente, antes da primeira linha de código. O mesmo modelo de maior custo fazia tudo: implementação, leitura de logs de teste, descrição de PR, diário e changelog. O gasto de tokens crescia com o número de issues, não com a dificuldade delas.

## Decisão

Separar o trabalho por tipo de ação e mandar cada uma para o executor mais barato que a resolve bem:

- **Claude Opus:** plano técnico, tarefas, implementação, CI/CD e depuração.
- **Subagentes Claude Haiku e Sonnet:** verificação (format, analyze, testes) com saída resumida, busca no código e extração de telas do Figma.
- **Antigravity CLI:** rascunho de spec, agrupamento de sub-issues, descrição de PR e documentação.
- **Codex CLI:** revisão da branch antes do PR e ajustes pequenos.
- **Scripts:** tudo que é mecânico (branch, status no GitHub Projects, criação de issues, PR).

Um orquestrador (`scripts/ia/fluxo.py`, rotas em `scripts/ia/rotas.json`) executa cada ação. Quando um executor fica sem cota, passa para o próximo da lista. O Opus recebe um pacote por issue (`scripts/ia/pacote_tarefa.py`) só com as tarefas e os trechos da spec que elas citam.

## Consequências

- Positivas: o contexto inicial por sub-issue caiu de cerca de 130 KB para 3 a 10 KB; texto e burocracia saem do modelo mais caro; o roteamento é configurável sem mexer em código.
- Negativas: três CLIs para instalar e autenticar; as cotas gratuitas mudam sem aviso; o Antigravity roda sem pedir permissão em modo não interativo, então todo diff dele é conferido antes do commit.
- Obrigatório: uma issue por sessão do Claude Code; logs de teste não entram na conversa principal; documentação do projeto só pelo `.\ia docs`.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Um único modelo para tudo | Custo proporcional ao volume, não à dificuldade |
| Spec Kit puro por issue (`/speckit-implement`) | Relê a spec inteira a cada issue |
| Gemini CLI | Login com conta pessoal desativado pelo Google em junho de 2026 |
