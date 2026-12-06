# Ficha: Início vazio (celular)

Frame: `006/Inicio/Inicio/Vazio/Mobile` (node 2010:517, arquivo imr1avhPMD5t6eHMZzDX5N, página "006 Social e feed", seção "Início · Gamer"). Cozy: `.../Vazio/Mobile/Cozy` (2130:6263). Uso na spec 002 (T016): Início vazio dentro do shell com BottomNavigation até a spec 006.

## Estados

- Vazio (este frame): sem feed, sem jogo em andamento. Os outros estados da tela (Padrao, Carregando, XpGanho) são da spec 006 e não entram aqui.
- Carregando (referência): Skeleton no lugar dos indicadores e dos blocos; TopBar e BottomNavigation permanecem.
- Erro: não há frame no Figma para o Início.

## Layout (393 x 852)

```
Tela (fundo color/bg/canvas, coluna)
  TopBar (Main, 56)  título "Início", Trocar tema, Notificações, Avatar (Small, sem moldura)
  Corpo (coluna, gap spacing/xl, padding horizontal spacing/lg, vertical spacing/xs)
    Indicadores (linha, gap spacing/sm)
      GameBadge Type=XP, valor "0"
      GameBadge Type=Streak, valor "0 sem."
    EmptyState (padding spacing/xl, gap spacing/md, centralizado)
      Ícone gamepad 32 em círculo 64 (fundo color/primary/subtle, radius/full)
      Título
      Descrição
      Ação: Button Primary Medium com ícone search
    Card "Encontrar amigos" (color/bg/surface, borda color/border/default, radius/lg, padding spacing/lg, gap spacing/sm)
      Título
      Descrição
      Button Secondary Small com ícone users
  BottomNavigation (65, 4 NavItem)
```

## Textos visíveis (chaves sugeridas para app_pt.arb)

| Chave | Texto |
| --- | --- |
| homeTitle | Início |
| homeXpBadge | 0 |
| homeStreakBadge | 0 sem. (valor vindo do servidor; formato "{n} sem.") |
| homeEmptyTitle | Registre seu primeiro jogo |
| homeEmptyDescription | Busque um jogo que você está jogando e registre a primeira sessão. Leva três toques. |
| homeEmptyAction | Buscar jogo |
| homeFindFriendsTitle | Siga quem joga com você |
| homeFindFriendsDescription | Seu feed mostra o que seus amigos jogam, avaliam e zeram. |
| homeFindFriendsAction | Encontrar pessoas |

Rótulos da BottomNavigation (ordem, ícone):

| Chave | Rótulo | Ícone |
| --- | --- | --- |
| navHome | Início | Icon/home (ativo) |
| navSearch | Buscar | Icon/search |
| navLibrary | Biblioteca | Icon/library |
| navProgress | Progresso | Icon/trophy |
| navProfile | Perfil | Icon/user |

Os ícones de Buscar, Biblioteca, Progresso e Perfil foram deduzidos da lista de ícones do design system (a extração só devolve "Ícone" genérico nessas instâncias); conferir no frame se necessário.

## Componentes do design system

Todos existem em `docs/design/code-connect.md`; nenhum ausente.

- TopBar: `AppTopBar.main(title: ...)`, com Trocar tema (Lua no escuro), Notificações (bell) e Avatar Small.
- GameBadge: `GameBadge` Type=XP e Type=Streak.
- EmptyState: `EmptyState(icon: AppIcons.gamepad, title, description, actionLabel, actionIcon: AppIcons.search)`.
- Button: `AppButton` (Primary dentro do EmptyState; Secondary Small com ícone users no card).
- AppBottomNavigation / NavItem (Layout Stacked): item ativo = Início (`currentIndex: 0`).
- Icon: home, search, library, trophy, user, gamepad, users, bell, moon.
- O card "Encontrar amigos" não é componente: é frame solto (surface + borda + dois textos + Button). Compor com tokens; se virar padrão reutilizável, decidir na spec 006.

## Tokens (nomes das variáveis do Figma)

- Cor: color/bg/canvas (fundo da tela), color/bg/surface (card e BottomNavigation), color/border/default (borda do card e borda superior da navegação), color/text/primary, color/text/secondary, color/primary/default (Button primário), color/primary/on (texto do Button primário), color/primary/subtle (círculo do ícone), color/primary/text (item ativo da navegação e texto do Button secundário), color/game/xp, color/game/streak, color/game/on.
- Espaçamento: spacing/2xs 2, spacing/xs 4, spacing/sm 8, spacing/md 12, spacing/lg 16, spacing/xl 24.
- Raio: radius/md (Buttons), radius/lg (card), radius/full (badges, círculo do ícone).
- Tipografia: Heading/H1 (título da TopBar), Heading/H3 (título do EmptyState), Body/Default (descrições), Body/Strong (título do card e Button primário), Label (Button Small e GameBadge), Caption (rótulos da navegação).
- BottomNavigation: padding horizontal spacing/md, vertical spacing/sm; NavItem largura 64, gap spacing/2xs, padding spacing/xs, ícone 24.

## Celular x Web

Não existe frame Web do estado Vazio; só `006/Inicio/Inicio/Padrao/Web` (2011:516, 1440 x 900). Nele, para o Início preenchido:

- SideNavigation (240 de largura) no lugar da BottomNavigation e da TopBar.
- Cabeçalho na área principal: título "Início", GameBadges, Trocar tema, Notificações e Avatar (40).
- Duas colunas (752 e 360): feed à esquerda; sugestões e meta da semana à direita.
- Para o Vazio na web, aplicar o mesmo corpo do celular dentro da área principal com SideNavigation (decisão de implementação, não há frame).

## Gamer x Cozy

Mesma estrutura nos dois temas (frame Cozy com layout idêntico); mudam só os valores dos tokens semânticos. Diferença de largura nos badges Streak e no Button por causa da fonte do tema, sem mudança de layout.
