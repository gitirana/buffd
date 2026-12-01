# Vínculo Figma ↔ código

Cada componente do design system existe com o mesmo nome no Figma e no Flutter. Esta tabela é a fonte do vínculo entre os dois.

## Situação do Code Connect

O Code Connect do Figma, que mostra o código do widget dentro do Dev Mode, continua indisponível: a documentação do Figma o restringe aos planos Organization e Enterprise, e o arquivo está num plano de estudante com assento Full. Até lá, o vínculo é mantido de três formas:

1. Esta tabela, atualizada a cada componente novo.
2. A descrição de cada componente no Figma, com o caminho do widget e um exemplo de uso.
3. O catálogo de widgets (Widgetbook), em que cada widget aponta para o frame do Figma correspondente.

Quando o plano permitir, cada linha desta tabela vira um mapeamento de Code Connect com o rótulo Flutter (ver [roadmap](../roadmap.md)).

## Componentes

Todo componente usa só tokens semânticos e é testado nos dois temas: cada golden test roda em Gamer e Cozy.

| Componente | Figma | Widget Flutter | Golden test | Status |
| --- | --- | --- | --- | --- |
| Button | Página do componente | `lib/core/design_system/components/app_button.dart` (`AppButton`, `AppButtonView`) | `test/goldens/design_system/app_button_test.dart` | Implementado |
| TextField | Página do componente | `lib/core/design_system/components/app_text_field.dart` | — | No Figma |
| GameCard | Página GameCover e GameCard | `lib/core/design_system/components/game_card.dart` | — | No Figma |
| RatingStars | Página RatingStars | `lib/core/design_system/components/rating_stars.dart` | — | No Figma |
| Avatar | Página do componente | `lib/core/design_system/components/app_avatar.dart` (`AppAvatar`) | `test/goldens/design_system/app_avatar_test.dart` | Implementado |
| StatusChip | Página do componente | `lib/core/design_system/components/status_chip.dart` | — | No Figma |
| NavItem, BottomNavigation, SideNavigation | Página Navegação | `lib/core/design_system/components/app_navigation.dart` | — | No Figma |
| GameBadge (XP, Streak, Coins) | Página do componente | `lib/core/design_system/components/game_badge.dart` | — | No Figma |
| Icon (27 ícones) | Página Ícones | `lib/core/design_system/icons/app_icons.dart` (`AppIcons`) | `test/goldens/design_system/icon_test.dart` | Implementado |
| ProgressBar | Página ProgressBar | `lib/core/design_system/components/app_progress_bar.dart` | — | No Figma |
| GameCover | Página GameCover e GameCard | `lib/core/design_system/components/game_cover.dart` | — | No Figma |
| TopBar | Página TopBar | `lib/core/design_system/components/top_bar.dart` (`AppTopBar.main`, `AppTopBar.back`) | `test/goldens/design_system/top_bar_test.dart` | Implementado |
| Toast | Página Toast | `lib/core/design_system/components/app_toast.dart` | — | No Figma |
| Sheet | Página Sheet | `lib/core/design_system/components/app_sheet.dart` | — | No Figma |

Status: Planejado → No Figma → Implementado → Vinculado.

Os use cases no Widgetbook entram com o catálogo (T033, #9). Os goldens versionados são os de CI do alchemist (`goldens/ci/`, texto em blocos); os goldens com texto real de cada sistema (`goldens/windows/`, `macos/`, `linux/`) servem para conferência local e ficam fora do git.

## Modelo de descrição no Figma

```
Widget: lib/core/design_system/components/game_card.dart
Uso: GameCard(game: game, onTap: () {})
Variantes: Size=Small|Medium|Large, State=Default|Pressed|Loading
```

## Como vincular um componente novo

1. Criar o componente no Figma, com variantes e propriedades, usando só variáveis.
2. Criar o widget com as mesmas propriedades como parâmetros e o golden test de cada variante.
3. Adicionar o widget ao Widgetbook com o link do frame.
4. Preencher a descrição do componente no Figma.
5. Atualizar esta tabela.
