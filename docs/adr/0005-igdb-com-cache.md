# 0005. IGDB como fonte de dados, com cache próprio

- **Status:** Aceito
- **Data:** 2026-11-30

## Contexto

O app precisa de um catálogo completo de jogos. O IGDB é a base usada pelos principais concorrentes e é gratuito, mas limita a 4 requisições por segundo, não aceita chamadas diretas do navegador e exige parceria comercial e atribuição visível para uso comercial. A busca precisa responder em até 500 ms.

## Decisão

Usar o IGDB como fonte, acessado só pelo servidor, que mantém um cache em PostgreSQL. A busca do app consulta o cache; jogos ausentes são buscados no IGDB sob demanda e salvos.

## Consequências

- Positivas: busca rápida e independente da disponibilidade do IGDB; controle do limite de requisições num único ponto; possibilidade de agrupar edições do nosso jeito.
- Negativas: dados podem ficar defasados; é preciso um job de atualização incremental.
- Obrigatório: atribuição ao IGDB no app; pedido de parceria comercial antes de qualquer monetização; fila com limite de taxa para todas as chamadas.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| RAWG | Boa cobertura, mas plano gratuito com limite mensal de requisições; mantido como plano B |
| Chamar o IGDB direto do app | Proibido pelo IGDB e expõe credenciais |
| Base própria | Inviável para um projeto solo |
