# Feature Specification: Fundação do projeto

**Feature Branch**: `001-fundacao`

**Created**: 2026-12-01

**Status**: Draft

**Input**: User description: "Base do projeto para que todas as features possam ser construídas com qualidade desde o primeiro dia. Monorepo com o app Flutter (web, iOS e Android), o backend Serverpod e o cliente gerado. Estrutura de pastas por feature no app e no servidor, com uma feature de exemplo ponta a ponta (health check) que prova a comunicação app-servidor. Design system no código espelhando o Figma: tokens de cor (claro e escuro), tipografia, espaçamento, raio e elevação com os mesmos nomes das variáveis do Figma, e componentes base (botão, campo de texto, card de jogo, nota, avatar, chip de status, barra de navegação, badges de XP e ofensiva), cada um com golden test e catálogo navegável. Internacionalização com pt-BR. Pipeline de CI que roda análise estática, formatação, testes e cobertura e bloqueia o merge se algo falhar, e faz deploy da versão web a cada merge na main. Monitoramento de erros no app e no servidor. Requisitos: RNF01, RNF08, RNF13–RNF19. Issue #5 (épico M0 #1): pronto quando a spec 001 estiver implementada, CI verde, tokens e componentes base no código e Storybook (Widgetbook) publicado."

## Clarifications

### Session 2026-12-01

- Q: A 001 deve publicar o servidor num ambiente de homologação a cada merge na `main`? → A: Sim. Homologação com servidor e banco publicados a cada merge, com os requisitos de segurança de mercado aplicados (FR-029 a FR-038) e tudo dentro de planos gratuitos.
- Q: Nenhuma hospedagem gratuita deixa o banco totalmente fora da internet; qual caminho seguir? → A: Servidor e banco em plataformas gerenciadas gratuitas (decidido no plano: Render + Neon). O banco aceita só conexões com TLS e credencial forte de um usuário sem privilégios de administração, com restrição por origem quando o plano permitir; sem cache na 001 (FR-032 ajustado).
- Q: Os itens das issues antigas #9 e #10 (página de fundamentos no Widgetbook e badge de CI no README) entram na 001? → A: Sim (FR-039 e FR-040).
- Q: Qual o tema inicial do app e onde a pessoa troca entre Gamer e Cozy? → A: O tema inicial segue o sistema (escuro → Gamer, claro → Cozy); a troca é feita pelo botão de tema no TopBar.

## User Scenarios & Testing *(mandatory)*

Os atores desta feature são quem constrói o Buffd: a pessoa desenvolvedora (humana ou agente de IA), a pessoa designer que mantém o Figma e quem revisa os PRs. O usuário final só percebe o resultado de forma indireta: um app consistente nos três alvos, nos dois temas e sem erros silenciosos.

### User Story 1 - Base ponta a ponta funcionando (Priority: P1)

Uma pessoa desenvolvedora clona o repositório, prepara o ambiente com os comandos documentados e abre o app na web. O app consulta o servidor e mostra se ele está disponível. A estrutura de pastas por feature já existe no app e no servidor, com a feature de exemplo `health` servindo de modelo para as próximas.

**Why this priority**: Sem a base rodando e a comunicação app-servidor provada, nenhuma outra feature do MVP pode começar. É o menor incremento que já entrega valor.

**Independent Test**: Num ambiente limpo, seguir o README, subir o servidor e o app web e ver o status "disponível". Derrubar o servidor e ver o status "indisponível".

**Acceptance Scenarios**:

1. **Given** um ambiente com as ferramentas exigidas no README, **When** a pessoa roda os comandos de preparação e de execução, **Then** o servidor e o app web sobem sem erros.
2. **Given** o servidor no ar, **When** o app é aberto, **Then** ele mostra que o servidor está disponível, com a versão do servidor.
3. **Given** o servidor fora do ar, **When** o app é aberto, **Then** ele mostra que o servidor está indisponível, sem travar e com a opção de tentar de novo.
4. **Given** a feature `health`, **When** alguém inspeciona o app e o servidor, **Then** ela segue as camadas da organização por feature e expõe só o arquivo público da feature.
5. **Given** um arquivo de uma feature importando um arquivo interno de outra, **When** a análise estática roda, **Then** ela aponta a violação.

---

