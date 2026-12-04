# Feature Specification: Conta e perfil

**Feature Branch**: `002-auth-perfil`

**Created**: 2026-12-03

**Status**: Draft

**Input**: User description: "Pessoas precisam criar uma conta e ter um perfil para registrar seus jogos e serem encontradas por amigos. Cadastro e login por e-mail e senha e por Google, Apple, Discord e Steam. Perfil com avatar, nome de usuário único, bio, as plataformas que o usuário possui (editáveis no perfil e na configuração inicial), até 5 jogos favoritos e estatísticas (jogos zerados, horas jogadas, nota média). O perfil pode ser público ou privado. Usuários podem bloquear e denunciar outros usuários. Conforme a LGPD, o usuário dá consentimento explícito no cadastro e pode excluir a conta e todos os seus dados. Contexto do épico #13 (M1 · Núcleo): requisitos RF01–RF03, RF42 e RNF07; telas das fases 5, 6 e 9 do inventário de telas."

## Clarifications

### Session 2026-12-03

- Q: Qual a idade mínima para criar conta? → A: 13 anos, com data de nascimento informada no cadastro. Contas de 13 a 17 anos seguem o melhor interesse do adolescente (LGPD, art. 14).
- Q: Como escolher favoritos se a busca de jogos é da spec 003? → A: A 002 mostra o espaço dos 5 favoritos, vazio e com convite; a escolha e a ordem dos favoritos são entregues na 003.
- Q: A exclusão da conta tem período de arrependimento? → A: Não. A exclusão é definitiva na hora, e os dados pessoais são apagados em até 24 horas.
- Q: Por quanto tempo uma pessoa que não usa o app continua autenticada? → A: A sessão expira após 30 dias sem uso e se renova a cada uso; nas configurações, a pessoa pode sair de todos os aparelhos.
- Q: A pessoa pode gerenciar as formas de entrar na conta? → A: Sim. A tela "Formas de entrar" liga e desliga Google, Apple, Discord e Steam e cria ou troca a senha, sempre com pelo menos uma forma ativa.
- Q: O cadastro por e-mail confirma o endereço antes de criar a conta? → A: Sim. A pessoa recebe um código por e-mail e confirma antes da conta ser criada; a recuperação de senha também usa um código, enviado com um link que abre o app na tela de nova senha (decidido no plano, para usar o fluxo do módulo de autenticação do Serverpod).

## User Scenarios & Testing *(mandatory)*

Os atores são a pessoa que joga e usa o Buffd (dona da conta), outras pessoas que veem o perfil dela e o mantenedor do projeto, que recebe as denúncias.

### User Story 1 - Criar conta com e-mail e começar a usar (Priority: P1)

Uma pessoa abre o Buffd pela primeira vez, vê a tela de boas-vindas e cria uma conta com e-mail e senha. Antes de concluir, ela lê e aceita os termos de uso e a política de privacidade em pt-BR e confirma o e-mail com o código que recebe. Em seguida, passa pela configuração inicial, onde escolhe o nome de usuário e marca as plataformas que possui. Depois disso ela está dentro do app e consegue sair e entrar de novo, inclusive recuperando a senha se a esquecer.

**Why this priority**: Sem conta, nenhuma outra feature do MVP (biblioteca, reviews, social, gamificação) tem a quem pertencer. Cadastro por e-mail não depende de nenhum provedor externo e já entrega um app usável.

**Independent Test**: Num aparelho sem sessão, criar conta com e-mail, aceitar o consentimento, confirmar o código recebido, concluir a configuração inicial, sair, entrar de novo e recuperar a senha por e-mail.

**Acceptance Scenarios**:

