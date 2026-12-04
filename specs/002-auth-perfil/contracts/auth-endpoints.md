# Contrato: autenticação

Endpoints do servidor para criar conta, entrar e recuperar a senha. Os endpoints de e-mail, Google e Apple estendem as classes base do `serverpod_auth_idp_server`; Discord e Steam são provedores próprios com o mesmo formato. Toda resposta de sucesso é um `AuthSuccess` do módulo (sessão e id do usuário).

## Provedores ativos

`authConfig.enabledMethods() → List<LoginMethod>`

Lista os métodos configurados no servidor. O app só mostra os botões desses métodos (research R16). Não exige sessão.

## E-mail

| Chamada | Entrada | Saída | Erros |
| --- | --- | --- | --- |
| `emailIdp.startRegistration` | `email`, `birthDate`, `acceptedTermsVersion`, `acceptedPrivacyVersion` | `requestId` | idade < 13 (`UnderageException`); versões diferentes das vigentes; e-mail inválido |
| `emailIdp.verifyRegistrationCode` | `requestId`, `code` | `registrationToken` | código errado, expirado ou com tentativas esgotadas |
| `emailIdp.finishRegistration` | `registrationToken`, `password` | `AuthSuccess` | senha com menos de 8 caracteres |
| `emailIdp.login` | `email`, `password` | `AuthSuccess` | credencial inválida (genérica); bloqueio temporário após 5 falhas em 15 min |
| `emailIdp.startPasswordReset` | `email` | `requestId` | nenhum: a resposta é igual com ou sem conta (FR-008) |
| `emailIdp.verifyPasswordResetCode` | `requestId`, `code` | `resetToken` | código errado ou expirado |
| `emailIdp.finishPasswordReset` | `resetToken`, `password` | — | senha fraca; ao concluir, todas as sessões são revogadas |

`startRegistration` com e-mail já cadastrado responde igual a um e-mail novo e não envia código de cadastro (FR-008). A data de nascimento e os aceites ficam presos ao pedido e são gravados em `account` e `terms_acceptance` quando a conta é criada.

## Google e Apple

| Chamada | Entrada | Saída |
| --- | --- | --- |
| `googleIdp.login` | `idToken`, `birthDate?`, `acceptedTermsVersion?`, `acceptedPrivacyVersion?` | `AuthSuccess` |
| `appleIdp.login` | `identityToken`, `authorizationCode`, `birthDate?`, aceites? | `AuthSuccess` |

Na primeira entrada (conta nova), data de nascimento e aceites são obrigatórios; sem eles a chamada falha com `RegistrationDataRequiredException` e o app mostra a etapa de idade e aceite antes de repetir. Se o e-mail verificado do provedor já pertence a uma conta, a chamada falha com `AccountLinkRequiredException` e o app pede a senha dessa conta para ligar (FR-010).

## Discord

| Chamada | Entrada | Saída |
| --- | --- | --- |
| `discordIdp.authorizationUrl` | `redirectUri`, `codeChallenge` | URL da autorização com `state` |
| `discordIdp.login` | `code`, `codeVerifier`, `redirectUri`, `state`, dados de cadastro? | `AuthSuccess` |

O servidor troca o `code` pelo token, lê `/users/@me` e descarta o token do Discord depois do login. Mesmas regras de conta nova e de e-mail já usado do Google.

## Steam

| Chamada | Entrada | Saída |
| --- | --- | --- |
| `steamIdp.loginUrl` | `returnTo` | URL do OpenID da Steam |
| `steamIdp.login` | parâmetros `openid.*` recebidos no retorno, dados de cadastro? | `AuthSuccess` |

O servidor valida a assinatura com `check_authentication` na Steam antes de aceitar o SteamID64. Conta pela Steam não tem e-mail (FR-011).

## Sessão

| Chamada | Efeito |
| --- | --- |
| `session.signOut` | revoga a sessão atual |
| `session.signOutEverywhere` | revoga todas as sessões do usuário (FR-006) |

Toda chamada autenticada renova o prazo de 30 dias da sessão (FR-005).

## E-mails enviados

| Mensagem | Conteúdo |
| --- | --- |
| Confirmar cadastro | código e validade (15 min) |
| Recuperar senha | código, validade e link `<app>/nova-senha?request=<requestId>&code=<código>` |

Sem chave do Brevo configurada, o servidor registra o código no log em vez de enviar (desenvolvimento e testes).
