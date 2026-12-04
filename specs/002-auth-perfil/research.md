# Research: Conta e perfil

Decisões técnicas da spec 002. Cada item traz a decisão, o motivo e as alternativas avaliadas.

## R1. Módulo de autenticação

- **Decision**: usar os módulos oficiais do Serverpod na mesma versão do servidor (4.1.2): `serverpod_auth_core_server` (usuários, sessões) e `serverpod_auth_idp_server` (provedores), com `serverpod_auth_idp_flutter` e `serverpod_auth_core_flutter` no app. E-mail, Google e Apple vêm prontos no módulo.
- **Rationale**: o módulo já resolve hash de senha com pepper, códigos de verificação com validade e tentativas limitadas, limite de logins falhos, troca de senha que encerra sessões e união de contas (`mergeAuthUsers`). Escrever isso do zero aumentaria o risco de segurança sem ganho de produto (princípio VII).
- **Alternatives considered**: Firebase Auth (mais um serviço externo, dados de identidade fora do nosso banco, contraria o ADR 0002); Supabase Auth (outro backend); autenticação própria (risco de segurança e muito mais testes).

## R2. Cadastro e recuperação por código

- **Decision**: seguir o fluxo do módulo: `startRegistration` envia um código, `verifyRegistrationCode` confirma e `finishRegistration` cria a conta com a senha. A recuperação usa `startPasswordReset`, `verifyPasswordResetCode` e `finishPasswordReset`. O e-mail de recuperação leva o código e um link `.../nova-senha?request=<id>&code=<código>` que abre o app na tela "Nova senha" com o código preenchido.
- **Rationale**: o módulo não cria conta com e-mail não confirmado; a confirmação por código também impede cadastro com e-mail de terceiros. A spec e o design foram ajustados (Clarifications, telas "Confirmar e-mail" e "Nova senha").
- **Alternatives considered**: provedor de e-mail próprio sem confirmação (rejeitado pelo autor, opção B); link mágico sem código (não existe no módulo).

## R3. Discord

- **Decision**: provedor próprio `DiscordIdp` no servidor, no formato do `GitHubIdp` do módulo: o app abre a autorização OAuth2 do Discord com PKCE (`identify email`), recebe o `code` no redirecionamento e envia ao servidor, que troca pelo token, chama `/users/@me` e cria ou acha a conta. O `client_secret` fica só no servidor.
- **Rationale**: o módulo não tem Discord, mas expõe a interface `IdentityProvider` e utilitários de vínculo e união de contas. Seguir o desenho do GitHub reduz o código novo ao que é específico do Discord.
- **Alternatives considered**: login pelo Discord via Firebase (outro serviço); fluxo implícito com token no app (desaconselhado pelo próprio Discord e expõe o token).

## R4. Steam

- **Decision**: provedor próprio `SteamIdp` com OpenID 2.0: o app abre `https://steamcommunity.com/openid/login` com `return_to` apontando para o app; o servidor recebe os parâmetros de volta, valida a assinatura com `check_authentication` na própria Steam e extrai o SteamID64 do `claimed_id`. O nome público vem do `GetPlayerSummaries` da Steam Web API, chamado só pelo servidor com a chave guardada no Render. A Steam não informa e-mail (FR-011).
- **Rationale**: é o único método de login que a Steam oferece. A validação no servidor impede que o app forje o SteamID.
- **Alternatives considered**: aceitar o SteamID enviado pelo app (inseguro); biblioteca de OpenID genérica (não há opção mantida em Dart; o protocolo da Steam é pequeno).

## R5. Sessões

- **Decision**: sessões do lado do servidor (`ServerSideSessions`) com `defaultSessionInactivityTimeout` de 30 dias e sem prazo absoluto; "sair" revoga a sessão atual e "sair de todos os aparelhos" revoga todas as sessões do usuário. A troca de senha também revoga todas (FR-007).
- **Rationale**: revogação imediata é exigida por FR-006, FR-007 e pela exclusão da conta (SC-006). Com JWT, o token de acesso continuaria válido até expirar.
- **Alternatives considered**: JWT com refresh token (revogação não é imediata); sessão sem expiração (contraria a clarificação de 30 dias).

