# Inventário de telas do MVP

Organizado pela numeração das specs, que é a mesma das páginas de telas no Figma. Tipos: **Tela** (página inteira), **Folha** (bottom sheet no celular, painel lateral ou modal na web), **Modal** (diálogo ou celebração sobre a tela).

Cada item é desenhado em celular (393 px) e web (1440 px), com os estados vazio, carregando, erro e sucesso quando se aplicam. No Figma, cada tela tem uma seção "· Gamer" e, logo abaixo, uma "· Cozy" com os mesmos frames no modo Cozy (sufixo `/Cozy` no nome), para ver os dois temas lado a lado.

## Ordem de criação

Começa pelo fluxo principal (buscar → registrar → ganhar XP), que obriga a criar os componentes base, e termina nas telas de suporte. O número entre parênteses é a spec, que também é a página no Figma.

**Fase 1 — Fluxo principal** (feita em 01/12)
1. Shell de navegação (001)
2. Início (006)
3. Buscar (003)
4. Filtros, folha (003)
5. Página do jogo (003)
6. Mudar status, folha (004)
7. Registro rápido, folha (004)
8. Avaliar, folha (004)
9. XP ganho, estado (008)

**Fase 2 — Biblioteca e diário**
10. Biblioteca (004)
11. Registro completo de sessão (004)
12. Meu jogo (004)
13. Diário (004)
14. Edições e DLCs (003)

**Fase 3 — Reviews e listas**
15. Escrever review (005)
16. Review (005)
17. Todas as reviews do jogo (003)
18. Minhas listas (005)
19. Lista (005)
20. Criar ou editar lista (005)
21. Adicionar à lista, folha (005)

**Fase 4 — Gamificação e ligas**
22. Progresso (008)
23. Ofensiva (008)
24. Escolher meta semanal, folha (008)
25. Baú aberto, modal (008)
26. Conquistas (008)
27. Conquista, folha (008)
28. Conquista desbloqueada, modal (008)
29. Loja (008)
30. Liga da semana (009)
31. Resultado da semana, modal (009)

**Fase 5 — Perfil e social** (feita em 03/12)
32. Meu perfil (002)
33. Perfil de outro usuário (002)
34. Editar perfil (002)
35. Seguidores e seguindo (006)
36. Encontrar pessoas (006)
37. Denunciar, folha (002)

**Fase 6 — Entrada no app** (feita em 03/12)
38. Splash (001)
39. Boas-vindas (002)
40. Entrar (002)
41. Criar conta (002)
42. Recuperar senha (002)
43. Configuração inicial (002)

**Fase 7 — Steam e parceiros**
44. Integrações (010)
45. Vincular Steam (010)
46. Perfil Steam privado (010)
47. Importação da biblioteca (010)
48. Amigos da Steam no app (010)
49. Aberto a jogar junto, folha (011)
50. Parceiros do jogo (011)
51. Convidar amigos (011)

**Fase 8 — Notificações e status automático**
52. Notificações (007)
53. Preferências de notificação (007)
54. Pedido de permissão de push, modal (007)
55. "Ainda jogando?", estado (012)
56. Status alterado, estado (012)
57. Configuração de status automático (012)

**Fase 9 — Configurações e dados** (feita em 03/12)
58. Configurações (002)
58a. Formas de entrar (002), pedida pela spec 002 (FR-011a)
59. Aparência (002)
60. Privacidade (002)
61. Usuários bloqueados (002)
62. Excluir conta (002)
63. Importar CSV (013)
64. Mapear colunas (013)
65. Resultado da importação (013)
66. Exportar meus dados (013)

**Fase 10 — Fechamento**
67. Retrospectiva anual (008)
68. Sem conexão, estado (001)
69. Erro genérico, estado (001)
70. Página não encontrada (001)
71. Termos de uso e política de privacidade (001)

## Navegação principal (proposta)

Barra inferior no celular e barra lateral na web, com 5 destinos: **Início**, **Buscar**, **Biblioteca**, **Progresso** e **Perfil**. O sino de notificações fica no topo do Início.

## 001 — Transversais

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 1 | Splash | Tela | |
| 2 | Shell de navegação | Tela | Barra inferior (celular) e barra lateral (web) |
| 3 | Sem conexão | Estado | Banner e indicador de registros na fila offline |
| 4 | Erro genérico | Estado | Com ação de tentar de novo |
| 5 | Página não encontrada | Tela | Só web |
| 6 | Termos de uso e política de privacidade | Tela | |

## 002 — Auth e perfil

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 7 | Boas-vindas | Tela | 3 passos: registrar, ganhar XP, jogar com amigos |
| 8 | Entrar | Tela | E-mail e senha; Google, Apple, Discord, Steam |
| 9 | Criar conta | Tela | Consentimento LGPD |
| 10 | Recuperar senha | Tela | Pedido e confirmação de envio |
| 11 | Configuração inicial | Tela | Nome de usuário, avatar, plataformas que possui (RF42), tema |
| 12 | Meu perfil | Tela | Estatísticas, top 5 favoritos, conquistas, atividade, "Jogando agora" |
| 13 | Perfil de outro usuário | Tela | Seguir; variante de perfil privado |
| 14 | Editar perfil | Tela | Avatar, bio, plataformas que possui (RF42), favoritos |
| 15 | Configurações | Tela | Conta, privacidade, notificações, aparência, integrações, dados, sair |
| 15a | Formas de entrar | Tela | Liga e desliga Google, Apple, Discord e Steam; cria ou troca a senha (FR-011a) |
| 16 | Aparência | Tela | Escolha entre Gamer e Cozy |
| 17 | Privacidade | Tela | Perfil público ou privado, ser encontrável por amigos da Steam |
| 18 | Usuários bloqueados | Tela | |
| 19 | Denunciar | Folha | Usuário, review ou comentário |
| 20 | Excluir conta | Tela | Confirmação com consequências |

