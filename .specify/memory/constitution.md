# Constitution do Buffd

Regras que valem para todas as features. Specs, planos e tarefas que contrariem estes princípios devem ser corrigidos antes da implementação.

## Princípios

### I. Especificação antes do código

Toda feature começa com `spec.md`, `plan.md` e `tasks.md` gerados pelo Spec Kit. A spec descreve o quê e o porquê, sem detalhes de implementação. Código fora de uma tarefa listada não entra na `main`. Mudança de escopo atualiza a spec primeiro.

### II. Testes são obrigatórios (NÃO NEGOCIÁVEL)

- Na camada de domínio (app e servidor), o teste é escrito antes da implementação e precisa falhar antes de passar.
- Cada feature entrega: testes unitários do domínio, testes de widget das telas, golden tests dos componentes visuais e testes de integração dos endpoints com PostgreSQL real em container.
- Fluxos críticos (cadastro, registro de jogatina, ganho de XP, vínculo com a Steam) têm teste ponta a ponta.
- Cobertura mínima de 80% na camada de domínio, verificada no CI. Abaixo disso, o merge é bloqueado.
- Uma tarefa só está concluída com todos os testes passando.

### III. Organização por feature

- App e servidor são divididos em features (`auth`, `catalog`, `library`, `diary`, `reviews`, `lists`, `social`, `notifications`, `gamification`, `steam`, `partners`, `status_automation`, `import_export`).
- Cada feature tem as camadas `data`, `domain` e `presentation` (no servidor: `endpoints`, `domain`, `data`).
- Uma feature só usa outra pelo que ela exporta no arquivo público `<feature>.dart`. Importar arquivos internos de outra feature é proibido e verificado por lint.
- Código compartilhado sem regra de negócio fica em `core/`.

### IV. O servidor é a fonte da verdade

XP, ofensiva, ligas, conquistas, fichas e status automático são calculados só no servidor, de forma idempotente e com registro auditável de cada evento. O app exibe o resultado e nunca decide recompensas.

### V. Registro offline-first

Registrar jogatina, nota e status funciona sem conexão. As ações ficam numa fila local e sincronizam depois, com chave de idempotência para não duplicar registros nem XP.

### VI. Privacidade por padrão

- Conformidade com a LGPD: consentimento explícito, exportação e exclusão de dados.
- Recursos que expõem o usuário a outros (ser encontrável por amigos da Steam, "Aberto a jogar junto") são opt-in e começam desligados.
- Segredos e tokens ficam só no servidor.

### VII. Simplicidade

Implemente o mínimo que atende aos critérios de aceite. Nada de abstrações para casos que a spec não pede. Toda dependência nova precisa de justificativa no `plan.md`.

### VIII. Design antes do plano

- Nenhuma feature com interface passa para o `/speckit-plan` sem as telas aprovadas no Figma, incluindo os estados vazio, carregando, erro e sucesso, nos tamanhos celular (393 px) e web (1440 px).
- Toda `spec.md` com interface tem a seção "Design", com links diretos para os frames, os componentes usados e o fluxo do protótipo.
- O design segue o fluxo próprio descrito em `docs/design/fluxo-de-design.md`, que roda antes e em paralelo ao Spec Kit.

### IX. Fonte única de tokens e componentes

- Cores, tipografia, espaçamentos, raios e elevações nascem como variáveis e estilos no Figma. O tema Flutter usa os mesmos nomes; um valor só muda no código depois de mudar no Figma.
- Todo componente do design system existe com o mesmo nome no Figma e em `lib/core/design_system`, e o vínculo entre os dois é registrado em `docs/design/code-connect.md`.
- Widget novo do design system tem golden test e aparece no catálogo de componentes antes de ser usado numa feature.

### X. Documentação contínua

Ao fim de cada spec, marco de design ou decisão relevante, o diário (`docs/interno/diario.md`) recebe uma entrada e o estudo de caso (`docs/interno/estudo-de-caso.md`) é atualizado. Uso de IA é sempre declarado, com o que foi gerado e o que foi decidido e revisado por pessoa.

## Restrições técnicas

| Área | Decisão |
| --- | --- |
| App | Flutter stable, Dart 3, alvo web, iOS e Android |
| Estado e injeção | Riverpod com geração de código |
| Navegação | go_router |
| Modelos | freezed e json_serializable |
| Persistência local | drift |
| Backend | Serverpod, PostgreSQL, Redis |
| Monorepo | Melos com pub workspaces |
| Dados de jogos | IGDB acessado só pelo servidor, com cache em PostgreSQL |
| Integração Steam | Steam Web API, chamada só pelo servidor |
| Idioma | pt-BR no lançamento; todo texto em arquivos de tradução |
| Acessibilidade | Contraste AA, semântica para leitores de tela, texto dinâmico, opção de reduzir animações |
| Desempenho | Busca em até 500 ms (p95); registro rápido em até 1 s |
| Estilo de código | `very_good_analysis`, sem comentários no código |
| Design | Figma como fonte de tokens e componentes; catálogo de widgets com Widgetbook |

## Fluxo de desenvolvimento

1. `/speckit-specify` → `/speckit-clarify` → design aprovado no Figma (princípio VIII) → `/speckit-plan` → `/speckit-tasks` → `/speckit-analyze` → `/speckit-implement`.
2. Uma branch por feature com o nome da pasta da spec (`NNN-nome`).
3. Commits no padrão `[nome-da-feature][id-da-tarefa]: descrição em inglês` (detalhes no `CONTRIBUTING.md`).
4. PR com o template do repositório; o CI roda análise estática, formatação, testes e cobertura e bloqueia o merge se algo falhar.
5. Decisões de arquitetura relevantes geram um ADR em `docs/adr/`.
6. Agentes de IA podem implementar tarefas, mas todo PR tem revisão humana antes do merge.
7. Ao concluir uma spec, o PR final inclui a entrada no diário do projeto e a atualização do estudo de caso (princípio X).

## Governança

Esta constitution prevalece sobre qualquer outra prática do repositório. Alterações exigem um PR próprio, com justificativa, atualização da versão abaixo e, se mudar uma restrição técnica, um ADR. Todo `plan.md` contém a seção "Constitution Check" confirmando que o plano respeita estes princípios.

**Versão**: 1.1.1 | **Ratificada**: 2026-11-30 | **Última alteração**: 2026-12-01

| Versão | Mudança |
| --- | --- |
| 1.1.1 | Padrão de commits `[nome-da-feature][id-da-tarefa]: descrição em inglês` no lugar dos commits convencionais |
| 1.1.0 | Princípios VIII (design antes do plano), IX (fonte única de tokens e componentes) e X (documentação contínua) |
| 1.0.0 | Versão inicial |
