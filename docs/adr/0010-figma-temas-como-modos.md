# 0010. Figma com assento Full: temas como modos e uma página por componente

- **Status:** Aceito (substitui as limitações descritas no [ADR 0009](0009-design-system-figma-como-fonte.md))
- **Data:** 2026-12-01

## Contexto

O arquivo começou no plano Starter do Figma, que limita a 3 páginas, 1 modo por coleção de variáveis e 20 chamadas mensais pelo MCP. Por isso os temas viviam em duas coleções com nomes iguais, os componentes ficavam presos a um tema e a criação parou no meio por falta de chamadas. O arquivo foi duplicado para uma equipe com plano de estudante e assento Full, que tem os limites do plano Profissional.

## Decisão

- Os dois temas viram modos de uma única coleção, **Tema**: Gamer (padrão) e Cozy. A coleção do Cozy foi removida, e o quadro do style guide dele passou a usar o modo.
- O arquivo segue a estrutura usual de design systems: Capa, Leia-me e Changelog; Fundamentos; uma página por componente; Padrões; uma página de telas por spec; Protótipo e Arquivo.
- Cada página de componente mostra uma prévia lado a lado nos dois temas.
- Novo arquivo: `https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd`. O arquivo antigo fica só como histórico.

## Consequências

- Positivas: qualquer frame troca de tema mudando o modo; um tema novo é só um modo novo; cada componente é achado e revisado isoladamente; o limite de chamadas deixa de travar o trabalho.
- Negativas: os links de frames do arquivo antigo não valem mais; o arquivo depende do assento Full da equipe de estudante.
- Obrigatório: todo componente e tela usa só variáveis da coleção Tema e de Spacing; nada é ligado direto às primitivas.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Continuar no Starter | Limite mensal de chamadas inviabiliza as 71 telas |
| Manter uma coleção por tema | Componentes presos a um tema e retrabalho para trocar |
| Plano Profissional pago | O plano de estudante oferece os mesmos limites sem custo |