### User Story 2 - Design system no código igual ao Figma (Priority: P2)

A pessoa desenvolvedora usa tokens, componentes e padrões com os mesmos nomes do Figma, nos temas Gamer e Cozy, e consulta cada um num catálogo navegável publicado. A pessoa designer confere no catálogo se o widget bate com o componente do Figma.

**Why this priority**: Todas as telas do MVP dependem dos tokens e componentes. Sem eles, cada feature reinventaria estilos e quebraria a fonte única (princípio IX).

**Independent Test**: Abrir o catálogo publicado, alternar entre Gamer e Cozy e comparar cada componente e variante com o frame do Figma. Rodar os golden tests e vê-los passar nos dois temas.

**Acceptance Scenarios**:

1. **Given** as variáveis do Figma exportadas para o repositório, **When** os tokens são gerados para o app, **Then** cada cor, tipografia, espaçamento, raio e elevação existe no código com o mesmo nome e valor, nos dois temas.
2. **Given** um token alterado no arquivo exportado do Figma, **When** os tokens são gerados de novo, **Then** o valor muda no app sem edição manual.
3. **Given** cada componente e padrão, **When** os golden tests rodam, **Then** existe um golden por variante e por tema e todos passam.
4. **Given** o catálogo publicado, **When** alguém abre um componente, **Then** vê as variantes, alterna o tema e encontra o link para o frame do Figma.
5. **Given** a tabela de vínculo Figma ↔ código, **When** um componente é entregue, **Then** a linha dele aponta para o widget e o golden test, com status "Implementado".
6. **Given** o sistema em modo escuro e nenhuma escolha salva, **When** o app abre, **Then** ele usa o tema Gamer; com o sistema em modo claro, usa o Cozy.
7. **Given** o app aberto, **When** a pessoa toca no botão de tema do TopBar, **Then** o tema alterna entre Gamer e Cozy e a escolha continua valendo depois de fechar e abrir o app.
8. **Given** o catálogo publicado, **When** alguém abre a página de fundamentos, **Then** vê cores, tintas, tipografia, raios e espaçamento do tema ativo, com os mesmos nomes dos tokens.

---

### User Story 3 - Qualidade garantida a cada PR (Priority: P3)

Quem abre um PR recebe a verificação automática de análise estática, formatação, testes e cobertura. Se algo falhar, o merge fica bloqueado. A cada merge na `main`, o servidor de homologação, a versão web e o catálogo são publicados e o build do Android é gerado. A versão web publicada conversa com o servidor de homologação.

**Why this priority**: Protege a qualidade de todas as features seguintes e libera a publicação contínua, mas depende da base (P1) e dos testes do design system (P2) para ter o que verificar.

**Independent Test**: Abrir um PR com um erro de formatação e ver o merge bloqueado. Corrigir, ver o CI verde, fazer o merge e acessar a nova versão web no endereço publicado.

**Acceptance Scenarios**:

1. **Given** um PR com falha de análise, formatação, teste ou cobertura do domínio abaixo de 80%, **When** o CI termina, **Then** o merge fica bloqueado e o motivo aparece no PR.
2. **Given** um PR com tudo passando, **When** o CI termina, **Then** o PR pode ser mergeado.
3. **Given** um merge na `main`, **When** o pipeline termina, **Then** a versão web e o catálogo novos estão acessíveis nos endereços públicos e o build do Android fica disponível como artefato.
4. **Given** um merge na `main`, **When** o pipeline termina, **Then** o servidor de homologação roda a versão nova e a versão web publicada mostra o status "disponível".
5. **Given** o ambiente de homologação, **When** alguém tenta acessar as portas de administração do servidor pela internet ou conectar ao banco sem TLS ou sem a credencial, **Then** o acesso é recusado.
6. **Given** um PR vindo de um fork, **When** o CI roda, **Then** ele não tem acesso a nenhum segredo de deploy.

---

### User Story 4 - Erros visíveis fora da máquina local (Priority: P4)

Quando acontece um erro não tratado no app ou no servidor, a equipe recebe o relato com contexto suficiente para reproduzir, e o servidor registra logs estruturados.

**Why this priority**: Importante antes do beta, mas não bloqueia o desenvolvimento das features do M1.

