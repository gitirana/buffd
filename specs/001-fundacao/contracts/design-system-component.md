# Contrato: componente do design system

Vale para cada componente e padrão do FR-011.

## Widget

- Arquivo: caminho de `docs/design/code-connect.md` (componentes em `lib/core/design_system/components/`, padrões em `lib/core/design_system/patterns/`).
- Nome da classe igual ao do Figma (`Button` no Figma → `AppButton` só quando o nome colidir com o Flutter, como registrado no `code-connect.md`).
- Variantes do Figma viram enums (`ButtonVariant.primary`), propriedades viram parâmetros com os mesmos nomes.
- Só tokens de `AppTokens`, `AppSpacing` e `AppTypography`; textos recebidos por parâmetro, nunca literais.
- Semântica para leitores de tela, área de toque mínima de 48 px, respeito ao texto dinâmico e a `MediaQuery.disableAnimations`.

## Golden test

- `test/goldens/design_system/<componente>_test.dart`, um `GoldenTestGroup` com um cenário por variante, rodado nos temas Gamer e Cozy.
- Fontes do projeto carregadas antes dos testes (`flutter_test_config.dart`).

## Catálogo

- Use cases em `packages/games_app_flutter/widgetbook/`, um por variante, com o add-on de tema Gamer e Cozy.
- Descrição com o link do frame do Figma.

## Pronto quando

- Golden passando nos dois temas, use case no catálogo e linha do `code-connect.md` com widget, golden test e status "Implementado".