1. **Given** a tela de criar conta, **When** a pessoa informa e-mail, senha e data de nascimento válidos e marca o aceite dos termos e da política de privacidade, **Then** recebe um código por e-mail e vai para a tela de confirmar e-mail.
2. **Given** a tela de confirmar e-mail, **When** a pessoa digita o código certo dentro da validade, **Then** a conta é criada e ela segue para a configuração inicial; com código errado ou expirado, vê o erro e pode pedir outro.
3. **Given** a tela de criar conta, **When** a pessoa tenta concluir sem marcar o aceite, **Then** o cadastro não é feito e o app indica que o consentimento é obrigatório.
4. **Given** um e-mail já cadastrado, **When** alguém tenta criar outra conta com ele, **Then** o cadastro é recusado com uma mensagem que não confirma a quem o e-mail pertence.
5. **Given** a configuração inicial, **When** a pessoa escolhe um nome de usuário livre e marca uma ou mais plataformas, **Then** o perfil é criado com esses dados e ela chega à tela inicial do app.
6. **Given** a configuração inicial, **When** a pessoa escolhe um nome de usuário já em uso, **Then** o app avisa antes de concluir e sugere alternativas livres.
7. **Given** uma conta criada, **When** a pessoa sai e entra de novo com e-mail e senha corretos, **Then** ela volta ao app já autenticada; com senha errada, vê uma mensagem genérica.
8. **Given** a tela de recuperar senha, **When** a pessoa informa o e-mail da conta, **Then** recebe um código de uso único, com validade limitada, junto de um link que abre o app na tela de nova senha; ao salvar a senha nova, as sessões abertas são encerradas.
9. **Given** a pessoa com sessão ativa, **When** ela fecha e reabre o app, **Then** continua autenticada sem precisar entrar de novo.

---

### User Story 2 - Entrar com Google, Apple, Discord ou Steam (Priority: P2)

Uma pessoa prefere não criar senha e entra com uma conta que já usa: Google, Apple, Discord ou Steam. Na primeira vez, o Buffd cria a conta dela, pede o consentimento e leva à configuração inicial. Nas próximas, ela entra direto.

**Why this priority**: Reduz a fricção do cadastro, que é o primeiro contato com o produto, e a Steam é o lugar onde boa parte do público já tem identidade de jogador. Depende da conta e do consentimento da US1.

**Independent Test**: Para cada provedor, entrar pela primeira vez (conta nova, consentimento e configuração inicial), sair e entrar de novo pelo mesmo provedor.

**Acceptance Scenarios**:

1. **Given** a tela de entrar, **When** a pessoa escolhe um provedor e autoriza o acesso pela primeira vez, **Then** uma conta nova é criada, ela aceita os termos e a política e segue para a configuração inicial.
2. **Given** uma conta criada por um provedor, **When** a pessoa entra de novo pelo mesmo provedor, **Then** ela chega ao app sem configuração inicial.
3. **Given** uma conta por e-mail e senha, **When** a pessoa entra por um provedor que informa o mesmo e-mail verificado, **Then** o app pede a senha da conta existente antes de ligar o provedor a ela, em vez de criar uma conta duplicada.
4. **Given** a pessoa cancela a autorização no provedor ou o provedor está fora do ar, **When** ela volta ao app, **Then** vê uma mensagem clara e pode tentar de novo ou usar outro método.
5. **Given** a tela de entrar, **When** a pessoa usa um provedor cuja identidade ainda não tem conta, **Then** o app leva à tela de criar conta com um aviso (Toast informativo) para completar a data de nascimento e o aceite e continuar pelo mesmo provedor.
6. **Given** a Steam não informa e-mail, **When** a pessoa cria a conta pela Steam, **Then** a conta funciona sem e-mail e a recuperação de acesso é feita pela própria Steam.

---

### User Story 3 - Meu perfil (Priority: P3)

A pessoa abre o próprio perfil e vê avatar, nome de usuário, bio, as plataformas que possui, o espaço dos 5 jogos favoritos e as estatísticas (jogos zerados, horas jogadas e nota média). Pela tela de editar perfil, ela troca o avatar, o nome de usuário, a bio e as plataformas. A escolha dos favoritos chega com a busca de jogos da spec 003.

**Why this priority**: O perfil é a identidade do jogador no app e o que os amigos vão encontrar. As plataformas marcadas aqui são usadas pelas features de catálogo e diário.

**Independent Test**: Com uma conta criada, abrir o perfil, editar cada campo, salvar e conferir que tudo aparece atualizado, inclusive depois de sair e entrar de novo.

**Acceptance Scenarios**:

1. **Given** uma conta recém-criada, **When** a pessoa abre o perfil, **Then** vê o nome de usuário, as plataformas da configuração inicial, um avatar padrão, as estatísticas zeradas e um convite para escolher favoritos.
2. **Given** a tela de editar perfil, **When** a pessoa troca o avatar por uma imagem do aparelho, **Then** a nova imagem aparece no perfil e em todo lugar que mostra o avatar.
3. **Given** a tela de editar perfil, **When** a pessoa escreve uma bio acima do limite, **Then** o app mostra o limite e não salva o excesso.
4. **Given** a tela de editar perfil, **When** a pessoa marca ou desmarca plataformas e salva, **Then** o perfil passa a mostrar só as plataformas marcadas.
5. **Given** a pessoa ainda não tem favoritos, **When** abre o perfil, **Then** vê os 5 espaços vazios com um convite que explica que a escolha chega com a busca de jogos.
6. **Given** a pessoa registrou jogos (feature de biblioteca), **When** abre o perfil, **Then** as estatísticas mostram jogos zerados, horas jogadas e nota média calculados pelo servidor.

---

### User Story 4 - Perfil de outra pessoa, privacidade, bloqueio e denúncia (Priority: P4)

A pessoa abre o perfil de outra. Se ele for público, vê as mesmas informações do perfil dela; se for privado, vê só o nome de usuário e o avatar. Ela pode bloquear alguém que a incomoda e denunciar um perfil que viola as regras.

**Why this priority**: Prepara o terreno para a parte social (feed, seguidores) com as proteções no lugar desde o início. Depende do perfil da US3.

**Independent Test**: Com duas contas, alternar o perfil entre público e privado e conferir o que a outra vê; bloquear e desbloquear; enviar uma denúncia e conferir que ela chegou para análise.

**Acceptance Scenarios**:

1. **Given** um perfil público, **When** outra pessoa o abre, **Then** vê avatar, nome de usuário, bio, plataformas, favoritos e estatísticas.
2. **Given** um perfil privado, **When** outra pessoa o abre, **Then** vê só o avatar, o nome de usuário e a indicação de perfil privado.
3. **Given** a pessoa bloqueou outra, **When** a bloqueada procura ou abre o perfil de quem bloqueou, **Then** o perfil não aparece para ela, e quem bloqueou também deixa de ver o perfil dela.
4. **Given** a lista de usuários bloqueados nas configurações, **When** a pessoa desbloqueia alguém, **Then** os dois voltam a se ver conforme a privacidade de cada perfil.
5. **Given** o perfil de outra pessoa, **When** alguém escolhe denunciar, seleciona um motivo e envia, **Then** recebe a confirmação do envio e a denúncia fica registrada para análise, sem que a pessoa denunciada saiba quem denunciou.
6. **Given** a pessoa já denunciou o mesmo perfil pelo mesmo motivo, **When** tenta denunciar de novo, **Then** o app informa que a denúncia já foi recebida.

---

### User Story 5 - Configurações e exclusão da conta (Priority: P5)

Nas configurações, a pessoa ajusta a privacidade do perfil, gerencia quem bloqueou, escolhe a aparência (tema), lê de novo os termos e a política e, se quiser, exclui a conta e todos os seus dados.

**Why this priority**: Fecha as obrigações da LGPD (exclusão e acesso à política) e reúne os controles da conta num só lugar. Pode vir depois das outras histórias sem bloquear o uso do app.

**Independent Test**: Alterar cada configuração e conferir o efeito; excluir uma conta de teste e confirmar que não é mais possível entrar nela e que o perfil sumiu para os outros.

**Acceptance Scenarios**:

1. **Given** a tela de privacidade, **When** a pessoa alterna entre perfil público e privado, **Then** a mudança vale imediatamente para quem abre o perfil.
2. **Given** a tela de aparência, **When** a pessoa escolhe Gamer, Cozy ou seguir o sistema, **Then** o app aplica o tema e mantém a escolha nas próximas aberturas.
3. **Given** a tela de excluir conta, **When** a pessoa confirma a identidade e a exclusão, **Then** a sessão é encerrada, o perfil deixa de aparecer para outras pessoas imediatamente e todos os dados pessoais são apagados no prazo definido.
4. **Given** uma conta excluída, **When** alguém tenta entrar com as mesmas credenciais, **Then** o acesso é recusado como se a conta não existisse.
5. **Given** as configurações, **When** a pessoa abre os termos de uso ou a política de privacidade, **Then** vê a versão vigente em pt-BR.