**Independent Test**: Disparar um erro de teste no app e outro no servidor, num ambiente publicado, e ver os dois no painel de monitoramento com versão, ambiente e plataforma.

**Acceptance Scenarios**:

1. **Given** um erro não tratado no app, **When** ele acontece, **Then** o relato chega ao monitoramento com versão, plataforma e ambiente.
2. **Given** um erro não tratado no servidor, **When** ele acontece, **Then** o relato chega ao monitoramento e o log estruturado registra a requisição.
3. **Given** um relato de erro, **When** ele é enviado, **Then** não contém senha, token nem dado pessoal sensível.
4. **Given** o ambiente de desenvolvimento local, **When** um erro acontece, **Then** ele não é enviado ao monitoramento.

---

### User Story 5 - Textos prontos para tradução (Priority: P5)

Todo texto visível ao usuário vem de arquivos de tradução em pt-BR, de modo que nenhum widget tem texto literal e um novo idioma possa ser adicionado sem mexer nas telas.

**Why this priority**: Precisa existir antes da primeira tela real (002), mas é pequeno e não bloqueia P1–P4.

**Independent Test**: Verificar que o texto da tela de status e dos componentes vem do arquivo pt-BR e que a análise aponta texto literal em widget.

**Acceptance Scenarios**:

1. **Given** o app, **When** ele abre, **Then** todos os textos aparecem em pt-BR vindos dos arquivos de tradução.
2. **Given** um widget com texto literal visível ao usuário, **When** a verificação roda, **Then** ela aponta o problema.

---

### Edge Cases

- Servidor lento: a verificação de status desiste depois de um tempo limite e mostra "indisponível" com a opção de tentar de novo, sem travar a interface.
- App e servidor em versões incompatíveis: o status informa a incompatibilidade em vez de falhar silenciosamente.
- Token alterado no arquivo exportado sem regenerar o código: o CI detecta que os tokens gerados estão desatualizados.
- Golden tests em máquinas diferentes: diferenças de renderização entre sistemas não fazem o teste falhar sem motivo; os goldens de referência são gerados num ambiente padronizado.
- Fonte de um tema indisponível no teste: os goldens usam as fontes do projeto embarcadas, não fontes do sistema.
- Falha no deploy depois do merge: a versão publicada anterior continua no ar e a falha aparece no pipeline.
- Segredos do monitoramento e do deploy: ficam só nos segredos do CI e do servidor, nunca no app nem em arquivos versionados.
- Segredo enviado por engano num commit: a proteção de push recusa o envio; se um segredo vazar mesmo assim, ele é revogado e trocado antes de qualquer outra ação.
- Servidor de homologação "dormindo" no plano gratuito: a primeira verificação de status pode demorar; o app mostra "verificando" e só cai para "indisponível" depois do tempo limite, com a opção de tentar de novo.
- Limite do plano gratuito atingido (horas, requisições, armazenamento): o serviço para ou recusa requisições, mas nunca gera cobrança.
- Excesso de requisições ao servidor público: o servidor responde com recusa por limite em vez de cair.
- Deploy do servidor com migração de banco falhando: a versão anterior continua no ar e o pipeline falha.

## Requirements *(mandatory)*

### Functional Requirements

**Base e organização (RNF01, RNF13, RNF14)**

- **FR-001**: O repositório MUST conter, num único monorepo, o app (web, iOS e Android a partir de uma base de código), o servidor e o cliente gerado a partir do servidor.
- **FR-002**: O repositório MUST oferecer comandos únicos para preparar o ambiente e rodar análise, formatação, testes, golden tests e cobertura em todos os pacotes.
- **FR-003**: App e servidor MUST seguir a organização por feature de `docs/architecture/estrutura-de-pastas.md`, com as camadas de cada feature e um arquivo público por feature.
- **FR-004**: A análise estática MUST apontar importação de arquivo interno de outra feature.
- **FR-005**: O sistema MUST ter a feature de exemplo `health`: o servidor informa que está disponível e a sua versão, e o app mostra esse status.
- **FR-006**: O app MUST mostrar os estados "verificando", "disponível", "indisponível" (com a ação "Tentar de novo") e "versão incompatível" (com a ação "Recarregar") da verificação de status, conforme os frames da seção Design.
- **FR-007**: O servidor MUST ter teste de integração com banco de dados real em container, começando pela feature `health`.

