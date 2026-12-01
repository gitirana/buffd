# Roteiro de specs

Cada linha vira uma pasta `specs/NNN-nome/` criada pelo `/speckit-specify`. A ordem respeita as dependências entre features. Os requisitos (RF/RNF) vêm de [docs/requisitos-mvp.md](../docs/requisitos-mvp.md).

## MVP (1.0)

| # | Feature | Requisitos | Depende de |
| --- | --- | --- | --- |
| 001 | fundacao | RNF01, RNF08, RNF13–RNF19 | — |
| 002 | auth-perfil | RF01–RF03, RF42, RNF07 | 001 |
| 003 | catalogo | RF04–RF06, RF44 (sugestões), RF45, RNF02, RNF03 | 001, 002 |
| 004 | biblioteca-diario | RF07–RF10, RF43, RNF04 | 002, 003 |
| 005 | reviews-listas | RF11–RF13, RNF09 | 004 |
| 006 | social-feed | RF14, RF15 | 005 |
| 007 | notificacoes | RF16, RF18 | 006 |
| 008 | gamificacao | RF24–RF26, RF28–RF31, RNF06 | 004, 005 |
| 009 | ligas | RF27 | 008 |
| 010 | steam | RF17 (Steam), RF32, RF33, RF38 | 004 |
| 011 | parceiros | RF34–RF36 | 006, 010 |
| 012 | status-automatico | RF37, RF39–RF41 | 004, 007, 010 |
| 013 | import-export-csv | RF17 (CSV), RNF07 | 004 |

## Versão 1.1

| # | Feature | Requisitos | Depende de |
| --- | --- | --- | --- |
| 014 | sorteador | RF19–RF23, RF44, RF45 | 004, 008 |

## Fluxo de design

Features com interface passam pelo [fluxo de design](../docs/design/fluxo-de-design.md) entre o `/speckit-clarify` e o `/speckit-plan`. A spec só segue para o plano com a seção "Design" preenchida ([modelo](../docs/design/secao-design-spec.md)). As telas ficam na seção de mesmo número no Figma.

## Prompts para o `/speckit-specify`

Copie o bloco da feature como argumento do comando. Os prompts descrevem só o quê e o porquê; as escolhas técnicas entram no `/speckit-plan` e já estão na constitution.

### 001 — fundacao

```
Base do projeto para que todas as features possam ser construídas com qualidade desde o primeiro dia. Monorepo com o app Flutter (web, iOS e Android), o backend Serverpod e o cliente gerado. Estrutura de pastas por feature no app e no servidor, com uma feature de exemplo ponta a ponta (health check) que prova a comunicação app-servidor. Design system no código espelhando o Figma: tokens de cor (claro e escuro), tipografia, espaçamento, raio e elevação com os mesmos nomes das variáveis do Figma, e componentes base (botão, campo de texto, card de jogo, nota, avatar, chip de status, barra de navegação, badges de XP e ofensiva), cada um com golden test e catálogo navegável. Internacionalização com pt-BR. Pipeline de CI que roda análise estática, formatação, testes e cobertura e bloqueia o merge se algo falhar, e faz deploy da versão web a cada merge na main. Monitoramento de erros no app e no servidor.
```

### 002 — auth-perfil

```
Pessoas precisam criar uma conta e ter um perfil para registrar seus jogos e serem encontradas por amigos. Cadastro e login por e-mail e senha e por Google, Apple, Discord e Steam. Perfil com avatar, nome de usuário único, bio, as plataformas que o usuário possui (editáveis no perfil e na configuração inicial), até 5 jogos favoritos e estatísticas (jogos zerados, horas jogadas, nota média). O perfil pode ser público ou privado. Usuários podem bloquear e denunciar outros usuários. Conforme a LGPD, o usuário dá consentimento explícito no cadastro e pode excluir a conta e todos os seus dados.
```

### 003 — catalogo

```
Usuários precisam encontrar qualquer jogo rapidamente para registrá-lo. Busca por nome com filtros por plataforma, gênero e ano de lançamento, com resultados em até meio segundo. Página do jogo com capa, sinopse, plataformas, data de lançamento, média de notas da comunidade, reviews recentes e amigos que jogaram. Edições, remasters e DLCs aparecem agrupados sob o jogo principal, sem páginas duplicadas. Sugestões como "Em alta" só mostram jogos disponíveis em alguma plataforma que o usuário possui; na busca ele pode ampliar o filtro manualmente. Os dados vêm de uma base externa de jogos e devem continuar disponíveis mesmo se essa base ficar fora do ar, com atribuição visível à fonte.
```

### 004 — biblioteca-diario

```
O centro do produto: registrar o que se joga deve ser tão rápido quanto pegar o celular depois de uma partida. Cada jogo da biblioteca tem um status (Quero jogar, Jogando, Zerado, 100%, Pausado, Abandonado). O usuário registra sessões de jogo com data, horas, a plataforma em que jogou (com as plataformas do perfil primeiro e a opção "Outra"), dificuldade e número da playthrough, e pode dar nota de 0,5 a 5 e like sem precisar escrever review. Existe um registro rápido em até 3 toques, inclusive a partir do jogo mais recente. Registros funcionam sem internet e sincronizam depois sem duplicar.
```

