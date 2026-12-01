# 0003. Organização por feature

- **Status:** Aceito
- **Data:** 2026-11-30

## Contexto

O MVP tem 13 features com regras próprias. Organizar por camada técnica (todas as telas juntas, todos os repositórios juntos) espalha cada feature por várias pastas, dificulta encontrar código e incentiva dependências acidentais. Cada spec do Spec Kit também corresponde a uma feature.

## Decisão

Organizar o app e o servidor por feature. Cada feature tem suas camadas internas e expõe só um arquivo público. A estrutura detalhada está em [estrutura-de-pastas.md](../architecture/estrutura-de-pastas.md).

## Consequências

- Positivas: uma spec corresponde a uma pasta; features podem ser lidas, testadas e removidas isoladamente; dependências entre features ficam explícitas.
- Negativas: alguma duplicação aceitável entre features; exige disciplina para não colocar regra de negócio em `core/`.
- Obrigatório: lint que proíbe importar arquivos internos de outra feature; testes espelham a mesma estrutura.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Por camada (`screens/`, `repositories/`) | Escala mal e mistura features |
| Um pacote Dart por feature | Isolamento máximo, mas custo alto de configuração para um projeto solo; pode ser adotado depois |