**Design system (RNF15, princípio IX)**

- **FR-008**: Os tokens de cor, tipografia, espaçamento, raio e elevação (elevação só quando existir no arquivo exportado; a versão 1.2.0 não tem, por causa da interface plana do ADR 0012) MUST ser gerados a partir do arquivo exportado das variáveis do Figma (`docs/design/tokens/temas.json`), com os mesmos nomes, para os temas Gamer e Cozy.
- **FR-009**: O CI MUST falhar se os tokens gerados estiverem desatualizados em relação ao arquivo exportado.
- **FR-010**: Na primeira abertura, o app MUST usar o tema que corresponde ao modo do sistema: escuro → Gamer, claro → Cozy. O TopBar MUST ter um botão de tema que alterna entre Gamer e Cozy; a escolha manual fica salva no aparelho e passa a valer no lugar do modo do sistema.
- **FR-011**: O design system MUST entregar todos os componentes e padrões que existem no Figma (`docs/design/componentes.md`), com os mesmos nomes, variantes e propriedades:
  - Componentes: Icon, Button, TextField, StatusChip, GameBadge (XP, Streak, Coins), Avatar, Star e RatingStars, ProgressBar, GameCover, GameCard, NavItem, BottomNavigation, SideNavigation, TopBar, Toast e Sheet.
  - Padrões: SectionHeader, NowPlayingCard, ActivityItem, EmptyState, Skeleton, FilterChip, SelectionRow, Stepper, Tooltip, FavoriteToggle e AchievementBadge.
- **FR-012**: Cada componente e padrão MUST ter golden test de cada variante nos dois temas.
- **FR-013**: Cada componente e padrão MUST aparecer num catálogo navegável publicado, com as variantes, a troca de tema e o link para o frame do Figma.
- **FR-039**: O catálogo MUST ter uma página de fundamentos com as cores (incluindo as tintas), a tipografia, os raios e o espaçamento de cada tema, gerada dos mesmos tokens do app, com a troca entre Gamer e Cozy.
- **FR-014**: Componentes e padrões MUST usar só tokens; nenhum valor visual literal fora dos tokens.
- **FR-015**: Componentes e padrões MUST respeitar contraste AA, semântica para leitores de tela, texto dinâmico e a opção de reduzir animações.
- **FR-016**: `docs/design/code-connect.md` MUST ter a linha de cada componente e padrão entregue, com widget, golden test e status atualizados.

**Internacionalização (RNF08)**

- **FR-017**: Todo texto visível ao usuário MUST vir de arquivos de tradução, com pt-BR como idioma do lançamento.
- **FR-018**: A verificação automática MUST apontar texto literal visível ao usuário em widgets.

**CI e entrega (RNF15, RNF16)**

- **FR-019**: O CI MUST rodar, em todo PR, análise estática, verificação de formatação, testes unitários, de widget, golden e de integração, e cobertura.
- **FR-020**: O CI MUST bloquear o merge se qualquer verificação falhar ou se a cobertura da camada de domínio ficar abaixo de 80%.
- **FR-021**: Cada merge na `main` MUST publicar a versão web num endereço público e gerar o build do Android como artefato.
- **FR-022**: Cada merge na `main` MUST publicar o catálogo de componentes atualizado.

**Observabilidade (RNF19)**

- **FR-023**: Erros não tratados do app e do servidor MUST ser enviados a um serviço de monitoramento de erros, com versão, ambiente e plataforma.
- **FR-024**: O servidor MUST gerar logs estruturados de cada requisição e erro.
- **FR-025**: Relatos de erro e logs MUST NOT conter senhas, tokens ou dados pessoais sensíveis.
- **FR-026**: Chaves do monitoramento e do deploy MUST ficar só nos segredos do CI e do servidor.

**Documentação (RNF17, RNF18)**

- **FR-027**: O README MUST explicar como preparar o ambiente, rodar o app e o servidor, rodar os testes e acessar o catálogo e a versão web publicados.
- **FR-040**: O README MUST exibir o badge de status do workflow de CI da `main`.
- **FR-028**: Cada escolha técnica nova relevante feita no plano MUST gerar um ADR.

**Homologação e segurança (RNF12, RNF16)**