---

### Edge Cases

- A pessoa fecha o app no meio da configuração inicial: ao voltar, ela retoma a configuração em vez de entrar com um perfil sem nome de usuário.
- Duas pessoas escolhem o mesmo nome de usuário ao mesmo tempo: só a primeira fica com ele, e a segunda vê que o nome foi ocupado.
- Nome de usuário com diferença só de maiúsculas e minúsculas (`Gamer` e `gamer`) é considerado o mesmo.
- Muitas tentativas de entrar com senha errada para a mesma conta ou do mesmo lugar: novas tentativas são bloqueadas temporariamente.
- Código de cadastro ou de recuperação expirado, já usado ou errado demais vezes: o app explica e oferece enviar outro.
- A pessoa sai do app antes de confirmar o e-mail: ao voltar, pode pedir um novo código; nenhuma conta existe até a confirmação.
- Pedido de recuperação para e-mail sem conta: a resposta é a mesma de um e-mail cadastrado, para não revelar quem tem conta.
- Avatar em formato não suportado, grande demais ou com conteúdo impróprio denunciado: o envio é recusado com o motivo, ou o avatar volta ao padrão após a moderação.
- Pessoa sem internet ao editar o perfil: o app avisa que não salvou e mantém o que ela digitou.
- Pessoa que bloqueou alguém e depois abre um link direto para o perfil dessa pessoa: o perfil não é exibido.
- Termos ou política mudam depois do cadastro: no próximo acesso, a pessoa precisa aceitar a nova versão para continuar.
- Conta criada por provedor que depois é desligado pela pessoa no próprio provedor: ela continua podendo entrar por outra forma ligada à conta; se não tiver outra, recupera o acesso pelo próprio provedor.
- Pessoa tenta desligar a única forma de entrar da conta: o app recusa e explica que é preciso ligar outra antes.

## Requirements *(mandatory)*

### Functional Requirements

**Conta e acesso**

- **FR-001**: O sistema MUST permitir criar conta com e-mail e senha, exigindo e-mail em formato válido, senha com pelo menos 8 caracteres e a confirmação do e-mail por um código enviado a ele antes de criar a conta; o código tem validade e número de tentativas limitados.
- **FR-002**: O sistema MUST permitir criar conta e entrar com Google, Apple, Discord e Steam.
- **FR-003**: O sistema MUST exigir, no cadastro por qualquer método, o aceite explícito dos termos de uso e da política de privacidade em pt-BR, registrando a versão aceita e o momento do aceite.
- **FR-004**: O sistema MUST pedir novo aceite quando a versão vigente dos termos ou da política mudar, antes de liberar o uso do app.
- **FR-005**: O sistema MUST manter a pessoa autenticada entre aberturas do app até que ela saia, troque a senha ou fique 30 dias sem usar o app; cada uso renova o prazo.
- **FR-006**: Usuários MUST be able to sair da conta no aparelho atual e, nas configurações, sair de todos os aparelhos de uma vez.
- **FR-007**: O sistema MUST permitir recuperar a senha por um código de uso único, com validade e tentativas limitadas, enviado ao e-mail da conta junto de um link que abre o app na tela de nova senha; ao definir a senha nova, todas as sessões abertas são encerradas.
- **FR-008**: O sistema MUST responder da mesma forma a cadastro com e-mail existente, login com credencial errada e recuperação para e-mail sem conta, sem revelar se o e-mail está cadastrado.
- **FR-009**: O sistema MUST bloquear temporariamente novas tentativas de login após falhas repetidas para a mesma conta ou origem.
- **FR-010**: O sistema MUST evitar contas duplicadas: um provedor que informa um e-mail verificado já usado por outra conta só é ligado a ela depois que a pessoa prova ser a dona dessa conta.
- **FR-011**: O sistema MUST aceitar contas sem e-mail quando o provedor não informa um (Steam), com acesso sempre por esse provedor.
- **FR-011a**: Usuários MUST be able to, na tela "Formas de entrar", ligar e desligar Google, Apple, Discord e Steam, e criar ou trocar a senha da conta (exigindo um e-mail na conta para a senha), confirmando a identidade antes de cada mudança.
- **FR-011b**: O sistema MUST impedir desligar a última forma de entrar de uma conta e recusar ligar um provedor cuja identidade já pertence a outra conta.
- **FR-012**: O sistema MUST pedir a data de nascimento no cadastro, por qualquer método, e recusar quem tem menos de 13 anos, sem guardar os dados de quem foi recusado. Para contas de 13 a 17 anos, o perfil começa privado.

