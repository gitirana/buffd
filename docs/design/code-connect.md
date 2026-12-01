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
| TextField | Página do componente | `lib/core/design_system/components/app_text_field.dart` (`AppTextField`, `AppTextFieldView`) | `test/goldens/design_system/app_text_field_test.dart` | Implementado |
| GameCard | Página GameCover e GameCard | `lib/core/design_system/components/game_card.dart` (`GameCard`) | `test/goldens/design_system/game_card_test.dart` | Implementado |
| RatingStars | Página RatingStars | `lib/core/design_system/components/rating_stars.dart` (`Star`, `RatingStars`) | `test/goldens/design_system/rating_stars_test.dart` | Implementado |
| Avatar | Página do componente | `lib/core/design_system/components/app_avatar.dart` (`AppAvatar`) | `test/goldens/design_system/app_avatar_test.dart` | Implementado |
| StatusChip | Página do componente | `lib/core/design_system/components/status_chip.dart` (`StatusChip`, `GameStatus`) | `test/goldens/design_system/status_chip_test.dart` | Implementado |
| NavItem, BottomNavigation, SideNavigation | Página Navegação | `lib/core/design_system/components/app_navigation.dart` (`NavItem`, `AppBottomNavigation`, `AppSideNavigation`) | `test/goldens/design_system/app_navigation_test.dart` | Implementado |
| GameBadge (XP, Streak, Coins) | Página do componente | `lib/core/design_system/components/game_badge.dart` (`GameBadge`) | `test/goldens/design_system/game_badge_test.dart` | Implementado |
| Icon (27 ícones) | Página Ícones | `lib/core/design_system/icons/app_icons.dart` (`AppIcons`) | `test/goldens/design_system/icon_test.dart` | Implementado |
| ProgressBar | Página ProgressBar | `lib/core/design_system/components/app_progress_bar.dart` (`AppProgressBar`) | `test/goldens/design_system/app_progress_bar_test.dart` | Implementado |
| GameCover | Página GameCover e GameCard | `lib/core/design_system/components/game_cover.dart` (`GameCover`) | `test/goldens/design_system/game_cover_test.dart` | Implementado |
| TopBar | Página TopBar | `lib/core/design_system/components/top_bar.dart` (`AppTopBar.main`, `AppTopBar.back`) | `test/goldens/design_system/top_bar_test.dart` | Implementado |
| Toast | Página Toast | `lib/core/design_system/components/app_toast.dart` (`AppToast`, `AppToast.show`) | `test/goldens/design_system/app_toast_test.dart` | Implementado |
| Sheet | Página Sheet | `lib/core/design_system/components/app_sheet.dart` (`AppSheet`, `AppSheet.show`) | `test/goldens/design_system/app_sheet_test.dart` | Implementado |

Status: Planejado → No Figma → Implementado → Vinculado.

Os use cases ficam no catálogo em `packages/buffd_flutter/widgetbook/lib/components/`, com o link do componente no Figma (`designLink`); a página de fundamentos fica em `lib/foundations/`. Para abrir: `cd packages/buffd_flutter/widgetbook` e `flutter run -d chrome`. Depois de mudar um use case, rode `dart run build_runner build` na mesma pasta. Os goldens versionados são os de CI do alchemist (`goldens/ci/`, texto em blocos); os goldens com texto real de cada sistema (`goldens/windows/`, `macos/`, `linux/`) servem para conferência local e ficam fora do git.

## Modelo de descrição no Figma

```
Widget: lib/core/design_system/components/game_card.dart
Uso: GameCard(title: title, meta: meta, coverUrl: url, status: StatusChip(...), onTap: () {})
Variantes: Layout=Horizontal|Vertical
```

## Como vincular um componente novo

1. Criar o componente no Figma, com variantes e propriedades, usando só variáveis.
2. Criar o widget com as mesmas propriedades como parâmetros e o golden test de cada variante.
3. Adicionar o widget ao Widgetbook com o link do frame.
4. Preencher a descrição do componente no Figma.
5. Atualizar esta tabela.
