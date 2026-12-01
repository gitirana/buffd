# Requisitos finais do MVP — App de jogos

30/11/2026 · Tauã Manoel Gitirana

Versão editável: [documento no Claude](https://claude.ai/artifact/TQRhi1XANLBLrHSRKet4KF)

## Visão geral

O MVP é um diário social de jogos (estilo Letterboxd) com rede social gamer, lançado ao mesmo tempo na web, no iOS e no Android. Os diferenciais do lançamento são a gamificação no estilo Duolingo e a descoberta de parceiros de jogo a partir dos amigos da Steam. O sorteador de jogos é a primeira entrega da versão 1.1.

- **Público inicial:** jogadores brasileiros que acompanham o que jogam e querem registrar e comentar seus jogos.
- **Idioma:** pt-BR no lançamento, com estrutura pronta para inglês.
- **Objetivo do MVP:** validar a retenção. A meta é o usuário continuar registrando jogos depois da primeira semana, onde os concorrentes perdem a maior parte da base.
- **Métrica principal:** usuários com pelo menos um registro por semana (WAU de registro) e retenção D7 e D30.

## Requisitos funcionais

São 18 requisitos base. Os diferenciais e regras extras estão nas seções seguintes; o sorteador (RF19 a RF23) fica para a versão 1.1.

| ID | Área | Requisito |
| --- | --- | --- |
| RF01 | Conta | Cadastro e login por e-mail e OAuth (Google, Apple, Discord e Steam) |
| RF02 | Perfil | Avatar, bio, plataformas que possui (RF42), até 5 jogos favoritos e estatísticas (jogos zerados, horas, notas médias) |
| RF03 | Perfil | Perfil público ou privado; bloquear e denunciar usuários |
| RF04 | Catálogo | Busca de jogos com filtros por plataforma, gênero e ano de lançamento |
| RF05 | Catálogo | Página do jogo: capa, sinopse, plataformas, data de lançamento, média da comunidade, reviews e amigos que jogaram |
| RF06 | Catálogo | Edições, remasters e DLCs agrupados sob o jogo principal, sem páginas duplicadas |
| RF07 | Biblioteca | Status: Quero jogar, Jogando, Zerado, 100%, Pausado e Abandonado |
| RF08 | Diário | Registro de jogatina com datas, plataforma, horas, dificuldade, número da playthrough, nota de 0,5 a 5 e like |
| RF09 | Diário | Nota independente de review (dar nota sem escrever texto) |
| RF10 | Diário | Registro rápido em até 3 toques no celular, inclusive a partir do jogo mais recente |
| RF11 | Reviews | Reviews com marcação de spoiler, curtidas e comentários |
| RF12 | Listas | Listas customizadas, ranqueadas ou não, públicas ou privadas |
| RF13 | Listas | Backlog e wishlist como listas especiais do sistema |
| RF14 | Social | Seguir usuários e feed de atividades (registros, reviews, listas e conquistas) |
| RF15 | Social | Status "Jogando agora" visível no perfil e no feed |
| RF16 | Notificações | Push e in-app para novo seguidor, curtida, comentário e lançamento da wishlist |
| RF17 | Dados | Importação da biblioteca Steam e de CSV; exportação completa em CSV |
| RF18 | Dados | Alerta de lançamento para jogos da wishlist |

## Sorteador de jogos ("O que jogar hoje?") — versão 1.1

O sorteador fica fora do MVP e é a primeira entrega da versão 1.1. Ele escolhe o próximo jogo dentro de uma lista do usuário, aplicando filtros opcionais. Ele responde a uma pergunta que nenhum concorrente resolve bem.

| ID | Requisito |
| --- | --- |
| RF19 | Sortear um jogo do backlog, da wishlist ou de qualquer lista do usuário |
| RF20 | Filtros opcionais: tempo disponível (ex.: menos de 10 h, usando o tempo médio de conclusão), gênero, plataforma, single ou multiplayer. Jogos de plataformas que o usuário não tem nunca são sorteados (RF44) |
| RF21 | Animação de sorteio (roleta ou cartas) com opção de "sortear de novo" e limite de 3 novos sorteios por rodada, para dar peso à escolha |
| RF22 | Botão "Aceitar" que move o jogo para Jogando e gera XP |
| RF23 | Sorteio compartilhável como card no feed e fora do app |

Pergunta em aberto: qual fonte usar para o tempo médio de conclusão. O IGDB tem o campo `game_time_to_beats`; o HowLongToBeat não tem API oficial.

## Gamificação estilo Duolingo

A gamificação recompensa o hábito de registrar e avaliar jogos, com XP, ofensiva, ligas, conquistas e uma moeda para itens cosméticos. O objetivo é atacar a queda de uso depois da primeira semana.

| ID | Mecânica | Requisito |
| --- | --- | --- |
| RF24 | XP | Ganhar XP por ações (tabela abaixo), com total semanal e total geral no perfil |
| RF25 | Ofensiva | Contador de semanas seguidas com pelo menos 1 registro, nota ou review. Semanal, e não diário, porque ninguém joga todo dia |
| RF26 | Proteção de ofensiva | Item que salva a ofensiva numa semana sem atividade; comprado com moeda, limite de 2 guardados |
| RF27 | Ligas semanais | Grupos de até 30 usuários com XP parecido; os primeiros sobem de divisão e os últimos descem (Bronze, Prata, Ouro, Diamante, Lendário). Opção de sair das ligas |
| RF28 | Conquistas | Medalhas por marcos (primeira review, 10 jogos zerados, 5 gêneros diferentes, 1 ano de ofensiva etc.) exibidas no perfil |
| RF29 | Moeda | "Fichas" ganhas com XP, conquistas e baús; gastas só em proteção de ofensiva e cosméticos (molduras de avatar, temas de perfil, cores de destaque). Nada é vendido por dinheiro no MVP |
| RF30 | Metas e baús | Meta semanal escolhida pelo usuário (ex.: 2 registros); ao cumprir, abre um baú com fichas |
| RF31 | Retrospectiva | Resumo anual compartilhável: horas, jogos zerados, gêneros, nota média, maior ofensiva e liga máxima |

### Tabela inicial de XP

| Ação | XP | Limite |
| --- | --- | --- |
| Registrar sessão ou mudar status | 10 | 5 por dia |
| Dar nota | 5 | 10 por dia |
| Escrever review (mínimo de 140 caracteres) | 30 | 3 por dia |
| Review recebe curtida | 2 | 50 por semana |
| Zerar um jogo | 50 | Sem limite |
| Medalha (conquista) nova sincronizada da plataforma | 5 | 50 XP por dia; medalhas antigas da importação não rendem XP |
| Aceitar jogo sorteado (v1.1) | 15 | 1 por dia |
| Criar lista com 5 jogos ou mais | 20 | 2 por dia |

### Regras contra abuso

- Reviews removidas por denúncia perdem o XP e as fichas que geraram.
- Texto repetido ou copiado de outra review não gera XP.
- Jogo zerado só conta uma vez por playthrough registrada, com intervalo mínimo entre registros do mesmo jogo.
- Os valores de XP ficam em configuração no servidor, para ajustar sem lançar versão nova do app.

## Parceiros de jogo e amigos da Steam

O usuário conecta a conta Steam, o app encontra quais amigos da Steam já têm conta e mostra quem tem cada jogo e topa jogar junto. É uma versão leve de LFG, baseada na rede que o usuário já tem, e não em desconhecidos.

### Fluxo

1. O usuário vincula a Steam pelo login da Steam (OpenID), e o app guarda o SteamID.
2. O app busca a lista de amigos na Steam Web API.
3. Os SteamIDs dos amigos são cruzados com os usuários que também vincularam a Steam.
4. Quem tem conta aparece em "Amigos da Steam no app", com botão de seguir (ou seguir todos).
5. Quem não tem conta recebe convite por link compartilhável, que dá fichas a quem convida quando o amigo se cadastra.

### Requisitos

| ID | Requisito |
| --- | --- |
| RF32 | Vincular e desvincular a conta Steam nas configurações (separado do login por Steam) |
| RF33 | Encontrar amigos da Steam que têm conta no app e sugerir segui-los; refazer a busca sob demanda e 1 vez por semana |
| RF34 | Convite por link para amigos sem conta, com recompensa em fichas para quem convida |
| RF35 | Marcar um jogo como "Aberto a jogar junto" (co-op ou multiplayer), com plataforma e horários preferidos |
| RF36 | Na página do jogo, seção "Parceiros": quem eu sigo e tem o jogo, está jogando ou marcou "Aberto a jogar junto"; botão que abre o perfil Steam do amigo |

### Privacidade

- Ser encontrável por amigos da Steam é opt-in, desligado por padrão.
- O app não guarda a lista de amigos de quem não tem conta; guarda só o resultado do cruzamento.
- A Steam só devolve a lista de amigos e os jogos quando o perfil do usuário está público. A tela de vínculo explica isso e ensina a mudar a privacidade na Steam.
- Conversa entre jogadores fica fora do MVP: o contato acontece pela Steam ou pelo Discord.

## Status automático por inatividade

Um jogo em Jogando passa para Pausado após 2 semanas sem atividade e para Abandonado após 4 semanas. Conta como atividade um registro manual de horas ou tempo de jogo detectado por integração (no MVP, a Steam).

| ID | Requisito |
| --- | --- |
| RF37 | Job diário verifica jogos em Jogando: 14 dias sem atividade → Pausado; 28 dias → Abandonado |
| RF38 | Com a Steam vinculada, o tempo jogado recente de cada jogo é lido automaticamente; jogo com tempo novo conta como ativo e as horas entram no diário sem ação do usuário |
| RF39 | Notificação 2 dias antes de cada mudança ("Ainda jogando X?"), com resposta em 1 toque para manter o status |
| RF40 | Toda mudança automática aparece no histórico do jogo e pode ser desfeita; não gera nem remove XP |
| RF41 | Configuração para desligar a regra ou mudar os prazos |

## Plataformas do usuário

O usuário informa no perfil quais plataformas tem, escolhe em qual jogou a cada registro, e sorteios e sugestões só consideram jogos que ele consegue jogar.

| ID | Requisito |
| --- | --- |
| RF42 | "Minhas plataformas" no perfil e na configuração inicial: o usuário marca as plataformas que possui (ex.: PC, PS5, PS4, Xbox Series, Switch, Switch 2, Steam Deck, celular) e pode editar quando quiser |
| RF43 | Todo registro de sessão guarda a plataforma em que o jogo foi jogado. As opções mostram primeiro as plataformas do perfil que também existem para o jogo, mais "Outra" para qualquer plataforma do jogo |
| RF44 | O sorteador (v1.1) e as sugestões de jogos ("Em alta", recomendações) só consideram jogos disponíveis em pelo menos uma plataforma do perfil. Sem plataformas no perfil, nada é filtrado, e o app sugere completar o perfil |
| RF45 | O usuário pode ampliar o filtro manualmente na busca e no sorteador (ex.: incluir uma plataforma que vai comprar), sem mudar o perfil |

## Ajustes da revisão de design

Vindos dos comentários nas telas da fase 1.

| ID | Requisito |
| --- | --- |
| RF46 | No registro rápido, as horas são opcionais: dá para registrar a sessão só com a plataforma |
| RF47 | Seção "Sugestões para você" no Início, baseada nos jogos zerados e favoritos, com prioridade para os mais recentes e respeitando as plataformas do perfil (RF44) |
| RF48 | Com a Steam vinculada, o card "Jogando agora" mostra um único selo com a quantidade de medalhas (conquistas) obtidas no jogo, ex.: "18 medalhas conquistadas". Cada medalha nova sincronizada rende XP (ver tabela de XP) |
| RF49 | Botão de trocar tema na barra do topo, alternando entre Gamer e Cozy; a escolha fica salva na conta |
| RF50 | Os indicadores de XP, ofensiva e fichas explicam o que são ao tocar e segurar (celular) ou passar o mouse (web) |
| RF51 | Jogos com status Zerado ou 100% mostram, ao lado do status, a plataforma em que foram zerados, nos resultados de busca e nas listas. Outros status nunca mostram esse selo |
| RF52 | Favoritar um jogo tem destaque próprio, separado da nota, e entra nos 5 favoritos do perfil |

### Fontes de conquistas

| Plataforma | Como obter | Situação |
| --- | --- | --- |
| Steam | Web API oficial: `GetPlayerAchievements` (conquistas do usuário com data de desbloqueio) para contar as medalhas e dar o XP. Exige perfil público e chave da Web API no backend | MVP |
| PlayStation | Não há API pública. Bibliotecas da comunidade usam o token NPSSO da conta, por engenharia reversa e com risco de bloqueio da conta | Fora do MVP; só com parceria ou API oficial |
| Xbox / Game Pass | As APIs de conquistas são para jogos parceiros (GDK). Serviços não oficiais existem, mas dependem de terceiros | Fora do MVP; avaliar depois |

## Requisitos não funcionais

| ID | Categoria | Requisito |
| --- | --- | --- |
| RNF01 | Plataforma | Flutter, com uma única base de código para web, iOS e Android |
| RNF02 | Catálogo | Cache próprio dos dados do IGDB, atualizado em segundo plano; o app nunca consulta o IGDB direto do cliente (limite de 4 requisições por segundo) |
| RNF03 | Licença | Atribuição visível ao IGDB e acordo de parceria comercial antes de monetizar |
| RNF04 | Offline | Registro de jogatina funciona offline e sincroniza depois, sem duplicar XP |
| RNF05 | Desempenho | Busca responde em até 500 ms (p95); registro rápido conclui em até 1 s |
| RNF06 | Gamificação | Cálculo de XP, ofensiva e ligas no servidor, com fuso horário do usuário e registro auditável de cada ganho |
| RNF07 | LGPD | Consentimento explícito, exportação e exclusão de conta e dados, política de privacidade em pt-BR |
| RNF08 | Idiomas | Textos externalizados; pt-BR no lançamento |
| RNF09 | Moderação | Denúncia de reviews e perfis, filtro de palavras e limite de postagens por minuto |
| RNF10 | Acessibilidade | Contraste AA, suporte a leitores de tela e texto dinâmico; animações podem ser reduzidas |
| RNF11 | Métricas | Telemetria de retenção (D1, D7, D30), ofensivas ativas e uso do sorteador |
| RNF12 | Segurança | Tokens da Steam e chaves de API só no servidor; rate limit na API pública |

## Engenharia e qualidade

O processo de engenharia é requisito e não opcional: desenvolvimento guiado por especificação, organização por feature, backend próprio e nenhuma feature concluída sem testes.

| ID | Requisito |
| --- | --- |
| RNF13 | Organização por feature no app e no backend: cada feature com suas camadas (data, domain, presentation) e comunicação entre features só por contratos públicos |
| RNF14 | Backend próprio em Serverpod com API RPC tipada e cliente gerado e jobs agendados (status automático, sincronização com a Steam, ligas) |
| RNF15 | Testes obrigatórios: unitários, de widget e golden no app; unitários e de integração com banco real em container no backend; testes ponta a ponta dos fluxos críticos; cobertura mínima de 80% na camada domain |
| RNF16 | CI no GitHub Actions bloqueia o merge se lint, formatação ou testes falharem; deploy automático da web e build do Android a cada merge na main |
| RNF17 | Desenvolvimento guiado por especificação com GitHub SpecKit: cada feature tem spec, plan e tasks em specs/, seguindo a constitution do projeto |
| RNF18 | Documentação: README de vitrine, ADRs, diagramas C4, modelo de dados, changelog e commits convencionais |
| RNF19 | Observabilidade: Sentry no app e no backend e logs estruturados |

## Fora do escopo do MVP

Ficam para depois do lançamento, nesta ordem de prioridade:

1. Sorteador de jogos (RF19 a RF23): primeira entrega da versão 1.1
2. Chat entre usuários e LFG aberto a desconhecidos
3. Clubes por jogo ou gênero, listas colaborativas e desafios temáticos
4. Recomendar um jogo a um amigo
5. Foco Brasil: preços em reais, alerta de promoção e catálogo do Game Pass e da PS Plus
6. Importação da PSN e da Xbox
7. Grid visual da biblioteca proporcional ao tempo jogado
8. Monetização (plano premium só com cosméticos e recursos avançados)
9. Registro por linguagem natural com IA, spoilers liberados conforme o progresso e jogos de tabuleiro
10. Sistema de temas personalizáveis: vários temas pré-definidos para o usuário escolher. O MVP lança com dois temas, Gamer e Cozy, já com a estrutura de tokens preparada
11. Fórum por jogo (detalhado abaixo)
12. Cronômetro de sessão: iniciar e parar uma sessão no app para registrar o tempo jogado sem digitar; com a Steam vinculada, o tempo vem automaticamente (RF38)

### Versões futuras: fórum por jogo

Cada jogo terá um fórum próprio, acessado pela página do jogo, para perguntas sobre missões, dúvidas, conversas sobre a história e dicas. Como o assunto é a história, o controle de spoiler é obrigatório.

| ID | Requisito |
| --- | --- |
| RFF01 | Fórum dentro da página de cada jogo, com tópicos e respostas |
| RFF02 | Categorias de tópico: Missões, Dúvidas, História, Dicas e builds, Geral |
| RFF03 | Marcação de spoiler obrigatória ao criar tópico ou resposta, com o ponto do jogo a que se refere (ex.: capítulo, ato ou porcentagem da campanha) |
| RFF04 | Conteúdo com spoiler fica oculto até o leitor revelar; quando o progresso registrado do leitor já passou do ponto marcado, o conteúdo aparece direto |
| RFF05 | Título do tópico nunca pode conter spoiler; o conteúdo sensível vai só no corpo |
| RFF06 | Votos nas respostas e marcação de melhor resposta pelo autor da pergunta |
| RFF07 | Busca dentro do fórum do jogo e aviso de tópico parecido antes de publicar |
| RFF08 | Moderação: denúncia de spoiler sem marcação, remoção e reclassificação do tópico por moderadores |
| RFF09 | Integração com a gamificação: XP por respostas marcadas como melhor resposta, com os mesmos limites contra abuso |

## Riscos e dependências externas

| Risco | Impacto | Mitigação |
| --- | --- | --- |
| IGDB exige parceria comercial e atribuição | Bloqueia a monetização | Pedir a parceria antes do lançamento público; RAWG como plano B (uso comercial grátis para startups até 100 mil usuários ativos por mês) |
| Perfis Steam privados | Encontra poucos amigos e importa menos jogos | Tela explicando como deixar o perfil público; importação por CSV como alternativa |
| Gamificação incentiva reviews vazias | Conteúdo ruim no feed | Mínimo de caracteres, limites diários, perda de XP por denúncia |
| Ligas com pouca gente no início | Ligas vazias desmotivam | Ativar ligas só com base mínima de usuários ativos; até lá, ranking entre quem o usuário segue |
| Tempo médio de conclusão sem fonte oficial | Filtro de tempo do sorteador fica impreciso | Usar dados do IGDB e complementar com as horas registradas pelos próprios usuários |
| Escopo grande para um MVP | Atraso no lançamento | Lançar a web e o Android primeiro se o iOS atrasar; ligas podem ficar para a versão 1.1 |