**Configuração inicial e perfil**

- **FR-013**: O sistema MUST levar toda conta nova à configuração inicial, onde a pessoa escolhe o nome de usuário, as plataformas que possui e o tema, antes de usar o app.
- **FR-014**: O sistema MUST garantir que o nome de usuário seja único sem diferenciar maiúsculas e minúsculas, com 3 a 20 caracteres entre letras sem acento, números, `_` e `.`, e sugerir alternativas livres quando o escolhido estiver ocupado.
- **FR-015**: Usuários MUST be able to marcar e desmarcar, na configuração inicial e na edição do perfil, as plataformas que possuem entre: PC, PS5, PS4, Xbox Series, Switch, Switch 2, Steam Deck e celular (a lista do RF42).
- **FR-016**: Usuários MUST be able to trocar o avatar por uma imagem do aparelho (JPEG, PNG ou WebP, até 5 MB), recortada em formato quadrado; sem imagem, o perfil mostra um avatar padrão.
- **FR-017**: Usuários MUST be able to escrever uma bio de até 160 caracteres.
- **FR-018**: O sistema MUST mostrar no perfil o espaço de até 5 jogos favoritos, em ordem; enquanto a pessoa não tiver favoritos, os espaços aparecem vazios com um convite. A escolha e a ordenação dos favoritos são da spec 003.
- **FR-019**: O sistema MUST mostrar no perfil as estatísticas de jogos zerados, horas jogadas e nota média, calculadas pelo servidor a partir dos registros da pessoa, e mostrar valores zerados enquanto não houver registros.
- **FR-020**: Usuários MUST be able to alterar o nome de usuário depois da configuração inicial, respeitando as mesmas regras de unicidade.

**Privacidade, bloqueio e denúncia**

- **FR-021**: O sistema MUST deixar o perfil público por padrão para maiores de 18 anos e privado para contas de 13 a 17 anos, e permitir alternar a qualquer momento.
- **FR-022**: O sistema MUST mostrar, de um perfil privado, só avatar, nome de usuário e a indicação de privado para outras pessoas.
- **FR-023**: Usuários MUST be able to bloquear e desbloquear outra pessoa; enquanto o bloqueio existir, nenhuma das duas encontra nem vê o perfil da outra.
- **FR-024**: Usuários MUST be able to ver e gerenciar a lista de pessoas que bloquearam.
- **FR-025**: Usuários MUST be able to denunciar um perfil escolhendo um motivo (spam, assédio ou ódio, conteúdo impróprio no avatar ou na bio, se passar por outra pessoa, outro) com um texto opcional de até 500 caracteres.
- **FR-026**: O sistema MUST registrar cada denúncia para análise do mantenedor, sem revelar à pessoa denunciada quem denunciou, e ignorar denúncias repetidas da mesma pessoa contra o mesmo perfil pelo mesmo motivo.

**Configurações e LGPD**

- **FR-027**: Usuários MUST be able to escolher a aparência do app entre Gamer, Cozy ou seguir o sistema, com a escolha mantida entre aberturas.
- **FR-028**: Usuários MUST be able to reler a versão vigente dos termos de uso e da política de privacidade nas configurações.
- **FR-029**: Usuários MUST be able to excluir a própria conta depois de confirmar a identidade (senha ou nova autenticação no provedor) e confirmar a ação.
- **FR-030**: O sistema MUST, ao excluir a conta, encerrar todas as sessões, esconder o perfil de todos imediatamente e apagar de forma definitiva todos os dados pessoais (perfil, avatar, plataformas, favoritos, vínculos com provedores, bloqueios e registros ligados à conta) em até 24 horas. A exclusão é definitiva e não pode ser desfeita.
- **FR-031**: O sistema MUST manter das denúncias feitas contra uma conta excluída só o mínimo necessário para a análise, sem dados pessoais de quem denunciou além do vínculo com a conta dela.

