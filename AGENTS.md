# AGENTS.md

Instruções para o Codex (plano gratuito do ChatGPT) no Buffd. O Codex aqui faz tarefas pequenas e revisão; features e mudanças de arquitetura ficam com o Claude.

## Regras do projeto

Valem o `CLAUDE.md` e `.specify/memory/constitution.md`. As principais:

- Sem comentários no código.
- Textos visíveis só em `packages/buffd_flutter/lib/l10n/app_pt.arb`.
- Nenhum valor visual literal fora de `lib/core/design_system/tokens`.
- Uma feature só importa o que outra exporta em `<feature>.dart`.
- Não edite `packages/buffd_client/` nem arquivos gerados (`*.g.dart`, `*.freezed.dart`).
- Commits: `[nome-da-feature][TNNN #N]: descrição em inglês`.

## Tarefas para o Codex

- Revisar a branch antes do PR (`/review` contra a `main`): violações das regras acima, testes ausentes, nomes ruins. Responda em até 15 itens, sem reescrever o código.
- Corrigir avisos do `melos run analyze` e do `melos run format` apontados no log `.ai/logs/`.
- Adicionar ou ajustar chaves no `app_pt.arb` e rodar `flutter gen-l10n`.
- Criar o use case do Widgetbook e a linha em `docs/design/code-connect.md` de um componente já implementado.
- Regenerar goldens de um componente quando a mudança visual já foi aprovada.

Antes de terminar, rode `bash scripts/ia/verificar.sh` e só conclua com todas as etapas OK. Se a tarefa exigir mudar regra de negócio, contrato de endpoint ou a spec, pare e diga que é tarefa para o Claude.