- **FR-029**: Cada merge na `main` MUST publicar o servidor num ambiente de homologação, aplicando as migrações do banco, e a versão web publicada MUST usar esse servidor.
- **FR-030**: Todo o ambiente publicado (servidor, banco, web, catálogo, monitoramento e CI) MUST caber em planos gratuitos, sem cobrança possível: onde a plataforma pedir cartão, o teto de gastos fica em zero ou o recurso não é usado.
- **FR-031**: Só a API do servidor MUST ser acessível pela internet, e só por HTTPS. Portas de administração e de inspeção do servidor MUST ficar fechadas para acesso externo.
- **FR-032**: Conexões ao banco MUST exigir criptografia em trânsito e uma credencial forte e exclusiva da homologação, de um usuário sem privilégios de administração. Quando o plano da plataforma permitir restringir o acesso por origem ou por rede privada, a restrição MUST ser ativada. A homologação não usa cache na 001.
- **FR-033**: Segredos (senha do banco, segredo do servidor, chaves de deploy e de monitoramento) MUST ficar só no cofre de segredos da hospedagem e nos ambientes protegidos do CI, com o deploy liberado só a partir da `main`. Credenciais de deploy MUST ter o mínimo de permissão necessário e, quando a plataforma permitir, ser de curta duração.
- **FR-034**: O repositório MUST ter verificação de segredos com bloqueio de push e atualização automática de dependências com alertas de vulnerabilidade.
- **FR-035**: As ações de terceiros usadas no CI MUST ser fixadas por versão imutável, e PRs de forks MUST rodar sem acesso a segredos.
- **FR-036**: O servidor público MUST limitar o número de requisições por cliente e responder com recusa por limite quando ele for excedido.
- **FR-037**: Respostas de erro do servidor publicado MUST ser genéricas, sem pilha nem detalhes internos; o detalhe vai só para o monitoramento e para os logs. O health check MUST devolver apenas o status e a versão do app.
- **FR-038**: A homologação MUST ser isolada de qualquer produção futura (banco, segredos e ambiente de monitoramento próprios) e MUST conter só dados fictícios.

### Key Entities

- **Token de design**: valor nomeado (cor, tipografia, espaçamento, raio, elevação) com um valor por tema; nome idêntico ao da variável do Figma.
- **Tema**: conjunto de valores de tokens; Gamer (escuro) e Cozy (claro).
- **Componente**: widget do design system com nome, variantes e propriedades iguais aos do Figma, um golden por variante e tema e uma entrada no catálogo. Padrões são componentes compostos de outros componentes.
- **Status do servidor**: disponibilidade, versão do servidor e momento da verificação.
- **Relato de erro**: mensagem, pilha, versão, ambiente, plataforma; sem dados sensíveis.

## Design *(obrigatória para features com interface)*

**Status do design**: Aprovado em 2026-12-01 (componentes, padrões e tela de status do `health`, nos temas Gamer e Cozy).

### Telas

Seções no Figma: [Gamer](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2048-559) e [Cozy](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2050-318), página 001 Transversais.

| Tela | Estado | Celular | Web |
| --- | --- | --- | --- |
| Status do servidor | Verificando (carregando) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2048-560) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2048-660) |
| Status do servidor | Disponível (sucesso) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2048-577) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2048-677) |
| Status do servidor | Indisponível (erro, com "Tentar de novo") | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2048-604) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2048-704) |
| Status do servidor | Versão incompatível (erro, com "Recarregar") | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2048-633) | [frame](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2048-733) |

A tela não tem estado vazio: sempre há um resultado de verificação.

### Componentes do design system

| Componente | Existe? | Observação |
| --- | --- | --- |
| Icon | Sim | Tabler Icons, 27 ícones |
| Button | Sim | 18 variantes |
| TextField | Sim | 8 variantes |
| StatusChip | Sim | 6 status da biblioteca |
| GameBadge | Sim | XP, Streak e Coins |
| Avatar | Sim | 6 variantes |
| Star e RatingStars | Sim | Nota de 0,5 a 5 |
| ProgressBar | Sim | 5 variantes |
| GameCover e GameCard | Sim | GameCard usa GameCover |
| NavItem, BottomNavigation, SideNavigation | Sim | Celular e web |
| TopBar | Sim (ajustado em D0, 2026-12-01) | 2 variantes (Main, Back); a Main tem "Trocar tema" (lua no Gamer, sol no Cozy) e as propriedades "Mostrar notificações" e "Mostrar avatar" ([componente](https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2006-161)) |
| Toast | Sim | 4 variantes |
| Sheet | Sim | 1 variante |
| SectionHeader, NowPlayingCard, ActivityItem, EmptyState, Skeleton | Sim | Padrões (página Padrões) |
| FilterChip, SelectionRow, Stepper, Tooltip, FavoriteToggle, AchievementBadge | Sim | Padrões (página Padrões) |

