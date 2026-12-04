# Contrato: conta, segurança e LGPD

Endpoints das features `account` (termos, formas de entrar, exclusão) e `safety` (bloqueio e denúncia). Todos exigem sessão.

## Termos e política

| Chamada | Entrada | Saída |
| --- | --- | --- |
| `legal.current` (sem sessão) | — | `{ termsVersion, privacyVersion, termsUrl, privacyUrl }` |
| `legal.pending` | — | lista de documentos com aceite pendente |
| `legal.accept` | `document`, `version` | — |

Com aceite pendente, os demais endpoints respondem `TermsAcceptanceRequiredException` e o app abre "Novo aceite de termos" (FR-004).

## Formas de entrar

| Chamada | Entrada | Saída | Erros |
| --- | --- | --- | --- |
| `loginMethods.list` | — | `List<{ method, label }>` | |
| `loginMethods.link` | método e credencial do provedor (mesmas entradas do login) | lista atualizada | identidade já ligada a outra conta (`IdentityInUseException`) |
| `loginMethods.unlink` | `method` | lista atualizada | última forma ativa (`LastLoginMethodException`) |
| `loginMethods.setPassword` | `currentPassword?`, `newPassword` | — | conta sem e-mail; senha atual errada |

Toda mudança exige uma confirmação de identidade recente: senha ou nova autenticação no provedor nos últimos 5 minutos (FR-011a).

## Exclusão da conta

| Chamada | Entrada | Saída | Erros |
| --- | --- | --- | --- |
| `account.delete` | `password?` ou credencial do provedor | — | identidade não confirmada |

Apaga tudo na mesma transação e revoga as sessões (FR-029, FR-030, research R14). O app volta para Boas-vindas.

## Bloqueio

| Chamada | Entrada | Saída |
| --- | --- | --- |
| `safety.block` | `username` | — |
| `safety.unblock` | `username` | — |
| `safety.blocked` | — | `List<{ username, avatarUrl, blockedAt }>` |

Bloquear a si mesmo é recusado. Bloquear de novo não muda nada.

## Denúncia

| Chamada | Entrada | Saída |
| --- | --- | --- |
| `safety.report` | `username`, `reason`, `details?` | `{ alreadyReported: bool }` |

Repetir a denúncia pelo mesmo motivo responde `alreadyReported: true` sem criar outra linha (FR-026).
