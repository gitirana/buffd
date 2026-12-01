# Contrato: `docs/design/tokens/temas.json` → tokens do Flutter

Entrada do gerador `packages/buffd_flutter/tool/generate_tokens.dart`.

## Entrada

```text
{
  "versao": "<semver>",
  "temas": {
    "<tema>": {
      "nome": "<nome de exibição>",
      "brilho": "dark" | "light",
      "radius": { "<nome>": <número> },
      "color": { "<grupo>": { "<nome>": "#RRGGBB" | { "<nome>": "#RRGGBB" } } },
      "font": { "family": { "<nome>": "<família>" }, "weight": { "<nome>": "<peso>" } },
      "elevation"?: { "<nome>": <número> }
    }
  },
  "compartilhado": {
    "spacing": { "<nome>": <número> },
    "typography": { "<nome>": [<tamanho>, <altura de linha>, <peso numérico>] | "<família>" }
  }
}
```

## Regras de validação (o gerador falha com mensagem clara)

1. Todos os temas têm exatamente as mesmas chaves.
2. Cores no formato `#RRGGBB` ou `#RRGGBBAA`.
3. Pesos de fonte nominais mapeiam para `FontWeight` (`Regular` 400, `Medium` 500, `SemiBold`/`Semi Bold` 600, `Bold` 700, `ExtraBold` 800).
4. Nenhum nome repetido depois da conversão para camelCase.
5. Exatamente um tema com `brilho: dark` (Gamer) e um com `brilho: light` (Cozy).
6. Cada estilo de `typography` tem papel `display` (`display`, `heading-*`, `numeric-*`) ou `body` (`body-*`, `label`, `caption`), e o tema tem a variável de peso `font/weight/<papel>-<nome>`, com o nome tirado do peso numérico: 400 `regular`, 500 `medium`, 600 `semibold`, 700 ou mais `bold`. Assim o peso segue a variável do tema, como no Figma (no Cozy, `display-bold` é SemiBold). A entrada `typography.family`, que é texto, é ignorada: a família vem do tema.

## Saída

- `lib/core/design_system/tokens/app_tokens.g.dart`: uma `ThemeExtension<AppTokens>` com uma instância por tema (`AppTokens.gamer`, `AppTokens.cozy`, lista `AppTokens.values`), a constante `tokensVersion` e a extensão `context.tokens`.
- `lib/core/design_system/tokens/app_spacing.g.dart`: espaçamentos compartilhados em `AppSpacing` (`AppSpacing.spacingLg`).
- `lib/core/design_system/tokens/app_typography.g.dart`: estilos de texto em `AppTypography`, que recebem a família e o peso do tema (`AppTypography.typographyHeadingH1(context.tokens)`).

O código gerado já sai no formato do `dart format` e importa `package:material_ui/material_ui.dart`, porque o `package:flutter/material.dart` está depreciado desde o Flutter 3.47. O teste `test/tool/generate_tokens_test.dart` também compara os arquivos versionados com a saída do gerador.

Os arquivos gerados são versionados. O CI roda o gerador e falha se houver diferença.
