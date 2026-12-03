# Política de segurança

## Versões cobertas

O Buffd ainda não tem versão lançada. Correções de segurança entram na `main` e chegam à homologação no deploy seguinte.

| Versão | Coberta |
| --- | --- |
| `main` e homologação ([gitirana.github.io/buffd](https://gitirana.github.io/buffd/)) | Sim |

## Como relatar

Não abra issue pública para falha de segurança. Use o relato privado do GitHub em [Security → Report a vulnerability](https://github.com/gitirana/buffd/security/advisories/new).

Inclua:

- o que é afetado (app, servidor, CI ou infraestrutura) e o impacto;
- passos para reproduzir ou uma prova de conceito;
- a versão do servidor ou o commit.

Não envie dados pessoais de terceiros nem segredos que você tenha encontrado. Basta dizer onde estão.

## O que esperar

- Confirmação do recebimento em até 3 dias úteis.
- Avaliação e plano de correção em até 10 dias úteis.
- Crédito no aviso de segurança, se você quiser.

## Escopo

Dentro do escopo:

- o código deste repositório;
- o servidor de homologação no Render;
- a web publicada no GitHub Pages;
- os workflows do GitHub Actions.

Fora do escopo:

- ataques de negação de serviço ou testes de carga;
- engenharia social;
- falhas nos provedores (Render, Neon, Sentry, GitHub), que devem ir direto para eles.

## Controles já em uso

- **Repositório:** secret scanning com push protection e Dependabot.
- **CI:** actions fixadas por SHA e nenhum segredo nos workflows.
- **Homologação:** só a API exposta por HTTPS, banco com TLS obrigatório e usuário sem privilégios, e limite de requisições por IP.
- **Monitoramento:** eventos de erro enviados sem cabeçalhos de autenticação, corpo de requisição, IP nem chaves sensíveis.

Detalhes no [ADR 0013](docs/adr/0013-homologacao-gratuita.md) e no [ADR 0014](docs/adr/0014-monitoramento-e-logs.md).
