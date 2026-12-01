# 0009. Design system com o Figma como fonte de tokens e componentes

- **Status:** Aceito
- **Data:** 2026-12-01

## Contexto

O app tem três alvos (web, iOS e Android) e muitas telas com os mesmos elementos (cards de jogo, notas, badges de XP). Sem uma fonte única, cores e espaçamentos divergem entre o design e o código. O design é gerado por IA a partir das specs, e a IA precisa de um conjunto fechado de componentes e tokens para não inventar estilos soltos. O arquivo do Figma está no plano Starter (3 páginas, 1 modo por coleção de variáveis, sem Code Connect).

## Decisão

- Tokens nascem como variáveis e estilos no Figma, em camadas: primitivas ocultas e tokens semânticos que apontam para elas.
- O tema Flutter usa os mesmos nomes dos tokens semânticos, numa `ThemeExtension` com instâncias clara e escura.
- Componentes existem com o mesmo nome no Figma e em `lib/core/design_system`, com o vínculo registrado em [code-connect.md](../design/code-connect.md).
- O design de cada feature é aprovado antes do `/speckit-plan` (princípio VIII da constitution), seguindo o [fluxo de design](../design/fluxo-de-design.md).
- Dentro das limitações do Starter: tema claro e escuro em duas coleções com nomes idênticos, e seções no lugar de páginas.

## Consequências

- Positivas: mudança de identidade visual afeta só as primitivas; a IA gera telas consistentes; o código não tem valores mágicos; o arquivo do Figma documenta o design para quem contribui.
- Negativas: cada mudança de token exige atualizar Figma e código até haver exportação automática; no Starter, trocar de tema no Figma exige trocar a coleção à mão.
- Obrigatório: nenhum valor visual literal fora de `lib/core/design_system/tokens`; todo componente novo passa pelo fluxo D0.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Tokens definidos no código e copiados para o Figma | O design viria depois do código, o contrário do fluxo desejado |
| Material 3 padrão sem design system próprio | Visual genérico, pouca identidade própria |
| Plano pago do Figma desde já | Custo sem necessidade antes de existirem componentes; reavaliado no roadmap |
