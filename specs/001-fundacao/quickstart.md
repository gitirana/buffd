# Quickstart: validar a fundação

Roteiro para provar que a 001 funciona ponta a ponta. Detalhes dos contratos em [contracts/](contracts/) e do modelo em [data-model.md](data-model.md).

## Pré-requisitos

- Flutter stable e Dart da versão fixada no repositório, Melos, Docker e a CLI do Serverpod.
- Chrome para o app web.

## 1. Base local (US1, SC-001)

```bash
melos bootstrap
cd packages/buffd_server && dart bin/main.dart --apply-migrations
cd packages/buffd_flutter && flutter run -d chrome
```

Esperado: a tela de status mostra "Verificando o servidor…" e depois "Servidor disponível" com a versão, como nos frames da spec. Parar o servidor e tocar em "Tentar de novo": "Servidor indisponível".

## 2. Qualidade local

Os testes de integração usam o Postgres em container: copiar `packages/buffd_server/.env.example` para `.env` com a senha de `test.database` do `config/passwords.yaml` e rodar `docker compose up -d` na pasta do servidor.

```bash
melos run analyze
melos run format
melos run test
melos run test:golden
melos run coverage
```

Esperado: tudo verde e cobertura do domínio ≥ 80%. Para provar as verificações, criar num rascunho um import de `features/a/data/...` dentro de `features/b/`, um `Text('olá')` e um `Color(0xFF000000)` num widget: `melos run analyze` falha nos três.

## 3. Tokens (US2, FR-008/009)

```bash
cd packages/buffd_flutter && dart run tool/generate_tokens.dart && git diff --exit-code
```

Esperado: nenhuma diferença. Mudar uma cor em `docs/design/tokens/temas.json` e rodar de novo: o arquivo gerado muda e o job `tokens` do CI falharia sem o commit dele.

## 4. Tema (FR-010)

- Sistema em modo escuro, sem preferência salva: o app abre no Gamer. Modo claro: Cozy.
- Tocar em "Trocar tema" no TopBar: o tema alterna; recarregar a página mantém a escolha.

## 5. Catálogo (US2, SC-003, SC-008)

```bash
cd packages/buffd_flutter/widgetbook && flutter run -d chrome
```

Esperado: todos os componentes e padrões do FR-011, cada variante com o add-on de tema e o link do Figma.

## 6. CI e publicação (US3, SC-004, SC-005, SC-009)

1. Abrir um PR com um arquivo mal formatado: o job `format` falha e o merge fica bloqueado.
2. Corrigir e fazer o merge: em até 15 minutos, `https://gitirana.github.io/buffd/` mostra o status "Disponível" vindo do Render, e `https://gitirana.github.io/buffd/catalogo/` mostra o catálogo novo.
3. O workflow `deploy.yml` tem o artefato `app-release.apk`.

## 7. Segurança da homologação (SC-010, SC-011)

```bash
curl -sI https://<servico>.onrender.com/            # 200 por HTTPS
curl -s  http://<servico>.onrender.com/ -o /dev/null -w "%{http_code}"   # redireciona para HTTPS
nmap -Pn -p 8081,8082 <servico>.onrender.com        # portas fechadas ou filtradas
psql "postgresql://buffd_app@<host-neon>/buffd?sslmode=disable"         # recusado
for i in $(seq 70); do curl -s -o /dev/null -w "%{http_code}
" -X POST https://<servico>.onrender.com/health/check -H "Content-Type: application/json" -d '{}'; done | sort | uniq -c   # 60 respostas 200 e 10 recusas 429
```

Conferir também: `git log -p | grep -iE "password|secret"` sem valores reais; alertas do Dependabot e secret scanning ativos; painel de faturamento das plataformas sem cartão ou com teto zero.

## 8. Monitoramento (US4, SC-006)

Rodar localmente um build do app com o DSN de homologação e `--dart-define=SENTRY_TEST_ERROR=true`, e reiniciar o serviço do Render com a variável `SENTRY_TEST_ERROR=true` (o servidor registra um erro de teste ao subir; não existe endpoint para isso). Remover a variável depois. Esperado: os dois aparecem no Sentry em até 5 minutos, com `release`, `environment: staging` e plataforma, sem cabeçalhos nem dados pessoais.
