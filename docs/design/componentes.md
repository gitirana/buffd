# Componentes do design system

Especificação de cada componente: variantes, propriedades e tokens. Serve para construir no Figma e no Flutter com o mesmo contrato. Cada componente tem uma página própria no Figma, com a documentação e a prévia nos dois temas. Todos usam a coleção Tema e trocam entre Gamer e Cozy pelo modo ([ADR 0010](../adr/0010-figma-temas-como-modos.md)).

Status: **No Figma** (criado) · **Implementado** (widget no código) · **Vinculado** (Figma ↔ código).

## Resumo

| Componente | Variantes | Status |
| --- | --- | --- |
| Icon | 41 ícones | Implementado |
| Button | 24 | Implementado |
| TextField | 8 | Implementado |
| StatusChip | 6 | Implementado |
| GameBadge | 3 | Implementado |
| Avatar | 6 | Implementado |
| Star e RatingStars | 3 + 1 | Implementado |
| ProgressBar | 5 | Implementado |
| GameCover | 3 | Implementado |
| GameCard | 2 | Implementado |
| NavItem | 4 | Implementado |
| BottomNavigation | 1 | Implementado |
| SideNavigation | 1 | Implementado |
| TopBar | 2 | Implementado |
| Toast | 4 | Implementado |
| Sheet | 1 | Implementado |
| Logo | 6 | No Figma |
| App Icon | 2 | No Figma |

## Padrões

Componentes compostos na página Padrões, usados direto nas telas.

| Padrão | Uso | Propriedades |
| --- | --- | --- |
| SectionHeader | Título de seção com "Ver tudo" | Título, Ação, Mostrar ação |
| NowPlayingCard | "Jogando agora" no Início | Título, Meta, Progresso, Mostrar medalhas (selo com a quantidade) |
| ActivityItem | Item do feed e reviews | Ação, Jogo (em destaque, cor `primary/text`), Mostrar jogo, Tempo, Review, Mostrar nota, Mostrar review |
| EmptyState | Estados vazios | Título, Descrição, Mostrar ação (botão exposto) |
| Skeleton | Carregamento | Shape = Line, Block, Circle, Cover |
| FilterChip | Filtros e escolhas múltiplas | Selected = On, Off; Texto |
| SelectionRow | Escolha única nas folhas | State = Default, Selected; Texto, Descrição |
| Stepper | Horas no registro rápido (opcional) | Valor |
| Tooltip | Explicação dos indicadores (XP, ofensiva, fichas) | Título, Texto |
| FavoriteToggle | Favoritar um jogo, com destaque próprio | State = Off, On |
| AchievementBadge | Medalhas no NowPlayingCard | Kind = Total (quantidade), Icon, Count; Quantidade, Contador |
| Checkbox | Aceite dos termos e da política no cadastro | State = Off, On, Error; Texto, Erro (só em Error) |
| SocialButton | Entrar ou criar conta com provedor | Provider = Google, Apple, Discord, Steam. A camada Marca é um marcador da marca oficial de cada provedor |
| PageIndicator | Passos das boas-vindas e da configuração inicial | Step = 1, 2, 3 |
| Switch | Liga e desliga com efeito imediato (privacidade, formas de entrar) | State = Off, On |
| ListRow | Linhas das configurações | Trailing = Chevron, Switch, None; Tone = Default, Danger; Texto, Descrição, Mostrar descrição, Mostrar ícone, Ícone |
| TabItem e Tabs | Seguidores e seguindo | TabItem: State = Active, Inactive; Texto. Tabs: 2 abas expostas |
| StatItem | Estatísticas do perfil | Valor, Rótulo |
| UserRow | Pessoa em listas (seguidores, busca, bloqueados, amigos da Steam) | Nome, Meta, Mostrar ação; Avatar e Ação (Button Small) expostos |
| FavoriteSlot | Os 5 favoritos do perfil, 3:4 | State = Empty, Filled |
| Callout | Aviso que muda a decisão (excluir conta, perfil privado) | Tone = Info, Danger; Texto |
| FileDropZone | Escolha do arquivo na importação | State = Empty, Selected; Título, Descrição; Ação exposta |
| SelectField | Escolha numa lista (mapear colunas do CSV) | State = Default, Focused; Rótulo, Valor, Mostrar rótulo |

