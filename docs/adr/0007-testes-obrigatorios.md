# 0007. Testes obrigatórios

- **Status:** Aceito
- **Data:** 2026-11-30

## Contexto

O projeto é mantido por uma pessoa, e usa agentes de IA na implementação. Sem uma rede de testes, mudanças feitas por agentes ou refatorações quebram comportamento sem ninguém perceber.

## Decisão

Testes são requisito de toda feature, aplicados pelo CI:

| Camada | Tipo | Ferramenta |
| --- | --- | --- |
| Domínio (app e servidor) | Unitário, escrito antes do código | `test`, `mocktail` |
| Telas e componentes | Widget e golden | `flutter_test`, `alchemist` |
| Endpoints | Integração com PostgreSQL real | `serverpod_test`, Docker |
| Fluxos críticos | Ponta a ponta | `patrol` |

## Consequências

- Positivas: refatorações seguras; agentes de IA têm critério objetivo de pronto; o CI documenta a qualidade publicamente.
- Negativas: cada feature leva mais tempo para ficar pronta.
- Obrigatório: cobertura mínima de 80% na camada de domínio; merge bloqueado se algum teste falhar.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Testar só o domínio | Deixa regressões visuais e de integração sem cobertura |
| Meta de cobertura global | Incentiva testes vazios em código de UI |