## R6. Envio de e-mails

- **Decision**: Brevo no plano gratuito (300 e-mails por dia, sem cartão) pela API HTTP, com remetente verificado por endereço. A chave fica no Render (`SERVERPOD_PASSWORD_brevoApiKey`). Sem a chave (desenvolvimento e testes), o servidor escreve o código no log em vez de enviar.
- **Rationale**: o projeto ainda não tem domínio próprio (issue #29), e o Brevo aceita remetente verificado só pelo endereço; serviços que exigem domínio verificado ficam para depois do domínio.
- **Alternatives considered**: Resend (exige domínio verificado para enviar a terceiros); SMTP do Gmail (limites baixos e risco de bloqueio); SES (exige cartão).

## R7. Login social no app

- **Decision**: Google e Apple pelos botões e serviços de `serverpod_auth_idp_flutter` (que usam `google_sign_in` e `sign_in_with_apple`); Discord e Steam por `flutter_web_auth_2`, que abre o navegador do sistema e devolve o redirecionamento nas três plataformas. O visual dos botões é o componente `SocialButton` do design system, com as regras de marca de cada provedor.
- **Rationale**: reaproveita o que o módulo já integra e usa uma única biblioteca para os dois fluxos próprios.
- **Alternatives considered**: WebView embutida (bloqueada pelo Google e desaconselhada pelos provedores); um pacote por provedor (mais dependências).

## R8. Links que abrem o app

- **Decision**: rotas do `go_router` para `/nova-senha` e para os retornos de Discord e Steam. Na web, os links usam a URL publicada (`https://gitirana.github.io/buffd/...`); no Android e no iOS, o esquema `buffd://` até haver domínio próprio para App Links e Universal Links.
- **Rationale**: funciona sem domínio próprio; a troca para App Links entra quando a #29 for feita.
- **Alternatives considered**: só App Links (exige domínio); só código digitado (pior experiência na recuperação).

## R9. Avatar

- **Decision**: o app escolhe a imagem com `image_picker` e recorta em quadrado com `crop_your_image`; o servidor aceita JPEG, PNG ou WebP até 5 MB, decodifica com o pacote `image`, redimensiona para 512 × 512 e regrava em JPEG, descartando metadados (EXIF com localização). O arquivo fica no armazenamento em banco do Serverpod (`DatabaseCloudStorage`) e é servido por URL pública do servidor.
- **Rationale**: sem custo e sem mais um serviço; 512 px em JPEG fica perto de 40 KB, o que cabe na cota gratuita do Neon por bastante tempo. Regravar no servidor garante formato, tamanho e remoção de metadados (princípio VI).
- **Alternatives considered**: S3 ou R2 (exigem cartão); guardar o original (expõe EXIF e gasta espaço); recorte no servidor (o recorte é escolha da pessoa).

## R10. Perfil e nome de usuário

- **Decision**: tabela própria `profile` ligada ao `AuthUser` do módulo, com `username` (exibição) e `usernameLower` (único). Regra: 3 a 20 caracteres em `[a-z0-9_.]`, sem diferenciar maiúsculas e minúsculas (FR-014). Sugestões de nome livre acrescentam números e variações ao pedido.
- **Rationale**: o `UserProfile` do módulo não tem bio, privacidade nem plataformas, e não garante unicidade do nome. Uma tabela própria deixa o domínio do perfil na feature `profile`.
- **Alternatives considered**: estender o `UserProfile` do módulo (acopla o domínio a um modelo de terceiros).

## R11. Idade e menores

- **Decision**: a data de nascimento é pedida no cadastro por qualquer método e guardada na conta; menores de 13 anos são recusados sem nenhum dado salvo. Contas de 13 a 17 anos começam com perfil privado.
- **Rationale**: segue a clarificação e o art. 14 da LGPD; a data é necessária para saber quando a pessoa faz 18 anos.
- **Alternatives considered**: guardar só "maior ou menor" (perde a passagem para a maioridade).

## R12. Termos e política

- **Decision**: os textos ficam em Markdown no repositório (`docs/legal/`), publicados no GitHub Pages; a versão vigente de cada documento é uma constante do servidor. O aceite guarda documento, versão e data. Quando a versão muda, o servidor responde que há aceite pendente e o app mostra "Novo aceite de termos".
- **Rationale**: o texto é escrito pelo autor e versionado no git; o servidor é a fonte da versão vigente (princípio IV).
- **Alternatives considered**: textos no banco (exige uma tela de administração inexistente); textos só no app (versões diferentes por plataforma).

## R13. Bloqueio e denúncia

- **Decision**: tabelas `block` (único por par) e `report` (único por denunciante, denunciado e motivo). A leitura de qualquer perfil passa por uma verificação de bloqueio nos dois sentidos, que responde "indisponível" igual a um perfil inexistente. A análise das denúncias é feita pelo mantenedor por consulta ao banco.
- **Rationale**: o bloqueio precisa valer em todas as consultas futuras (feed, busca); concentrar a regra num serviço do domínio evita esquecimentos. Não há tela de moderação no MVP.
- **Alternatives considered**: esconder só no app (o servidor ainda devolveria os dados).

## R14. Exclusão da conta

- **Decision**: uma transação apaga perfil, plataformas, aceites, bloqueios feitos e recebidos, vínculos de Discord e Steam e o `AuthUser` (que leva as contas dos provedores do módulo e as sessões); o avatar é apagado do armazenamento logo depois. Denúncias feitas pela conta excluída ficam com `reporterId` nulo, para a análise continuar sem dado de quem denunciou. Denúncias contra a conta excluída ficam com `reportedId` nulo e `reportedUsername` trocado por "conta excluída", guardando só motivo, detalhes e data (FR-030, FR-031). Tudo acontece na hora; o prazo de 24 horas da spec cobre a janela de restauração do Neon.
- **Rationale**: exclusão definitiva e imediata, como decidido; a transação impede estado parcial.
- **Alternatives considered**: marcar como excluída e limpar depois (exigiria rotina agendada sem necessidade).

## R15. Estatísticas do perfil

- **Decision**: o endpoint do perfil devolve jogos zerados, horas e nota média calculados no servidor; até a spec 004 criar a biblioteca, o cálculo devolve zeros.
- **Rationale**: o contrato já nasce estável e o app não muda quando a 004 chegar (princípio IV).
- **Alternatives considered**: esconder as estatísticas até a 004 (o design aprovado mostra zeros).

## R16. Provedores que dependem de conta paga

- **Decision**: cada provedor social só aparece no app quando o servidor tem a configuração dele (o servidor informa os provedores ativos). Apple exige o Apple Developer Program (US$ 99 por ano), então o código entra nesta spec e o botão fica escondido até o autor criar a conta, que também é necessária para publicar no iOS (#30).
- **Rationale**: mantém a homologação sem custo (restrição da 001) sem deixar um botão quebrado e sem mudar o código depois.
- **Alternatives considered**: tirar a Apple da spec (o App Store exige o login da Apple quando há outros logins sociais no iOS); pagar a conta agora (decisão de custo do autor).

## R17. Segredos novos

- **Decision**: chaves no `passwords.yaml` (local) e nas variáveis do Render (homologação): `googleClientSecret` e o JSON do cliente Google, `appleServiceIdentifier`, `appleBundleIdentifier`, `appleRedirectUri`, `appleTeamId`, `appleKeyId`, `appleKey`, `discordClientId`, `discordClientSecret`, `steamWebApiKey`, `brevoApiKey`, `emailSecretHashPepper` e `serverSideSessionKeyHashPepper`. Os client IDs públicos do Google para o app vão por `--dart-define`.
- **Rationale**: nenhum segredo no app nem no git (princípio VI e `CLAUDE.md`).
- **Alternatives considered**: nenhuma.