## 003 — Catálogo

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 21 | Buscar | Tela | Sem busca (recentes e em alta), resultados, sem resultados |
| 22 | Filtros | Folha | Plataforma, gênero, ano |
| 23 | Página do jogo | Tela | Capa, sinopse, plataformas, média, ações de status e registro, reviews, amigos que jogaram, seção Parceiros |
| 24 | Edições e DLCs | Tela | |
| 25 | Todas as reviews do jogo | Tela | Ordenar por recentes, populares, amigos |

## 004 — Biblioteca e diário

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 26 | Biblioteca | Tela | Abas por status, filtros, ordenação, grade ou lista |
| 27 | Mudar status | Folha | |
| 28 | Registro rápido | Folha | 3 toques: jogo recente, horas, salvar |
| 29 | Registro completo de sessão | Tela | Data, plataforma, horas, dificuldade, playthrough, nota, like |
| 30 | Avaliar | Folha | Nota de 0,5 a 5 e like, sem review |
| 31 | Diário | Tela | Linha do tempo de sessões por mês |
| 32 | Meu jogo | Tela | Sessões, horas, nota, histórico de status (inclui mudanças automáticas) |

## 005 — Reviews e listas

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 33 | Escrever review | Tela | Marcação de spoiler, contador do mínimo para ganhar XP |
| 34 | Review | Tela | Texto, curtidas, comentários |
| 35 | Minhas listas | Tela | Backlog e wishlist fixadas no topo |
| 36 | Lista | Tela | Ranqueada ou não, com notas por item |
| 37 | Criar ou editar lista | Tela | Nome, descrição, ranqueada, pública, reordenar |
| 38 | Adicionar à lista | Folha | |

## 006 — Social e feed

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 39 | Início | Tela | "Jogando agora", XP e ofensiva, atalho de registro, feed de quem você segue |
| 40 | Seguidores e seguindo | Tela | |
| 41 | Encontrar pessoas | Tela | Busca de usuários e sugestões, incluindo amigos da Steam |

## 007 — Notificações

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 42 | Notificações | Tela | Lidas e não lidas, agrupadas por dia |
| 43 | Preferências de notificação | Tela | Por tipo |
| 44 | Pedido de permissão de push | Modal | Explica o valor antes do pedido do sistema |

## 008 — Gamificação

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 45 | Progresso | Tela | XP semanal e total, ofensiva, meta da semana, fichas, atalho para ligas e conquistas |
| 46 | XP ganho | Estado | Toast animado após cada ação |
| 47 | Ofensiva | Tela | Semanas seguidas, recorde, proteções guardadas |
| 48 | Escolher meta semanal | Folha | |
| 49 | Baú aberto | Modal | Recompensa em fichas |
| 50 | Conquistas | Tela | Grade com bloqueadas e desbloqueadas |
| 51 | Conquista | Folha | Detalhe e como desbloquear |
| 52 | Conquista desbloqueada | Modal | Celebração |
| 53 | Loja | Tela | Molduras, temas de perfil, proteção de ofensiva |
| 54 | Retrospectiva anual | Tela | Sequência de cards no estilo stories e card final para compartilhar |

## 009 — Ligas

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 55 | Liga da semana | Tela | Ranking, zonas de subida e descida, tempo restante; variante "ranking entre quem você segue" |
| 56 | Resultado da semana | Modal | Subiu, manteve ou desceu |

## 010 — Steam

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 57 | Integrações | Tela | Steam vinculada ou não |
| 58 | Vincular Steam | Tela | Explicação, login da Steam, sucesso |
| 59 | Perfil Steam privado | Tela | Passo a passo para tornar público |
| 60 | Importação da biblioteca | Tela | Progresso e resumo (importados, não encontrados) |
| 61 | Amigos da Steam no app | Tela | Seguir um a um ou todos; convite para quem não tem conta |

## 011 — Parceiros

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 62 | Aberto a jogar junto | Folha | Plataforma e horários preferidos |
| 63 | Parceiros do jogo | Tela | Lista completa (a prévia fica na página do jogo) |
| 64 | Convidar amigos | Tela | Link de convite e recompensa em fichas |

## 012 — Status automático

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 65 | "Ainda jogando?" | Estado | Card no Início e notificação push, com resposta em 1 toque |
| 66 | Status alterado | Estado | Aviso com opção de desfazer |
| 67 | Configuração de status automático | Tela | Ligar ou desligar, prazos |

## 013 — Importar e exportar

| # | Item | Tipo | Observação |
| --- | --- | --- | --- |
| 68 | Importar CSV | Tela | Envio do arquivo |
| 69 | Mapear colunas | Tela | Prévia das primeiras linhas |
| 70 | Resultado da importação | Tela | Não encontrados com busca manual |
| 71 | Exportar meus dados | Tela | Pedido e arquivo pronto |

## Resumo

| Tipo | Quantidade |
| --- | --- |
| Tela | 53 |
| Folha | 9 |
| Modal | 4 |
| Estado | 5 |
| **Total** | **71** |

Fora do MVP: sorteador (014, versão 1.1).
