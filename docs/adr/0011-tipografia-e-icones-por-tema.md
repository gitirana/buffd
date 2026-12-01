# 0011. Tipografia por tema e ícones da Tabler

- **Status:** Aceito
- **Data:** 2026-12-01

## Contexto

Os dois temas usavam Inter em tudo, como solução provisória. O Gamer precisava de títulos com mais cara de jogo, e o Cozy, de uma fonte mais macia para o público cozy. Os ícones eram desenhados à mão e não tinham par no código.

## Decisão

- **Gamer:** Chakra Petch nos títulos, Display e números; Inter no texto.
- **Cozy:** Fredoka nos títulos, Display e números; Nunito no texto.
- A família e o peso de cada estilo de texto ficam em variáveis de texto da coleção Tema (`font/family/*` e `font/weight/*`). O estilo é um só; o modo do tema escolhe a fonte.
- Ícones da **Tabler Icons** (MIT), traço 2 px em grade de 24 px. Os componentes `Icon/*` mantêm os mesmos IDs, então nenhuma instância foi trocada. No Flutter, o pacote `tabler_icons` (ou `flutter_tabler_icons`) usa os mesmos nomes.

## Consequências

- Positivas: trocar de tema troca cores e fontes juntos; nenhum estilo duplicado por tema; ícones com mais de 5.000 opções e o mesmo desenho no Figma e no código.
- Negativas: quatro famílias de fonte para carregar no app (mitigado com subconjuntos e só os pesos usados); Chakra Petch é mais estreita, então títulos longos quebram linha antes.
- Obrigatório: texto novo usa só os estilos de texto; ícone novo vem da Tabler, com o nome original na descrição do componente.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Inter nos dois temas | Os temas ficavam iguais na tipografia, sem personalidade |
| Space Grotesk no Gamer | Moderna, mas menos ligada ao universo de jogos |
| Nunito em tudo no Cozy | Os títulos ficavam pouco marcantes |
| Lucide ou Material Symbols | A Tabler tem traço igual ao estilo já desenhado e mais ícones de jogos |
