# Style guide

O app tem dois temas iniciais com as mesmas chaves de tokens. Um tema novo é só um conjunto novo de valores para essas chaves, sem mexer em componentes. Isso prepara o sistema de temas personalizáveis previsto para entregas futuras ([roadmap](../roadmap.md)).

- **Figma:** página Style guide, com um quadro por tema (cada um num modo da coleção Tema)
- **Tokens em JSON:** [tokens/temas.json](tokens/temas.json), fonte para gerar o tema do Flutter

## Os dois temas

| | Gamer | Cozy |
| --- | --- | --- |
| Clima | Gamer, escuro, "hardware" | Aconchegante, pastel, nicho gamer feminino |
| Fundo | Preto azulado em três camadas | Creme, branco e rosado |
| Cor principal | Roxo elétrico `#7452FF` | Rosa pastel `#F4A6C6` |
| Apoio | Ciano `#00E5FF` e magenta `#FF3D81` | Lavanda `#C9B6F2` e menta `#A8E6CF` |
| Texto | Branco azulado `#E8EAF2` | Ameixa `#4A3B4F` |
| Cantos | Retos: 4, 8, 12 | Arredondados: 8, 16, 24 |

## Tokens semânticos

Componentes usam só estes nomes, nunca hex.

| Grupo | Tokens | Regra de uso |
| --- | --- | --- |
| Fundos | `bg/canvas`, `bg/surface`, `bg/surface-alt` | Tela, cards, áreas de apoio |
| Bordas | `border/default`, `border/strong` | Divisores; campos e foco |
| Texto | `text/primary`, `text/secondary`, `text/disabled` | Sempre sobre fundos |
| Primária | `primary/default`, `hover`, `subtle`, `on`, `text` | `default` só como preenchimento, com `on` por cima; `text` para links e ícones sobre fundos |
| Secundária e acento | `secondary/default`, `secondary/on`, `accent/default`, `accent/on` | Só como preenchimento, com o `on` correspondente |
| Status | `success`, `danger`, `warning` + `on-*` + `*-text` | Chips com `on-*`; mensagens soltas com `*-text` |
| Gamificação | `game/xp`, `game/streak`, `game/on` | Badges de XP e ofensiva |
| Tintas | `tint/{primary, secondary, success, xp, warning, danger}/bg` e `/text` | Fundo e texto da mesma cor em tons diferentes: chips de status, etiquetas e avisos discretos |
| Raios | `radius/sm`, `md`, `lg`, `full` | Variam por tema |

A regra que mais importa: **no tema Cozy, nenhuma cor pastel é usada como texto**. Pastel é fundo; texto colorido usa as variantes `*-text`, mais escuras.

## Tintas

Pares de fundo e texto da mesma cor, usados quando a cor deve informar sem gritar. No Gamer o fundo é a cor a 20% sobre o canvas e o texto é a cor viva; no Cozy o fundo é o pastel bem claro e o texto é o tom escuro da mesma cor.

| Tinta | Gamer (fundo / texto) | Contraste | Cozy (fundo / texto) | Contraste |
| --- | --- | --- | --- | --- |
| primary | `#251A55` / `#A58FFF` | 5,87 | `#FCE4EE` / `#A93E70` | 4,84 |
| secondary | `#093843` / `#00E5FF` | 8,23 | `#EEE7FB` / `#6A4FB3` | 5,16 |
| success | `#153D30` / `#3DFFA2` | 9,20 | `#E2F5EC` / `#2E7A5B` | 4,57 |
| xp | `#3C3221` / `#FFC857` | 8,17 | `#FBF0D6` / `#86621A` | 4,91 |
| warning | `#3C261C` / `#FF8A3D` | 6,03 | `#FDEBDD` / `#9C5126` | 5,00 |
| danger | `#3C1A23` / `#FF4D5E` | 4,75 | `#FCE6E8` / `#A8404D` | 5,03 |

## Ajustes de acessibilidade

A paleta original foi mantida, com cinco ajustes para atingir contraste AA (4,5:1) em texto:

| Tema | Par | Original | Ajuste | Contraste |
| --- | --- | --- | --- | --- |
| Gamer | Texto branco no botão principal | `#7C5CFF` (4,35) | Primária `#7452FF` | 4,78 |
| Gamer | Texto sobre `danger` | Branco (3,24) | `on-danger` `#0B0D14` | 5,99 |
| Gamer | Link na cor primária | `#7C5CFF` (4,07) | `primary/text` `#A58FFF` | 6,72 |
| Cozy | Texto secundário | `#8E7C93` (3,64) | `#76647C` | 5,11 |
| Cozy | Texto colorido (links, sucesso, erro) | Pastéis (1,4 a 2,1) | `primary/text` `#A93E70`, `success-text` `#2E7A5B`, `danger-text` `#A8404D` | 5,2 a 5,8 |

Tokens novos, criados para fechar o sistema: `border/strong`, `text/disabled`, `primary/hover`, `primary/subtle`, `primary/text`, `secondary/on`, `accent/on`, `status/warning`, `status/*-text` e os tokens de gamificação.

## Tipografia

Gamer: Chakra Petch nos títulos e números, com cara de HUD de jogo, e Inter no texto. Cozy: Fredoka nos títulos e números, lúdica e arredondada, e Nunito no texto. Detalhes em [README do design system](README.md#tipografia).

## No Figma

![Style guide dos temas Gamer e Cozy no Figma](../assets/style-guide-temas.png)

Os temas também foram avaliados numa tela inicial hipotética, fora do fluxo das specs, com card de "Jogando agora", chips de status, badges de XP e ofensiva, review de amigo e barra de navegação.

## Minimalismo

O Buffd deve ser extremamente minimalista, limpo e intuitivo ([ADR 0012](../adr/0012-interface-minimalista.md)). Toda tela nova passa por este checklist antes da aprovação:

1. **Uma ação principal por tela.** As outras ações são ghost, ícone ou ficam no menu de mais opções.
2. **Espaço no lugar de caixas.** Listas e itens de feed não têm borda nem fundo; o agrupamento vem do espaçamento (`spacing/lg` entre itens, `spacing/xl` entre seções). Card com fundo só para o conteúdo em destaque da tela, como o "Jogando agora".
3. **Cor com significado.** A cor primária marca a ação principal, a navegação ativa e o progresso. Status, XP e ofensiva usam as tintas, nunca mais de dois destaques coloridos visíveis ao mesmo tempo além deles.
4. **No máximo três blocos de conteúdo no celular.** O resto vai para "Ver mais" ou para a tela própria.
5. **Ajuda sob demanda.** Nada de texto explicativo fixo; use tooltip, placeholder ou estado vazio.
6. **Texto curto.** Descrições longas truncadas em 2 linhas; metadados em uma linha só.
7. **Sem informação repetida.** Se a tela já diz o que é (título, nome do jogo, filtro ativo), o conteúdo não repete.
8. **Gamificação no momento certo.** Recompensas aparecem no toast depois da ação, não como avisos permanentes.
