# Contrato: `docs/design/tokens/temas.json` → tokens do Flutter

Entrada do gerador `packages/games_app_flutter/tool/generate_tokens.dart`.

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

## Saída

- `lib/core/design_system/tokens/app_tokens.g.dart`: uma `ThemeExtension<AppTokens>` com uma instância por tema e a constante da `versao`.
- `lib/core/design_system/tokens/app_spacing.g.dart`: espaçamentos compartilhados.
- `lib/core/design_system/tokens/app_typography.g.dart`: estilos de texto que recebem a família do tema.

Os arquivos gerados são versionados. O CI roda o gerador e falha se houver diferença.
