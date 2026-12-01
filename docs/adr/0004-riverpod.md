# 0004. Riverpod para estado e injeção de dependência

- **Status:** Aceito
- **Data:** 2026-11-30

## Contexto

O app precisa de estado assíncrono (dados do servidor), estado local offline e injeção de dependência que permita trocar implementações nos testes.

## Decisão

Usar Riverpod com geração de código (`riverpod_generator`) para estado e injeção de dependência.

## Consequências

- Positivas: providers substituíveis nos testes com `overrides`; tratamento de loading e erro padronizado com `AsyncValue`; pouco boilerplate.
- Negativas: curva de aprendizado da geração de código; exige `build_runner` no fluxo de desenvolvimento.
- Obrigatório: nenhum widget acessa repositório diretamente, só providers; providers de uma feature ficam dentro dela.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Bloc | Mais verboso para o mesmo resultado |
| Provider | Sem segurança em tempo de compilação e com injeção menos flexível |
| get_it + setState | Injeção sem reatividade; testes mais trabalhosos |
