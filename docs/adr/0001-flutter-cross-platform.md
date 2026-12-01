# 0001. Flutter para web, iOS e Android

- **Status:** Aceito
- **Data:** 2026-11-30

## Contexto

O produto precisa existir na web e como app nativo desde o lançamento. A falta de app nativo é a principal reclamação dos usuários do concorrente mais popular. O projeto tem um único desenvolvedor, então manter bases de código separadas por plataforma não é viável.

## Decisão

Usar Flutter com uma única base de código para web, iOS e Android.

## Consequências

- Positivas: uma base de código, UI idêntica nas três plataformas, golden tests que valem para todas, mesma linguagem do backend (ver [0002](0002-backend-serverpod.md)).
- Negativas: a versão web tem carregamento inicial maior e SEO limitado; páginas públicas indexáveis (perfil, review) podem precisar de renderização no servidor no futuro.
- Obrigatório: testar os fluxos críticos nos três alvos no CI.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| React Native + Expo | Bom suporte web, mas separaria a linguagem do app da do backend |
| Nativo (Swift + Kotlin) + web | Três bases de código para um desenvolvedor |
| Web responsiva (PWA) | Sem notificações e gestos nativos completos no iOS, que são justamente o que os usuários pedem |
