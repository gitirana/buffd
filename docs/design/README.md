# Design system

O Figma é a fonte de verdade dos tokens e dos componentes visuais. O app Flutter consome os mesmos nomes ([ADR 0009](../adr/0009-design-system-figma-como-fonte.md)).

- **Arquivo Figma:** [Buffd no Figma](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd) (link público só para visualização: pendente, ver [roadmap](../roadmap.md))
- **Style guide e temas:** [style-guide.md](style-guide.md) e [tokens/temas.json](tokens/temas.json)
- **Fluxo de design:** [fluxo-de-design.md](fluxo-de-design.md)
- **Vínculo Figma ↔ código:** [code-connect.md](code-connect.md)
- **Seção "Design" das specs:** [secao-design-spec.md](secao-design-spec.md)
- **Componentes:** [componentes.md](componentes.md)
- **Inventário de telas do MVP:** [inventario-de-telas.md](inventario-de-telas.md)

## Estado atual

- **Temas:** Gamer e Cozy como modos de uma única coleção de variáveis ([style guide](style-guide.md)).
- **Componentes:** 16 criados no Figma, cada um com página própria e prévia nos dois temas ([componentes.md](componentes.md)).
- **Tipografia:** uma fonte de títulos e uma de texto por tema, trocadas pelas variáveis `font/*` da coleção Tema.
- **Telas:** ainda não criadas ([inventário e ordem](inventario-de-telas.md)).

## Organização do arquivo

O arquivo segue a estrutura usual de design systems, com páginas separadoras entre os grupos ([ADR 0010](../adr/0010-figma-temas-como-modos.md)).

| Grupo | Páginas |
| --- | --- |
| Abertura | Capa, Leia-me, Changelog |
| Fundamentos | Style guide, Ícones |
| Componentes | Button, TextField, StatusChip, GameBadge, Avatar, RatingStars, ProgressBar, GameCover e GameCard, Navegação, TopBar, Toast, Sheet |
| Padrões | Padrões |
| Telas | 001 Transversais a 014 Sorteador (v1.1), uma página por spec |
| Entrega | Protótipo, Arquivo |

Cada página de componente tem a documentação (componente principal, variantes e uso) à esquerda e a prévia nos dois temas à direita.

## Tokens

### Coleções de variáveis

| Coleção | Modos | Conteúdo |
| --- | --- | --- |
| Primitives | Valor | Cores brutas de cada tema, com prefixo do tema (`gamer/ink/950`, `cozy/pink/300`); ocultas, só usadas por alias |
| Tema | Gamer, Cozy | 40 cores semânticas (incluindo as 12 tintas) e 4 raios |
| Spacing | Valor | `spacing/0, 2xs, xs, sm, md, lg, xl, 2xl, 3xl` = 0, 2, 4, 8, 12, 16, 24, 32, 48 |

Trocar de tema num frame é trocar o modo da coleção Tema no painel de propriedades. Um tema novo é um modo novo, sem mexer em componentes.

Lista completa dos tokens e regras de uso: [style-guide.md](style-guide.md#tokens-semânticos).

### Tipografia

| Tema | Títulos, Display e números | Texto, Label e Caption |
| --- | --- | --- |
| Gamer | Chakra Petch (Bold, SemiBold) | Inter (Regular, Medium, Semi Bold) |
| Cozy | Fredoka (SemiBold, Medium) | Nunito (Regular, SemiBold, Bold) |

Os estilos de texto têm a família e o peso ligados às variáveis `font/family/*` e `font/weight/*`. Trocar o modo da coleção Tema troca a fonte junto com as cores. Todas são Google Fonts com licença OFL, disponíveis no Flutter pelo pacote `google_fonts` ou empacotadas no app.

| Estilo | Tamanho / altura | Peso (variável) |
| --- | --- | --- |
| Display | 32 / 40 | display-bold |
| Heading/H1 | 24 / 32 | display-bold |
| Heading/H2 | 20 / 28 | display-semibold |
| Heading/H3 | 17 / 24 | display-semibold |
| Body/Large | 16 / 24 | body-regular |
| Body/Default | 14 / 20 | body-regular |
| Body/Strong | 14 / 20 | body-semibold |
| Label | 12 / 16 | body-medium |
| Caption | 11 / 14 | body-regular |
| Numeric/Stat | 20 / 24 | display-bold |

### Elevação

`Elevation/1` (cards) e `Elevation/2` (menus e modais).

## Do Figma ao Flutter

| Figma | Flutter |
| --- | --- |
| Modo `Gamer` da coleção Tema | `AppTokens.gamer` (uma instância de `AppTokens`) |
| `color/bg/canvas` | `context.tokens.colorBgCanvas` |
| `color/primary/on` | `context.tokens.colorPrimaryOn` |
| `radius/md` | `context.tokens.radiusMd` (varia por tema) |
| `spacing/md` | `AppSpacing.spacingMd` (igual em todos os temas) |
| Estilo `Heading/H1` | `AppTypography.typographyHeadingH1(context.tokens)` |

`AppTokens` é uma `ThemeExtension` gerada a partir de [tokens/temas.json](tokens/temas.json). Adicionar um tema é adicionar uma entrada no JSON: nenhum widget muda. As classes ficam em `packages/buffd_flutter/lib/core/design_system/tokens/`.

## Componentes

Especificação em [componentes.md](componentes.md); vínculo com os widgets em [code-connect.md](code-connect.md).

## Convenções de nome

- Variáveis: `categoria/grupo/nome` em inglês e kebab-case (`color/primary/on`).
- Primitivas: `tema/cor/tom` (`cozy/plum/700`).
- Componentes: nome em inglês, PascalCase, igual ao widget (`GameCard` ↔ `GameCard`).
- Variantes: `Propriedade=Valor` (`Size=Medium, State=Pressed`).
- Frames de tela: `NNN/Feature/Tela/Estado` (`004/Diario/RegistroRapido/Vazio`).