## Criados

### Icon

41 ícones da [Tabler Icons](https://tabler.io/icons) (MIT), traço 2 px em grade de 24 px, cada um um componente `Icon/<nome>`: home, search, library (books), trophy, user, users, plus, star, flame, bolt, coin, heart, message, bell, gamepad (device-gamepad-2), check, x, chevron-left, chevron-right, filter, dots, settings, eye-off, link, sun, moon, medal, upload, download, file-text, logout, ban, flag, trash, key, lock, palette, chevron-down, user-plus, info-circle, alert-triangle. Traço em `color/text/primary`, sobrescrito na instância. Ícone novo vem da Tabler ([ADR 0011](../adr/0011-tipografia-e-icones-por-tema.md)).

### Button

- **Variantes:** Variant = Primary | Secondary | Ghost | Danger; Size = Medium | Small; State = Default | Pressed | Disabled
- **Propriedades:** Texto, Mostrar ícone, Ícone (troca de instância)
- **Tokens:** Primary usa `primary/default` (`primary/hover` pressionado) com `primary/on`; Secondary tem borda `primary/default` e texto `primary/text`; Ghost só texto `primary/text`; pressionado usa `primary/subtle`; desabilitado usa `bg/surface-alt` e `text/disabled`. Raio `radius/md`. Padding Medium `xl`/`md`, Small `lg`/`sm`.
- **Danger:** `status/danger` com `status/on-danger`; pressionado usa `tint/danger`. Só para ação destrutiva e definitiva (excluir conta), e ocupa o lugar do Primary na tela.
- **Regra:** um Primary (ou Danger) por tela.

### TextField

- **Variantes:** Kind = Text | Search; State = Default | Focused | Error | Disabled
- **Propriedades:** Rótulo, Valor, Ajuda, Mostrar rótulo, Mostrar ajuda
- **Tokens:** campo `bg/surface-alt` com borda `border/default`; foco com borda 2 px `primary/default`; erro com borda `status/danger` e ajuda em `status/danger-text`. Raio `radius/md`. Largura padrão 320 px.

### StatusChip

- **Variantes:** Status = Quero jogar | Jogando | Zerado | 100% | Pausado | Abandonado
- **Tokens (estilo tinta, decidido em 01/12):** fundo e texto da mesma cor em tons diferentes. Quero jogar `tint/primary`; Jogando `tint/secondary`; Zerado `tint/success`; 100% `tint/xp`; Pausado `tint/warning`; Abandonado `tint/danger`, sempre `bg` + `text`. Raio `radius/full`.

### GameBadge

- **Variantes:** Type = XP | Streak | Coins
- **Propriedades:** Valor
- **Tokens:** XP `game/xp`, Streak `game/streak`, Coins `secondary/default`, todos com texto e ícone no token `on` correspondente.

### Avatar

- **Variantes:** Size = Small (28) | Medium (40) | Large (64); Moldura = Sem moldura | Com moldura
- **Propriedades:** Iniciais
- **Tokens:** fundo `primary/subtle`, iniciais `primary/text`, moldura `accent/default` por fora. A moldura é um cosmético da Loja.

## Criados em 01/12 (segunda parte)

### Star e RatingStars

- **Star:** Fill = Full | Half | Empty, 20 px. Cheia em `game/xp`; vazia com traço `border/strong`; meia é a vazia com metade esquerda cheia.
- **RatingStars:** 5 instâncias de Star expostas, espaço `2xs`, mais o texto do valor (`Label`, `text/secondary`). Propriedades: Valor, Mostrar valor.

### ProgressBar

- **Variantes:** Value = 0 | 25 | 50 | 75 | 100
- **Tokens:** trilho `bg/surface-alt`, preenchimento `primary/default`, raio `radius/full`, altura 6 px, largura flexível.

### GameCover

- **Variantes:** Size = Small (48 × 64) | Medium (96 × 128) | Large (160 × 213), proporção 3:4
- **Tokens:** sem imagem, fundo `bg/surface-alt` com ícone gamepad em `text/secondary`; raio `radius/sm` no Small e `radius/md` nos demais. A arte do jogo entra como preenchimento de imagem na instância.

### GameCard

- **Variantes:** Layout = Horizontal | Vertical
- **Conteúdo:** GameCover, título (`Body/Strong`), meta (`Caption`, ex.: "PC · 18 h"), StatusChip opcional
- **Propriedades:** Título, Meta, Mostrar status
- **Tokens:** sem fundo, borda nem padding, como lista plana ([ADR 0012](../adr/0012-interface-minimalista.md)); espaço `md` entre capa e texto, `xs` entre título e meta, `sm` antes dos selos. Horizontal usa GameCover Small; Vertical usa GameCover Large e largura da capa.

### NavItem, BottomNavigation e SideNavigation

- **NavItem:** Layout = Stacked (celular) | Inline (web); State = Active | Inactive. Ativo em `primary/text`; inativo em `text/secondary`. Propriedades: Rótulo, Ícone.
- **BottomNavigation:** 5 NavItem Stacked (Início, Buscar, Biblioteca, Progresso, Perfil), fundo `bg/surface`, borda superior `border/default`, 393 px.
- **SideNavigation:** Logo Horizontal (108 × 36), 5 NavItem Inline, fundo `bg/surface`, borda direita `border/default`, 240 px. Nas telas Cozy, a instância do Logo usa Theme = Cozy.

### Logo e App Icon

- **Logo:** Theme = Gamer | Cozy; Type = Horizontal | Stacked | Symbol. Vem do brand kit e não troca pelo modo, porque o desenho muda entre os temas (cantos retos e Rajdhani Bold no Gamer; cantos arredondados e Fredoka SemiBold no Cozy). A instância escolhe o Theme da tela.
- **App Icon:** Theme = Gamer | Cozy, 180 px. Fonte dos ícones de iOS, Android, PWA e favicon.
- **Uso:** área de respiro igual à altura do braço do símbolo (20 px na base de 64 px); símbolo mínimo de 24 px.
- **Arquivos:** SVG e PNG em `docs/assets/brand/`.

### TopBar

- **Variantes:** Kind = Main (título grande, trocar tema, notificações e avatar) | Back (voltar, título e mais opções)
- **Propriedades:** Título, Mostrar trocar tema, Mostrar notificações, Mostrar avatar (as três booleanas começam ligadas; telas sem conta, como a de status da 001, desligam notificações e avatar)
- **Trocar tema:** mostra o ícone do tema ativo: lua no Gamer (escuro) e sol no Cozy (claro). No Figma, a visibilidade dos ícones usa as variáveis booleanas `theme/is-dark` e `theme/is-light` da coleção Tema; no código, vem do brilho do tema ativo.
- **Tokens:** fundo `bg/canvas`, título `Heading/H1` no Main e `Heading/H3` no Back, em `text/primary`; ícones de 24 px em `text/primary`; padding `lg`/`md` e espaço `md` entre os itens. Altura 56 px no Main e 48 px no Back.

### Toast

- **Variantes:** Type = XP | Success | Error | Info
- **Conteúdo:** ícone, mensagem e ação opcional ("Desfazer")
- **Tokens:** XP usa `game/xp` + `game/on`; Success, Error e Info usam `bg/surface-alt` com borda `border/default` e ícone em `status/success-text`, `status/danger-text` e `primary/text`. Raio `radius/md`.

### Sheet

- **Conteúdo:** alça, título (`Heading/H3`), botão fechar e área de conteúdo
- **Tokens:** fundo `bg/surface`, raio `radius/lg` só nos cantos superiores, padding `lg`. Na web vira painel lateral ou modal.

## Ajustes de 01/12 (comentários da fase 1)

- **Icon:** novos `sun`, `moon` e `medal`.
- **TopBar:** botão "Trocar tema" com o ícone do tema ativo (lua no Gamer, sol no Cozy, como na prévia do Figma), propriedade Mostrar trocar tema.
- **Toast:** variante XP com a quantidade em destaque (`Numeric/Stat`, propriedade Quantidade).
- **GameCard:** badge opcional da plataforma do zerado (Mostrar plataforma, Plataforma), tinta `success`, ao lado do status no grupo Selos. Só com status Zerado ou 100%.
- **Button:** animação de clique especificada em [motion.md](motion.md).