### 005 — reviews-listas

```
Usuários querem compartilhar opiniões e organizar jogos. Reviews com texto, marcação de spoiler, curtidas e comentários. Listas personalizadas, ranqueadas ou não, públicas ou privadas, com nota opcional em cada item. Backlog e wishlist são listas especiais criadas automaticamente. Reviews e comentários podem ser denunciados, há filtro de palavras ofensivas e limite de postagens por minuto para evitar spam.
```

### 006 — social-feed

```
O app é uma rede social: usuários seguem outros e acompanham o que eles jogam. Seguir e deixar de seguir, listas de seguidores e seguindo. Feed com as atividades de quem o usuário segue: registros, reviews, listas novas e conquistas. Status "Jogando agora" visível no perfil e no feed. Perfis privados e usuários bloqueados não aparecem para quem não deve vê-los.
```

### 007 — notificacoes

```
Usuários precisam saber quando algo relevante acontece sem abrir o app. Notificações push e dentro do app para novo seguidor, curtida, comentário e lançamento de um jogo da wishlist. Central de notificações com lidas e não lidas. O usuário escolhe quais tipos quer receber.
```

### 008 — gamificacao

```
Usuários de apps de registro de jogos costumam desistir depois da primeira semana; a gamificação recompensa o hábito no estilo Duolingo. Ações geram XP conforme uma tabela configurável com limites diários (registrar sessão, dar nota, escrever review com mínimo de caracteres, receber curtida, zerar jogo, criar lista). Ofensiva semanal: semanas seguidas com pelo menos um registro, nota ou review, com item de proteção que salva a ofensiva. Conquistas por marcos exibidas no perfil. Moeda virtual (fichas) ganha com XP, conquistas e baús de meta semanal, gasta só em proteção de ofensiva e cosméticos de perfil. Retrospectiva anual compartilhável. Conteúdo removido por denúncia perde o XP e as fichas que gerou; texto repetido não gera XP.
```

### 009 — ligas

```
Competição semanal para manter o engajamento. Usuários ativos são agrupados em ligas de até 30 pessoas com XP parecido. No fim da semana, os primeiros sobem de divisão e os últimos descem (Bronze, Prata, Ouro, Diamante, Lendário). O usuário pode sair das ligas. Enquanto a base de usuários for pequena, o ranking é entre as pessoas que o usuário segue.
```

### 010 — steam

```
Muitos usuários já têm a biblioteca na Steam e não querem cadastrar tudo à mão. O usuário vincula a conta Steam nas configurações e pode desvincular quando quiser. Ao vincular, importa a biblioteca com horas jogadas. O app passa a ler periodicamente o tempo jogado recente e lança as horas no diário automaticamente. Também encontra quais amigos da Steam já têm conta no app e sugere segui-los, com opção de seguir todos. Ser encontrável por amigos da Steam é opt-in. Quando o perfil Steam é privado, o app explica como torná-lo público.
```

### 011 — parceiros

```
Encontrar com quem jogar é difícil; o app usa a rede que o usuário já tem. O usuário marca um jogo como "Aberto a jogar junto", com plataforma e horários preferidos. Na página do jogo, a seção "Parceiros" mostra quem o usuário segue e tem o jogo, está jogando ou marcou "Aberto a jogar junto", com atalho para o perfil Steam do amigo. Amigos da Steam sem conta recebem convite por link, e quem convida ganha fichas quando o amigo se cadastra.
```

### 012 — status-automatico

```
A biblioteca fica desatualizada quando o usuário esquece de mudar o status de jogos que largou. Um jogo em Jogando passa para Pausado após 14 dias sem atividade e para Abandonado após 28 dias. Conta como atividade um registro manual ou tempo de jogo detectado pela Steam. Dois dias antes de cada mudança o usuário recebe um aviso e pode manter o status com um toque. Toda mudança automática aparece no histórico do jogo, pode ser desfeita e não gera nem remove XP. O usuário pode desligar a regra ou mudar os prazos.
```

### 013 — import-export-csv

```
Usuários vindos de outros apps precisam trazer seus dados, e todos devem poder levá-los embora. Importação de biblioteca por CSV com prévia, mapeamento de colunas e relatório de jogos não encontrados. Exportação completa dos dados do usuário (biblioteca, diário, reviews, listas) em CSV, atendendo ao direito de portabilidade da LGPD.
```

### 014 — sorteador (1.1)

```
Quem tem um backlog grande não sabe o que jogar a seguir. O usuário sorteia um jogo de qualquer lista sua (backlog, wishlist ou personalizada), com filtros opcionais de tempo disponível, gênero, plataforma e single ou multiplayer. Jogos de plataformas que o usuário não possui nunca são sorteados, a menos que ele amplie o filtro naquela rodada. O sorteio tem uma animação e permite sortear de novo até 3 vezes por rodada. Ao aceitar, o jogo vai para Jogando e o usuário ganha XP. O resultado pode ser compartilhado como card no feed e fora do app.
```
