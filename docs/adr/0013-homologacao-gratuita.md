# 0013. Homologação gratuita com Render, Neon e GitHub Pages

- **Status:** Aceito
- **Data:** 2026-12-03

## Contexto

A fundação (spec 001) precisa de um ambiente de homologação público para a web, o catálogo do design system e o servidor, sem custo e sem cartão de crédito cadastrado (FR-030). Ele também precisa seguir controles de segurança de mercado: só HTTPS, banco com TLS e usuário de menor privilégio, nenhum segredo no repositório ou no CI e limite de requisições (FR-029 a FR-038). Nenhum requisito da 001 usa cache, filas ou várias instâncias.

## Decisão

- **Servidor:** Web Service gratuito do Render, com a imagem de `packages/buffd_server/Dockerfile` no modo `staging`. O deploy automático da `main` só roda depois do CI verde, com health check em `/`.
- **Banco:** projeto gratuito do Neon, com TLS obrigatório e o usuário `buffd_app`, sem `CREATEROLE` nem `CREATEDB`.
- **Web e catálogo:** GitHub Pages, publicados juntos (`/buffd/` e `/buffd/catalogo/`) pelo `deploy.yml` com OIDC, sem token guardado.
- **APK Android:** artefato do workflow, assinado com a chave de debug e guardado por 30 dias.
- **Redis:** desligado.
- **Limite de requisições:** em memória, 60 por minuto por IP (`core/rate_limit`), com recusa 429.
- **Portas:** só a API fica exposta. O Insights e o servidor web do Serverpod não sobem, porque o `staging.yaml` não tem as seções deles.

## Consequências

- Positivas: custo zero e nenhum cartão em plataforma alguma. Os únicos segredos são a senha do banco e o segredo de serviço, que ficam nas variáveis do Render. Um deploy que falha no health check não derruba a versão anterior.
- Negativas:
  - O serviço do Render dorme depois de 15 minutos sem tráfego, então a primeira requisição é lenta. O estado "Verificando o servidor…" e o tempo limite do app cobrem isso.
  - O endpoint do Neon é público, porque o IP Allow é pago. TLS, credencial forte e exclusiva, menor privilégio e só dados fictícios compensam.
  - O limite em memória só funciona com uma instância.
  - O IP do limite vem do primeiro valor de `X-Forwarded-For`, o que precisa ser conferido contra cabeçalho forjado.
- O que passa a ser obrigatório: nenhum segredo em arquivo versionado; `staging.yaml` sem senhas; Dependabot, secret scanning e push protection ativos; a `main` só recebe merge com os checks obrigatórios verdes.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Oracle Always Free | Pede cartão, VM ociosa pode ser recuperada e exige manter o sistema operacional |
| Serverpod Cloud | Sem plano gratuito |
| Koyeb | Cota gratuita de 5 h por mês, insuficiente |
| Google Cloud Run | Exige conta de faturamento com cartão e não tem teto de gasto rígido |
| Postgres gratuito do Render | Expira em 30 dias |
| Supabase | Pausa depois de uma semana sem uso e traz serviços que a 001 não usa |
| Upstash (Redis) | Mais um endpoint público e mais um segredo sem uso real |
| Cloudflare Pages ou Firebase Hosting | Exigem token de API guardado no CI |