### Protótipo

- Não se aplica: a tela de status é única e não navega para outras.
- Caminho principal: Verificando → Disponível; Indisponível ou Versão incompatível → Verificando pelo botão.

### Decisões de design

- Componentes, variantes e tokens seguem `docs/design/componentes.md` e as variáveis exportadas em `docs/design/tokens/temas.json`.
- Toda tela segue o checklist de minimalismo do style guide (ADR 0012).
- A tela de status usa TopBar Main (sem notificações nem avatar, porque ainda não há conta), Skeleton no estado Verificando e EmptyState nos estados de resultado, com ícones `check`, `x` e `link`. Ela sai de cena quando a 002 trouxer a tela inicial.
- TopBar ajustado em D0: propriedades "Mostrar notificações" e "Mostrar avatar" (padrão ligado) e ícone de tema pelas variáveis `theme/is-dark` e `theme/is-light` (`docs/design/componentes.md`).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Uma pessoa nova no projeto, seguindo só o README, roda o servidor e o app web e vê o status "disponível" em até 30 minutos.
- **SC-002**: 100% dos tokens do arquivo exportado do Figma existem no app com o mesmo nome e valor nos dois temas.
- **SC-003**: 100% dos componentes e padrões do Figma têm golden test de cada variante nos dois temas e aparecem no catálogo publicado.
- **SC-004**: 100% dos PRs com falha de análise, formatação, teste ou cobertura ficam bloqueados para merge.
- **SC-005**: A versão web e o catálogo atualizados ficam acessíveis em até 15 minutos depois de cada merge na `main`.
- **SC-006**: Um erro de teste disparado no app e outro no servidor aparecem no monitoramento em até 5 minutos, sem dados sensíveis.
- **SC-007**: Nenhum texto visível ao usuário fora dos arquivos de tradução e nenhum valor visual literal fora dos tokens.
- **SC-008**: Quem revisa um componente encontra, em até 2 cliques a partir do catálogo, o frame correspondente no Figma.
- **SC-009**: Depois de cada merge na `main`, a versão web publicada mostra o servidor de homologação "disponível" em até 15 minutos.
- **SC-010**: Uma varredura externa do servidor de homologação encontra só a API por HTTPS; as portas de administração não respondem, e o banco recusa conexões sem TLS ou sem a credencial.
- **SC-011**: Zero segredos em arquivos versionados e zero cobranças nas contas das plataformas usadas.

## Assumptions

- As restrições técnicas da constitution (Flutter, Serverpod, Melos, Riverpod, go_router, Widgetbook) valem e serão detalhadas no plano.
- O arquivo `docs/design/tokens/temas.json` é a exportação atual e aprovada das variáveis do Figma; a exportação automática direto do Figma fica para depois (roadmap).
- Os componentes e padrões do Figma estão aprovados; a 001 não cria nem altera componente no Figma.
- iOS é suportado pela base de código e testado localmente; o build automático no CI é só da web e do Android, como diz a RNF16.
- O monitoramento usa um plano gratuito, com envio desligado no ambiente local.
- As plataformas de hospedagem são escolhidas no plano, com ADR, entre as que têm plano gratuito sem cartão, HTTPS e cofre de segredos. Limitações do plano gratuito (servidor que dorme, cotas mensais, banco sem restrição por origem) são aceitas na homologação e registradas no ADR.
- Produção fica para o marco de lançamento; até lá não existe ambiente com dados reais.
- Templates de issue, CODEOWNERS e a regra de proteção da `main` ficam na issue #4; a 001 entrega o CI que essa regra vai exigir.
- A logo do Buffd (#12) não faz parte da 001.
