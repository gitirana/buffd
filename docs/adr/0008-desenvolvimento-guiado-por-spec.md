# 0008. Desenvolvimento guiado por especificação com Spec Kit

- **Status:** Aceito
- **Data:** 2026-11-30

## Contexto

Agentes de IA aceleram a implementação, mas produzem código inconsistente quando recebem pedidos vagos. O projeto precisa de um registro de o que cada feature faz e por quê, separado de como ela é feita.

## Decisão

Usar o GitHub Spec Kit. Cada feature passa por `spec.md` (o quê e por quê), `plan.md` (como, validado contra a constitution) e `tasks.md` (passos implementáveis) antes de qualquer código. As regras gerais ficam em `.specify/memory/constitution.md`.

## Consequências

- Positivas: escopo explícito por feature; agentes trabalham a partir de tarefas pequenas e verificáveis; histórico de decisões de produto versionado junto com o código.
- Negativas: mais tempo antes do primeiro código de cada feature; specs precisam ser mantidas quando o escopo muda.
- Obrigatório: código fora de uma tarefa listada não entra na `main`; todo `plan.md` tem a seção "Constitution Check".

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Issues no GitHub como única especificação | Sem estrutura nem ligação com o plano técnico |
| Prompts livres para os agentes | Resultado inconsistente e sem rastreabilidade |
