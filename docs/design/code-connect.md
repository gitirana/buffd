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

## Padrões

Os padrões combinam componentes e seguem as mesmas regras: só tokens, golden nos dois temas e use case no catálogo, na pasta Padrões. Os widgets que colidem com nomes do Material levam o prefixo `App` (`AppFilterChip`, `AppStepper`, `AppTooltip`).

| Padrão | Figma | Widget Flutter | Golden test | Status |
| --- | --- | --- | --- | --- |
| SectionHeader | Página Padrões | `lib/core/design_system/patterns/section_header.dart` (`SectionHeader`) | `test/goldens/design_system/section_header_test.dart` | Implementado |
| AchievementBadge (Icon, Count, Total) | Página Padrões | `lib/core/design_system/patterns/achievement_badge.dart` (`AchievementBadge.icon`, `.count`, `.total`) | `test/goldens/design_system/achievement_badge_test.dart` | Implementado |
| NowPlayingCard | Página Padrões | `lib/core/design_system/patterns/now_playing_card.dart` (`NowPlayingCard`) | `test/goldens/design_system/now_playing_card_test.dart` | Implementado |
| ActivityItem | Página Padrões | `lib/core/design_system/patterns/activity_item.dart` (`ActivityItem`) | `test/goldens/design_system/activity_item_test.dart` | Implementado |
| EmptyState | Página Padrões | `lib/core/design_system/patterns/empty_state.dart` (`EmptyState`) | `test/goldens/design_system/empty_state_test.dart` | Implementado |
| Skeleton (Line, Block, Circle, Cover) | Página Padrões | `lib/core/design_system/patterns/skeleton.dart` (`Skeleton`, `SkeletonShape`) | `test/goldens/design_system/skeleton_test.dart` | Implementado |
| FilterChip | Página Padrões | `lib/core/design_system/patterns/app_filter_chip.dart` (`AppFilterChip`) | `test/goldens/design_system/app_filter_chip_test.dart` | Implementado |
| SelectionRow | Página Padrões | `lib/core/design_system/patterns/selection_row.dart` (`SelectionRow`) | `test/goldens/design_system/selection_row_test.dart` | Implementado |
| Stepper | Página Padrões | `lib/core/design_system/patterns/app_stepper.dart` (`AppStepper`) | `test/goldens/design_system/app_stepper_test.dart` | Implementado |
| Tooltip | Página Padrões | `lib/core/design_system/patterns/app_tooltip.dart` (`AppTooltip`, `AppTooltipView`) | `test/goldens/design_system/app_tooltip_test.dart` | Implementado |
| FavoriteToggle | Página Padrões | `lib/core/design_system/patterns/favorite_toggle.dart` (`FavoriteToggle`) | `test/goldens/design_system/favorite_toggle_test.dart` | Implementado |
| Checkbox | Página Padrões | `lib/core/design_system/patterns/app_checkbox.dart` (`AppCheckbox`) | `test/goldens/design_system/app_checkbox_test.dart` | Implementado |
| SocialButton | Página Padrões | `lib/core/design_system/patterns/social_button.dart` (`SocialButton`, `AuthProvider`) | `test/goldens/design_system/social_button_test.dart` | Implementado |
| PageIndicator | Página Padrões | `lib/core/design_system/patterns/page_indicator.dart` (`PageIndicator`) | `test/goldens/design_system/page_indicator_test.dart` | Implementado |
| Switch | Página Padrões | `lib/core/design_system/patterns/app_switch.dart` (`AppSwitch`) | `test/goldens/design_system/app_switch_test.dart` | Implementado |
| ListRow | Página Padrões | `lib/core/design_system/patterns/list_row.dart` (`ListRow`, `ListRowChevron`, `ListRowTone`) | `test/goldens/design_system/list_row_test.dart` | Implementado |
| TabItem e Tabs | Página Padrões | `lib/core/design_system/patterns/app_tabs.dart` (`AppTabs`) | `test/goldens/design_system/app_tabs_test.dart` | Implementado |
| StatItem | Página Padrões | `lib/core/design_system/patterns/stat_item.dart` (`StatItem`) | `test/goldens/design_system/stat_item_test.dart` | Implementado |
| UserRow | Página Padrões | `lib/core/design_system/patterns/user_row.dart` (`UserRow`) | `test/goldens/design_system/user_row_test.dart` | Implementado |
| FavoriteSlot | Página Padrões | `lib/core/design_system/patterns/favorite_slot.dart` (`FavoriteSlot`) | `test/goldens/design_system/favorite_slot_test.dart` | Implementado |
| Callout | Página Padrões | `lib/core/design_system/patterns/callout.dart` (`Callout`, `CalloutTone`) | `test/goldens/design_system/callout_test.dart` | Implementado |
| FileDropZone | Página Padrões | `lib/core/design_system/patterns/file_drop_zone.dart` (`FileDropZone`) | `test/goldens/design_system/file_drop_zone_test.dart` | Implementado |
| SelectField | Página Padrões | `lib/core/design_system/patterns/select_field.dart` (`SelectField`) | `test/goldens/design_system/select_field_test.dart` | Implementado |

## Acessibilidade

`test/core/design_system/accessibility_test.dart` passa por todos os componentes e padrões e confere: rótulo em todo elemento tocável, área de toque de pelo menos 48 px, layout sem estouro com o texto em 200%, nenhuma animação com "reduzir animações" ligado e contraste AA (4,5:1) dos pares de tokens de texto nos dois temas. O contraste é calculado dos tokens, porque a verificação por pixels do Flutter confunde ícones e serrilhado com texto.

Elementos menores que 48 px usam `TapTarget` (`lib/core/design_system/components/tap_target.dart`), que reserva a área de toque em volta do desenho sem mudar o tamanho visual. Não é um componente do Figma: é a regra de toque mínimo aplicada no código.

Pendente no Figma: `text/secondary` sobre `primary/subtle` no Cozy dá 4,498:1, logo abaixo de AA. Aparece na descrição do SelectionRow selecionado; o teste desse par fica pulado até o ajuste do token.

Status: Planejado → No Figma → Implementado → Vinculado.

Os use cases ficam no catálogo em `packages/buffd_flutter/widgetbook/lib/components/` e `lib/patterns/`, com o link do componente no Figma (`designLink`); a página de fundamentos fica em `lib/foundations/`. Para abrir: `cd packages/buffd_flutter/widgetbook` e `flutter run -d chrome`. Depois de mudar um use case, rode `dart run build_runner build` na mesma pasta. Os goldens versionados são os de CI do alchemist (`goldens/ci/`, texto em blocos); os goldens com texto real de cada sistema (`goldens/windows/`, `macos/`, `linux/`) servem para conferência local e ficam fora do git.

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
