# Movimento

Animações curtas que dão resposta ao toque e celebram conquistas. Todas respeitam a opção "reduzir movimento" do sistema: com ela ligada, só a mudança de cor ou opacidade acontece.

| Momento | Animação | Duração e curva | Flutter |
| --- | --- | --- | --- |
| Pressionar botão | Escala para 0,96 e volta; Primary ganha brilho rápido | 100 ms ao pressionar, 150 ms ao soltar, `easeOut` | `AnimatedScale` no `AppButton` |
| Favoritar | Coração cresce para 1,2 e volta, com troca de cor | 250 ms, `elasticOut` | `FavoriteToggle` |
| Ganhar XP | Toast entra de baixo, o número sobe contando até o total | 300 ms de entrada, 600 ms de contagem | `XpToast` |
| Zerar um jogo | Confete curto em volta da capa, badge "Zerado" aparece com escala e toast de XP maior | 1,2 s no total | `CompletionCelebration` |
| Trocar tema | Transição cruzada das cores | 200 ms, `easeInOut` | `AnimatedTheme` |
| Tooltip | Aparece com fade e leve deslocamento | 150 ms; na web, atraso de 300 ms no hover | `AppTooltip` |

## No Figma

Na página Protótipo, o fluxo principal usa Smart Animate e Dissolve entre as telas, o Button troca para o estado Pressed ao tocar (100 ms), o FavoriteToggle alterna entre Off e On (250 ms, curva Gentle) e a tela "Zerou" mostra confete e o toast de +50 XP. A escala de 0,96 do botão e a contagem do XP só existem no código: o Figma mostra a troca de estado.
