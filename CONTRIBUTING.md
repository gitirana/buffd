# Como contribuir

## Fluxo

1. Toda feature começa por uma spec em `specs/NNN-nome/` gerada com o Spec Kit.
2. Features com interface passam pelo [fluxo de design](docs/design/fluxo-de-design.md) antes do `/speckit-plan`.
3. Crie a branch com o mesmo nome da pasta da spec: `NNN-nome`.
4. Implemente seguindo `tasks.md`, com testes antes do código na camada de domínio.
5. Abra um PR para a `main` usando o template. O CI precisa passar.
6. Merge com squash; a mensagem final segue o padrão de commits.

## Padrão de commits

`[nome-da-feature][id-da-tarefa]: descrição em inglês`

| Caso | Exemplo |
| --- | --- |
| Tarefa com issue | `[biblioteca-diario][T012 #34]: add quick log sheet` |
| Tarefa sem issue | `[biblioteca-diario][T012]: add quick log sheet` |
| Fora de uma spec | `[setup][-]: add commit convention` |

O nome da feature é o da pasta da spec sem o número. O ID da tarefa vem do `tasks.md`, seguido do número da issue no GitHub.

## Definição de pronto

- Critérios de aceite da spec atendidos
- Telas implementadas iguais ao design aprovado, usando só tokens e componentes do design system
- Componente novo do design system com golden test, entrada no Widgetbook e linha em `docs/design/code-connect.md`
- Testes unitários, de widget e de integração cobrindo o comportamento novo
- Cobertura da camada de domínio em 80% ou mais
- `melos run analyze` sem avisos
- Textos traduzíveis em `lib/l10n`
- Telas novas com golden test e checagem de acessibilidade
- ADR criado se houve decisão de arquitetura
- CHANGELOG atualizado
- Entrada no diário do projeto (ao concluir a spec)
- Roadmap atualizado

## ADRs

Copie `docs/adr/0000-template.md`, use o próximo número livre e descreva contexto, decisão, consequências e alternativas. ADRs não são editados depois de aceitos: uma decisão nova substitui a antiga e aponta para ela.

## Planejamento

O planejamento fica no [GitHub Projects](https://github.com/users/gitirana/projects/2): um épico por spec, tarefas como sub-issues, marcos M0 a M5, e os campos Status, Priority e Size. Toda tarefa é sub-issue do épico da sua spec, e todo PR fecha uma issue com `Closes #N`.
