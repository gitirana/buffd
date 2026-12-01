# Research: Fundação do projeto

Decisões técnicas da 001. As escolhas de stack já fixadas na constitution não são reavaliadas aqui; só o que a spec deixou em aberto.

## R1. Hospedagem do servidor de homologação

- **Decision**: Render, plano gratuito de Web Service com imagem Docker do servidor (`packages/buffd_server/Dockerfile`), auto-deploy da `main` só depois do CI verde ("After CI checks pass") e health check do Render apontando para a raiz da API.
- **Rationale**: Gratuito sem cartão; expõe uma única porta por HTTPS (atende FR-031 sem regra de firewall); segredos em variáveis de ambiente do serviço; o auto-deploy pelo app do GitHub dispensa token de deploy no CI (FR-033); se o health check da versão nova falhar, a anterior continua no ar (edge case de migração).
- **Limitações aceitas**: o serviço dorme após 15 minutos sem tráfego (primeira requisição lenta, coberta pelo estado "verificando" e pelo tempo limite do FR-006); cota mensal de horas; sem rede privada de entrada.
- **Alternatives considered**: Oracle Always Free (rede privada real, mas pede cartão, VM ociosa pode ser recuperada em 7 dias e exige manutenção do SO); Serverpod Cloud (oficial, mas sem plano gratuito, a partir de US$ 5/mês); Koyeb (cota gratuita de 5 h/mês, insuficiente); Google Cloud Run (exige conta de faturamento com cartão e não tem teto de gasto rígido, viola FR-030).

## R2. Banco de dados da homologação

- **Decision**: Neon, plano gratuito, um projeto só para a homologação. Conexão com `sslmode=require`, usuário próprio do app sem papel de administração e senha gerada com 32+ caracteres.
- **Rationale**: Gratuito sem cartão e sem prazo de expiração; escala a zero quando ocioso; TLS obrigatório. É o padrão de mercado para homologação gratuita.
- **Limitações aceitas**: o endpoint é público; IP Allow e rede privada são pagos. Compensação: TLS, credencial forte e exclusiva, menor privilégio, só dados fictícios (FR-032, FR-038). Quando houver plano pago, ativar IP Allow.
- **Alternatives considered**: Postgres gratuito do Render (expira em 30 dias); Supabase (pausa após uma semana sem uso e traz serviços que a 001 não usa).

## R3. Redis

- **Decision**: Redis desligado na homologação e no ambiente local da 001 (`redis.enabled: false` explícito nos arquivos de configuração do Serverpod).
- **Rationale**: Nenhum requisito da 001 usa cache, pub/sub ou várias instâncias; os modelos de staging e produção do Serverpod já vêm com Redis desligado. Menos um serviço exposto e menos um segredo (princípio VII). O Redis entra na primeira feature que precisar (jobs ou cache), continuando na stack da constitution.
- **Alternatives considered**: Upstash gratuito (mais um endpoint público e mais um segredo sem uso real).

## R4. Publicação da web e do catálogo

- **Decision**: GitHub Pages do repositório público, num único deploy por merge: app web em `/` e Widgetbook em `/catalogo/`. Deploy com `actions/deploy-pages`, que usa o token OIDC do próprio GitHub.
- **Rationale**: Gratuito, HTTPS, sem nenhum segredo guardado (FR-033); o ambiente `github-pages` só aceita a `main`.
- **Alternatives considered**: Cloudflare Pages e Firebase Hosting (gratuitos, mas exigem token de API guardado no CI).

## R5. Build do Android