### Key Entities

- **Conta**: a identidade de acesso. E-mail (opcional), credencial de senha, métodos de entrada ligados, data de nascimento, estado (ativa ou excluída) e aceites de termos.
- **Método de entrada**: um provedor (e-mail, Google, Apple, Discord ou Steam) ligado a uma conta, com o identificador da pessoa nesse provedor.
- **Aceite**: o registro de consentimento com o documento (termos ou política), a versão e o momento.
- **Perfil**: a face pública da conta. Nome de usuário, avatar, bio, privacidade (público ou privado), plataformas e favoritos.
- **Plataforma**: um item da lista fixa de plataformas que o perfil pode marcar.
- **Favorito**: um jogo do catálogo escolhido pelo perfil, com a posição de 1 a 5. Nesta spec só é exibido; a escolha é da 003.
- **Estatísticas do perfil**: jogos zerados, horas jogadas e nota média, calculados pelo servidor.
- **Bloqueio**: a relação entre quem bloqueou e quem foi bloqueado, com o momento.
- **Denúncia**: quem denunciou, o perfil denunciado, o motivo, o texto opcional, o momento e o estado da análise.

## Design *(obrigatória para features com interface)*

**Status do design**: Aprovado em 2026-12-03

### Telas

Página "002 Auth e perfil" do Figma. Cada tela tem uma seção Gamer e uma Cozy; os estados ficam em celular, e a web traz o estado padrão de cada tela.

| Tela | Estados | Celular | Web |
| --- | --- | --- | --- |
| Boas-vindas | Passos 1, 2 e 3 | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2113-14) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2113-105) |
| Entrar | Padrão, carregando, erro, bloqueio temporário | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2113-147) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2113-273) |
| Criar conta | Padrão, carregando, consentimento pendente (erro), idade abaixo do mínimo | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2114-175) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2114-304) |
| Confirmar e-mail | Padrão, código incorreto ou expirado, carregando | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2138-7898) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2138-8011) |
| Recuperar senha | Pedido, enviado, link expirado | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2114-372) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2114-436) |
| Nova senha | Padrão, senha curta, salvando | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2138-8058) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2138-8155) |
| Configuração inicial | Nome (padrão, carregando, nome ocupado), plataformas, tema | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2114-544) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2114-670) |
| Meu perfil | Padrão, conta nova (vazio), carregando, erro | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2124-549) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2124-948) |
| Perfil de outro usuário | Público, privado, indisponível (bloqueado ou inexistente), carregando, erro | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2124-1227) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2124-1451) |
| Editar perfil | Padrão, bio longa, salvando, erro | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2125-1488) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2125-1596) |
| Denunciar, folha | Aberto, enviando, enviado, já denunciado | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2125-1712) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2125-1837) |
| Configurações | Padrão, sair de todos os aparelhos | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2127-2130) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2127-2312) |
| Formas de entrar | Padrão, ligando, última forma ativa, provedor já usado em outra conta, erro | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2127-2539) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2127-2683) |
| Aparência | Padrão | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2127-2804) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2127-2831) |
| Privacidade | Público, privado | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2128-2701) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2128-2766) |
| Usuários bloqueados | Padrão, vazio | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2128-2851) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2128-2917) |
| Excluir conta | Padrão, senha incorreta, excluindo | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2128-3006) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2128-3092) |
| Novo aceite de termos | Padrão | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2134-9048) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2134-9101) |

### Componentes do design system

| Componente | Existe? | Observação |
| --- | --- | --- |
| Button, TextField, Avatar, TopBar, Sheet, Toast | Sim | |
| SelectionRow, AppFilterChip, EmptyState, Skeleton | Sim | Plataformas, estados vazio e carregando |
| GameCover, SectionHeader | Sim | Favoritos e seções do perfil |
| SocialButton | Criado em D0 | Marca oficial de cada provedor entra na implementação |
| StatItem, FavoriteSlot, UserRow, Checkbox, PageIndicator, Switch, ListRow, Tabs, Callout, Button Danger | Criados em D0 | Página Padrões e página do Button |

