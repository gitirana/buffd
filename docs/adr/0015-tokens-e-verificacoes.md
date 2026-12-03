# 0015. Tokens gerados do Figma e verificações próprias no CI

- **Status:** Aceito
- **Data:** 2026-12-03

## Contexto

O [ADR 0009](0009-design-system-figma-como-fonte.md) define o Figma como fonte dos tokens, e o `CLAUDE.md` proíbe valor visual literal fora de `lib/core/design_system/tokens`, texto visível fora de `lib/l10n` e import de arquivo interno entre features. O `very_good_analysis` não verifica nenhuma dessas regras. A spec 001 pede que elas falhem no CI (FR-004, FR-008, FR-009, FR-014, FR-017, FR-018).

## Decisão

- **Tokens:** o script `packages/buffd_flutter/tool/generate_tokens.dart` lê `docs/design/tokens/temas.json`, exportado das variáveis do Figma, e gera `lib/core/design_system/tokens/` como uma `ThemeExtension` por tema (Gamer e Cozy). Os nomes saem do caminho da variável (`color/bg/canvas` → `colorBgCanvas`). O job `tokens` do CI roda o script e falha se `git diff --exit-code` acusar diferença.
- **Verificações:** o script `packages/buffd_flutter/tool/check_conventions.dart`, testado e rodado no `melos run analyze`, falha com:
  - import de arquivo interno de outra feature;
  - texto literal visível em widget;
  - cor, espaçamento, raio ou tamanho de fonte literal fora dos tokens;
  - chave do `app_pt.arb` que nenhum código lê.
- **Traduções no CI:** o job `analyze` roda o `flutter gen-l10n` e falha se os arquivos gerados estiverem desatualizados ou se houver mensagem não traduzida.

## Consequências

- Positivas: nenhuma dependência nova; tokens e regras verificados a cada PR; a mensagem de erro aponta arquivo, linha e regra.
- Negativas: as regras são heurísticas sobre a AST e podem deixar passar formas novas de valor literal. Cada caso novo vira teste e regra.
- O que passa a ser obrigatório: mudar cor, fonte, espaçamento ou raio só pelo Figma, exportando de novo o `temas.json` e commitando o código gerado; texto novo sempre no `app_pt.arb`.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Style Dictionary | Adiciona Node ao monorepo só para gerar tokens |
| `custom_lint` com regras próprias | Exige um pacote de plugin e mais infraestrutura |
| DCM | Pago |