- **Decision**: `flutter build apk --release` com a assinatura de debug padrão, enviado como artefato do workflow (retenção de 30 dias).
- **Rationale**: Atende a RNF16 sem guardar keystore. A assinatura de loja entra no marco de lançamento (#30).

## R6. Monitoramento de erros e logs

- **Decision**: Sentry, plano gratuito Developer: `sentry_flutter` no app e `sentry` no servidor, com projetos separados e o ambiente `staging`. O DSN do app é público por design e entra no build via `--dart-define`; o do servidor fica numa variável de ambiente do Render. Sem DSN, o envio fica desligado (ambiente local). `sendDefaultPii: false` e um `beforeSend` que remove cabeçalhos, cookies, corpo de requisição e campos com nomes sensíveis. Logs do servidor em JSON no stdout (coletados pelo Render), com nível, horário, endpoint, duração, status e id da requisição.
- **Rationale**: Exigido pela RNF19; o plano gratuito cobre a homologação (1 usuário, cota mensal de erros). Restringir os domínios permitidos do projeto do app ao endereço do GitHub Pages evita uso indevido do DSN.
- **Alternatives considered**: só logs do Render (sem agrupamento de erros nem contexto do app).

## R7. Limite de requisições

- **Decision**: Limite em memória por IP (janela fixa, padrão de 60 requisições por minuto, configurável), em `core/rate_limit` do servidor, aplicado a todos os endpoints; o IP vem do primeiro valor de `X-Forwarded-For` atrás do proxy do Render. Acima do limite, o servidor responde com recusa por limite (HTTP 429).
- **Rationale**: Uma única instância na homologação dispensa armazenamento compartilhado (sem Redis, R3). Atende a RNF12 e o FR-036.
- **Alternatives considered**: limite no proxy (o plano gratuito do Render não oferece).

## R8. Geração dos tokens

- **Decision**: Script Dart em `packages/buffd_flutter/tool/generate_tokens.dart`. Ele lê `docs/design/tokens/temas.json` e gera `lib/core/design_system/tokens/` (cores, tipografia, espaçamento, raio, famílias de fonte) como uma `ThemeExtension` por tema (Gamer e Cozy), com nomes em camelCase derivados do caminho da variável (`color/bg/canvas` → `colorBgCanvas`). O CI roda o script e falha se `git diff --exit-code` acusar diferença (FR-009). Elevação: o gerador aceita o grupo quando ele existir; a versão 1.2.0 do arquivo não tem elevação.
- **Rationale**: Sem dependência nova; o arquivo exportado é a fonte (ADR 0009). Teste unitário do gerador escrito antes (princípio II).
- **Alternatives considered**: Style Dictionary (adiciona Node ao monorepo só para isso).

## R9. Fontes e ícones

- **Decision**: As fontes Chakra Petch, Inter, Fredoka e Nunito (licença OFL) ficam como assets do app; ícones com o pacote `flutter_tabler_icons`.
- **Rationale**: Fontes embarcadas deixam os goldens determinísticos e funcionam sem internet; `google_fonts` baixaria em tempo de execução. Os ícones seguem o ADR 0011.
- **Ajuste na implementação**: só os pesos usados pelas variáveis `font/weight/*`, em TTF estático por peso, baixados do Google Fonts e com o `OFL.txt` de cada família ao lado (`assets/fonts/<família>/`). O `test/flutter_test_config.dart` carrega todas as famílias do `FontManifest.json`. O tema usa `material_ui` no lugar do `package:flutter/material.dart`, depreciado no Flutter 3.47, e a preferência fica num `SharedPreferences` injetado por `core/storage/shared_preferences_provider.dart`, que o `bootstrap.dart` (T012) sobrescreve com a instância carregada antes do `runApp`.

## R10. Golden tests e catálogo

- **Decision**: `alchemist` (ADR 0007) com goldens de CI gerados no Ubuntu do GitHub Actions, um cenário por variante em cada tema. Widgetbook com `widgetbook_generator`: um use case por componente e variante, add-on de tema (Gamer e Cozy) e o link do frame do Figma na descrição de cada componente.
- **Rationale**: O alchemist separa goldens de CI (texto em blocos, estáveis entre máquinas) de goldens locais, o que resolve o edge case de diferença entre sistemas.
- **Ajuste na implementação**: o `widgetbook_generator` 3.24 exige `build ^4` e `analyzer <14`, então o workspace usa `build_runner ^2.16.1` (o 2.17.1 exige `build 5`) e o `analyzer` 13; o código gerado do Riverpod não muda. Como o `material_ui` tem um `ThemeData` próprio, o catálogo usa o `ThemeAddon<AppTokens>` genérico e monta o tema com `buildAppTheme` dentro de um `MaterialApp` do `material_ui`, no lugar do `MaterialThemeAddon`. As fontes do app vêm do `FontManifest.json` do pacote `buffd_flutter` e são registradas com o nome de família dos tokens. A página de fundamentos lê os mapas `colors`, `radii`, `AppSpacing.values` e `AppTypography.styles`, emitidos pelo gerador de tokens. A telemetria do gerador, que envia um hash do e-mail do git e a URL do repositório, fica desligada no `build.yaml` do catálogo.

## R11. Verificações customizadas de análise

- **Decision**: Um script Dart em `tool/check_conventions.dart`, rodado no CI e no `melos run analyze`, que falha quando: (a) um arquivo de `features/<a>/` importa um arquivo interno de `features/<b>/` (só `features/<b>/<b>.dart` é permitido); (b) um widget usa texto literal visível em `Text`, `semanticsLabel`, `tooltip` e similares fora de `lib/l10n`; (c) `Color(`, `Colors.`, `EdgeInsets` com números, `BorderRadius.circular(<número>)` ou `fontSize:` aparecem fora de `lib/core/design_system/tokens`.
- **Rationale**: O `very_good_analysis` não cobre essas regras e o `custom_lint` exige um pacote de plugin; um script com testes é o mínimo que atende FR-004, FR-014 e FR-018.
- **Alternatives considered**: `custom_lint` com regras próprias (mais infraestrutura); DCM (pago).

## R12. Internacionalização

- **Decision**: `flutter gen-l10n` com ARB em `lib/l10n/app_pt.arb`, `pt_BR` como único locale suportado.
- **Rationale**: Ferramenta oficial; o caminho `lib/l10n` segue o `CLAUDE.md` (o `estrutura-de-pastas.md` dizia `core/l10n` e será corrigido).
- **Ajuste na implementação**: o `gen-l10n` exige que o nome do ARB e o `@@locale` coincidam e não aceita `pt_BR` sem o arquivo base `pt`. O ARB é `app_pt.arb` com `@@locale: pt`, que no Flutter é o português do Brasil (a variante europeia é `pt_PT`), e o app fixa `Locale('pt', 'BR')` em `lib/l10n/l10n.dart` (`appLocale`, `appSupportedLocales`). Os arquivos gerados (`app_localizations*.dart`) são versionados e ficam fora da análise, como os `*.g.dart`.

## R13. Tema inicial e troca

- **Decision**: Preferência `system | gamer | cozy` guardada com `shared_preferences`. Com `system`, o tema vem de `MediaQuery.platformBrightness` (escuro → Gamer, claro → Cozy). O botão "Trocar tema" do TopBar grava `gamer` ou `cozy`, o oposto do tema ativo.
- **Rationale**: É a menor persistência local que atende o FR-010; o `drift` fica para a fila offline das próximas features.

## R14. Compatibilidade app-servidor

- **Decision**: O servidor devolve `apiVersion` (inteiro) e `serverVersion` (semver do app). O app conhece a sua `apiVersion` e mostra "versão incompatível" quando a do servidor for diferente.
- **Rationale**: É a regra mais simples que torna o estado testável; vive no domínio da feature `health` com testes escritos antes.

## R15. Segurança do repositório e do CI

- **Decision**: Secret scanning com push protection e alertas do Dependabot ativados nas configurações do repositório (gratuito em repositório público); `dependabot.yml` para `pub` e `github-actions`; actions fixadas por SHA de commit, atualizadas pelo Dependabot; workflows com `permissions` mínimas por job; nenhum workflow com `pull_request_target`; o CI de PR não usa segredos.
- **Rationale**: FR-034 e FR-035. Como a publicação usa OIDC (R4) e auto-deploy do Render (R1), o repositório não guarda nenhum segredo de deploy.

## R16. Banco nos testes de integração

- **Decision**: `serverpod_test` com Postgres em container: `postgres_test` do `docker-compose.yaml` do servidor (porta 9090, senha lida do `.env`) no ambiente local e um container de serviço `postgres` no job do CI. O ambiente de desenvolvimento (`config/development.yaml`) usa o Postgres embutido do Serverpod 4, sem Docker.
- **Rationale**: Exigido pelo princípio II e pelo FR-007. O Postgres embutido deixa quem só quer rodar o app sem dependência de Docker; os testes de integração seguem em container, como manda a constitution.