### Protótipo

- Fluxo: página Protótipo, fluxos "002 Gamer · conta e perfil" ([início](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2137-8445)) e "002 Cozy · conta e perfil" ([início](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2137-9087)).
- Depois da configuração inicial, o app abre o Início vazio da spec 006 ([frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2042-10468)), já aprovado na fase 1, até a 006 entregar o Início completo.
- Caminho principal: Boas-vindas (3 passos) → Criar conta → Confirmar e-mail → Nome de usuário → Plataformas → Tema → Início → Meu perfil → Editar perfil → Salvar volta ao Meu perfil.

### Decisões de design

- A configuração inicial ganhou um terceiro passo para escolher o tema (Gamer, Cozy ou seguir o sistema), além do nome de usuário e das plataformas.
- Estados de carregamento de formulário usam o botão principal desabilitado com o texto da ação em andamento ("Entrando…", "Salvando…"); telas de perfil usam Skeleton.
- Erros de envio e bloqueios aparecem num Callout de perigo no topo do formulário; perfil indisponível e falha de carregamento usam EmptyState.
- Confirmações destrutivas ou com efeito amplo ("Sair de todos os aparelhos") usam folha com o botão Danger e "Cancelar".

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Uma pessoa nova conclui o cadastro (incluindo consentimento e configuração inicial) em até 2 minutos com e-mail e em até 1 minuto com um provedor.
- **SC-002**: 90% das pessoas que começam o cadastro chegam à tela inicial do app na primeira tentativa, medido no beta fechado.
- **SC-003**: Uma pessoa que usa o app pelo menos uma vez a cada 30 dias nunca precisa entrar de novo, e uma sessão parada por mais de 30 dias deixa de dar acesso em 100% dos casos.
- **SC-004**: Nenhuma resposta de cadastro, login ou recuperação de senha permite descobrir se um e-mail tem conta, verificado em teste com e-mails cadastrados e não cadastrados.
- **SC-005**: Mudanças de privacidade e de bloqueio valem para todas as outras pessoas em até 5 segundos.
- **SC-006**: Depois de excluída, a conta deixa de aparecer para outras pessoas em até 5 segundos, e nenhum dado pessoal dela resta no sistema 24 horas depois, verificado por consulta a todos os lugares onde ele é guardado.
- **SC-007**: 100% das contas têm o registro de aceite da versão vigente dos termos e da política antes de usar o app.
- **SC-008**: Toda denúncia enviada fica disponível para análise do mantenedor, sem perda, em até 1 minuto.

## Assumptions

- Seguir outras pessoas, feed e busca de pessoas ficam na spec 006. Nesta spec, o perfil de outra pessoa é aberto por link direto ou pelos pontos do app que já mostram outros usuários.
- Perfil privado, nesta spec, mostra só avatar e nome de usuário para todos os outros. A regra para seguidores aprovados entra na 006.
- A análise das denúncias é feita pelo mantenedor fora do app (painel ou consulta direta). Não há tela de moderação no MVP.
- A escolha e a ordem dos favoritos dependem da busca de jogos e ficam para a spec 003.
- As estatísticas dependem dos registros da spec 004. Até lá, o perfil mostra valores zerados.
- Exportar os dados da conta é da spec 013 (tela "Exportar meus dados"); esta spec cobre consentimento, acesso à política e exclusão.
- Vincular a Steam para importar biblioteca e amigos (RF32) é da spec 010, separado do login por Steam desta spec.
- E-mails transacionais (recuperação de senha) saem de um serviço de envio gratuito; a escolha fica para o plano.
- O e-mail é confirmado por código antes da conta existir; contas criadas por provedor usam o e-mail que o provedor informa, sem nova confirmação.
- Os textos dos termos de uso e da política de privacidade são escritos pelo autor do projeto; a spec define só onde aparecem e como o aceite é registrado.
- O tema escolhido na tela de aparência substitui a troca rápida pelo TopBar da 001 como preferência salva; os dois mexem na mesma preferência.
