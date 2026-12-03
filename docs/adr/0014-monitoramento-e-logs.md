# 0014. Monitoramento com Sentry e logs JSON no servidor

- **Status:** Aceito
- **Data:** 2026-12-03

## Contexto

A RNF19 e os FR-023 a FR-026 pedem que os erros não tratados do app e do servidor cheguem a um serviço de monitoramento, com versão, ambiente e plataforma. Pedem também que o servidor gere logs estruturados de cada requisição e de cada erro, e que nem os relatos nem os logs contenham senhas, tokens ou dados pessoais. O plano tem de ser gratuito, e as chaves só podem ficar nos segredos do CI e do servidor.

## Decisão

- **Sentry, plano Developer gratuito,** com projetos separados `buffd-app` (`sentry_flutter`) e `buffd-server` (`sentry`):
  - Sem `SENTRY_DSN`, nada é enviado, como no ambiente local.
  - O ambiente é `staging`, e o release identifica a versão.
  - `sendDefaultPii: false`.
  - O DSN do app é público por design e entra no build por `--dart-define`. O domínio do projeto fica restrito a `gitirana.github.io`.
- **Limpeza dos eventos antes do envio,** com as mesmas regras nos dois pacotes:
  - saem os cabeçalhos `Authorization`, `Cookie` e `Set-Cookie`;
  - saem o corpo, os cookies e a query da requisição;
  - saem o IP e o e-mail do usuário;
  - saem as chaves com `password`, `token`, `secret` ou `email` em tags, contexts e breadcrumbs.
- **No servidor,** as exceções chegam pelo `ExceptionHandler` de diagnóstico do Serverpod.
- **Log JSON no stdout do servidor,** coletado pelo Render, gravado por um middleware do Relic (`pod.server.addMiddleware`):
  - por requisição: nível, horário, endpoint sem query, duração, status e um id aleatório;
  - por erro: só o tipo da exceção, porque a mensagem pode trazer dado sensível. O detalhe vai para o Sentry, já limpo.
- **Erro de teste:** com `SENTRY_TEST_ERROR=true`, o app e o servidor enviam um erro ao subir, para validar a configuração.

## Consequências

- Positivas: erros agrupados com contexto e sem dado pessoal; logs que dá para filtrar no Render; nada é enviado no desenvolvimento local.
- Negativas:
  - A limpeza é duplicada no app e no servidor, que não compartilham pacote. Um pacote comum só vale a pena com uma terceira regra em comum.
  - O `SessionLogWriter` do Serverpod não é API pública, então o log por requisição depende do middleware.
  - A cota gratuita de eventos do Sentry é mensal.
- O que passa a ser obrigatório: campo sensível novo entra na lista de limpeza com teste; nenhum log grava a mensagem de uma exceção.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Só os logs do Render | Sem agrupamento de erros nem contexto do app |
| Log JSON nativo do Serverpod (`consoleLogFormat: json`) | Não traz status nem nível e inclui as queries; os logs de sessão ficam desligados na homologação |
| `SessionLogWriter` próprio | Não faz parte da API pública do Serverpod 4.1.2 |
