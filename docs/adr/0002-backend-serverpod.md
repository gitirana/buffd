# 0002. Backend próprio com Serverpod

- **Status:** Aceito
- **Data:** 2026-11-30

## Contexto

Várias regras do produto não podem rodar no cliente: cálculo de XP, ofensiva e ligas, status automático por inatividade, sincronização com a Steam e cache dos dados do IGDB. Elas exigem jobs agendados, idempotência e auditoria. Um BaaS (Firebase, Supabase) resolveria autenticação e banco, mas empurraria essas regras para funções isoladas e esconderia justamente a parte de engenharia que o projeto quer demonstrar.

## Decisão

Construir um backend próprio em Dart com Serverpod, PostgreSQL e Redis.

## Consequências

- Positivas: mesma linguagem no app e no servidor; modelos e cliente RPC gerados e tipados dos dois lados; ORM e migrações integrados; tarefas agendadas (future calls) para os jobs; framework de testes de integração com banco real.
- Negativas: comunidade menor que Node ou Spring; mais responsabilidade de infraestrutura (deploy, banco, backups) do que num BaaS.
- Obrigatório: o pacote `games_app_client` é sempre gerado (`serverpod generate`) e nunca editado à mão; todo endpoint tem teste de integração.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Supabase / Firebase | Rápido, mas regras de negócio espalhadas em funções e pouca demonstração de backend |
| Node.js + NestJS | Segunda linguagem sem ganho funcional para o produto |
| Go | Mais código de infraestrutura e sem tipos compartilhados com o app |
| Dart Frog | Mais leve, mas sem ORM, migrações e geração de cliente |
