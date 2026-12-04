# Changelog

Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/). Versionamento [SemVer](https://semver.org/lang/pt-BR/).

## [Não lançado]

### Adicionado

- Design das fases 5 (perfil e social) e 9 (configurações e dados) no Figma, e versões Gamer e Cozy, em celular e web, de todas as telas das fases 1, 5, 6 e 9
- Padrões do design system no Flutter, com golden nos dois temas e use cases no Widgetbook: AppCheckbox, SocialButton, PageIndicator, AppSwitch, ListRow, AppTabs, StatItem, UserRow, FavoriteSlot, Callout, FileDropZone e SelectField
- Variante `danger` do `AppButton` para ações destrutivas e 14 ícones novos da Tabler (upload, download, file-text, logout, ban, flag, trash, key, lock, palette, chevron-down, user-plus, info-circle e alert-triangle)
- Design da fase 6 (entrada no app) no Figma: Splash, Boas-vindas, Entrar, Criar conta, Recuperar senha e Configuração inicial em celular e web, conferidas nos temas Gamer e Cozy, e os padrões Checkbox, SocialButton e PageIndicator
- Formulários de issue para feature, bug, chore e design (issue em branco desligada), `CODEOWNERS`, `SECURITY.md` com relato privado de vulnerabilidades ativo e `CODE_OF_CONDUCT.md` (Contributor Covenant 2.1)
- `CONTRIBUTING.md` com a convenção de branches (`NNN-nome` para specs, `tipo/numero-descricao` para tarefas) e as regras da `main`
- Homologação no ar: servidor `buffd-api` no Render (plano Free, auto-deploy depois do CI), banco no Neon com o papel `buffd_app` sem privilégios e TLS obrigatório, projetos `buffd-app` e `buffd-server` no Sentry sem armazenar IP, e a web publicada apontando para o Render pela variável `API_URL`
- ADRs 0013 (homologação gratuita com Render, Neon e GitHub Pages), 0014 (Sentry e logs JSON) e 0015 (tokens gerados e verificações próprias no CI)
- README com o passo a passo para rodar app, servidor, catálogo e testes, a tabela de ambientes e os links da web e do catálogo publicados; `config/passwords.example.yaml` como modelo das senhas locais
- Proteção da `main` com os checks obrigatórios `analyze`, `format`, `tokens`, `test-app`, `test-server` e `coverage`, valendo também para administradores
- Limite de 60 requisições por minuto por IP em todos os endpoints do servidor (`RATE_LIMIT_PER_MINUTE`), com o IP do primeiro valor de `X-Forwarded-For` e recusa 429
- Homologação: `Dockerfile` do servidor no modo `staging` com a porta `PORT` do Render, migrações na subida e usuário sem privilégios; `config/staging.yaml` para o Neon com TLS obrigatório, Redis, Insights e servidor web desligados e sem senhas
- Dependabot semanal para `pub` (workspace e pacotes) e GitHub Actions
- Monitoramento de erros com Sentry no app (`lib/core/errors/`) e no servidor (`lib/src/core/monitoring/`): desligado sem `SENTRY_DSN`, ambiente `staging`, release e erro de teste com `SENTRY_TEST_ERROR`, removendo antes do envio os cabeçalhos `Authorization` e `Cookie`, o corpo e a query da requisição, o IP e o e-mail, e as chaves com `password`, `token`, `secret` ou `email`
- Log JSON no stdout do servidor para cada requisição (nível, horário, endpoint sem query, duração, status e id da requisição) e para cada erro (só o tipo do erro, sem a mensagem)
- Verificação de textos em pt-BR: teste de que o app abre em `pt_BR` com os textos do `app_pt.arb`, `flutter gen-l10n` no job `analyze` do CI falhando com arquivos gerados desatualizados ou mensagem não traduzida, descrição obrigatória em toda chave e regra de chave sem uso no verificador de convenções
- CI no GitHub Actions (`ci.yml`) com os jobs `analyze`, `format`, `tokens`, `test-app`, `golden`, `test-server` (Postgres em container) e `coverage` (domínio do app e do servidor ≥ 80%), actions fixadas por SHA e sem segredos; badge de status no README
- Publicação a cada merge verde na `main` (`deploy.yml`): web em `/buffd/` e catálogo em `/buffd/catalogo/` no GitHub Pages via OIDC, e `app-release.apk` como artefato por 30 dias
- App Flutter com ponto de entrada, `ProviderScope`, `go_router`, localização `pt_BR` e tema Gamer ou Cozy pela preferência salva ou pelo brilho do sistema
- Tela de status do servidor (`features/health`) com os estados Verificando, Disponível, Indisponível ("Tentar de novo") e Versão incompatível ("Recarregar", que recarrega a página na web), com TopBar e troca de tema
- Os 11 padrões do Figma no Flutter (`lib/core/design_system/patterns/`): SectionHeader, AchievementBadge, NowPlayingCard, ActivityItem, EmptyState, Skeleton, AppFilterChip, SelectionRow, AppStepper, AppTooltip e FavoriteToggle, com golden nos dois temas e use cases no Widgetbook
- Teste de acessibilidade de todos os componentes e padrões: rótulo em todo elemento tocável, área de toque de 48 px, texto em 200%, animações reduzidas e contraste AA dos pares de tokens de texto
- Catálogo do design system no Widgetbook (`packages/buffd_flutter/widgetbook/`): use cases de todos os componentes com o link do Figma, troca entre Gamer e Cozy, escala de texto e página de fundamentos (cores e tintas, tipografia, raios, espaçamento e ícones) gerada dos tokens
- Componentes do design system no Flutter com golden tests nos temas Gamer e Cozy: TextField, StatusChip, GameBadge, Star e RatingStars, ProgressBar, GameCover, GameCard, NavItem, BottomNavigation, SideNavigation, Toast e Sheet, além de Icon, Button, Avatar e TopBar
- Spec 001 (fundação) com plano, pesquisa, modelo de dados, contratos, quickstart e 90 tarefas ligadas às issues; homologação gratuita com Render, Neon e GitHub Pages
- Tela de status do servidor no Figma (4 estados, celular e web, Gamer e Cozy); TopBar com "Mostrar notificações", "Mostrar avatar" e ícone de tema por modo
- Logo do Buffd: componentes Logo (Gamer e Cozy; horizontal, empilhado e símbolo) e App Icon no Figma, logo na capa e no SideNavigation, arquivos SVG e PNG em `docs/assets/brand/` e logo no README
- Interface minimalista nas telas da fase 1 e checklist de minimalismo no style guide (ADR 0012)
- Seção "Design" no modelo de spec, como override em `.specify/templates/overrides/spec-template.md`
- Padrão de commits `[nome-da-feature][id-da-tarefa]: descrição em inglês`, substituindo os commits convencionais
- Spec Kit 1.4 com a integração do Claude Code: skills `/speckit-*`, scripts PowerShell e templates; `/speckit-issue` passa a ser uma skill versionada em `.claude/skills/`
- Página de entrega no Figma com as seções Gamer e Cozy: fluxo animado, todas as telas da fase 1 e animações dos componentes em cada tema
- Repositório gitirana/buffd e GitHub Projects com marcos, épicos por spec, campos, labels e views; temas renomeados para Gamer e Cozy
- Nome Buffd; tipografia por tema com variáveis `font/*` (ADR 0011); ícones da Tabler Icons; protótipo do fluxo principal com animações; mapa de navegação do MVP no FigJam
- Roadmap por etapas e objetivos, com marcos do MVP
- Medalhas no NowPlayingCard como um selo com a quantidade (AchievementBadge Kind=Total), com XP por medalha nova sincronizada, e pesquisa das fontes de conquistas (Steam no MVP; PlayStation e Xbox em avaliação)
- GameCard com o selo da plataforma ao lado do status, só para Zerado e 100%
- Correções dos comentários da fase 1 no Figma: padrões Tooltip, FavoriteToggle e AchievementBadge; troca de tema na TopBar; XP em destaque no Toast; plataforma do zerado no GameCard; sugestões no Início web; horas opcionais e "+ Adicionar plataforma" no registro rápido
- Requisitos RF46–RF52, cronômetro de sessão nas versões futuras e `docs/design/motion.md`
- Página Padrões no Figma e telas da fase 1 em celular e web, com estados (Início, Buscar, Filtros, Página do jogo e folhas do diário)
- Requisitos RF42–RF45: plataformas do usuário no perfil, plataforma em cada registro e sorteio/sugestões filtrados pelas plataformas que o usuário possui
- Figma migrado para assento Full: temas Gamer e Cozy como modos da coleção Tema, uma página por componente com prévia nos dois temas, Capa, Leia-me e Changelog ([ADR 0010](docs/adr/0010-figma-temas-como-modos.md))
- Componentes Star, RatingStars, ProgressBar, GameCover, GameCard, NavItem, BottomNavigation, SideNavigation, TopBar, Toast e Sheet; StatusChip no estilo tinta
- Roadmap: documentação do design system e do style guide num Storybook
- Tokens de tinta (`tint/*`) nos dois temas e StatusChip no estilo tinta (especificado; aplicação no Figma pendente)
- Componentes no Figma: Icon (24), Button, TextField, StatusChip, GameBadge e Avatar; especificação de todos os componentes em `docs/design/componentes.md`
- Inventário das 71 telas do MVP com ordem de criação
- Requisitos de versões futuras: fórum por jogo com controle de spoiler
- Temas Gamer e Cozy: variáveis no Figma, style guide e `docs/design/tokens/temas.json`
- Style guide com ajustes de contraste AA
- Constitution 1.1.0 com os princípios de design antes do plano, fonte única de tokens e documentação contínua
- ADR 0009, design system, fluxo de design, seção "Design" para specs e vínculo Figma ↔ código
- Diário do projeto e roadmap
- Base do Figma: estrutura de páginas, estilos de texto e de elevação
- Requisitos do MVP, constitution do Spec Kit e roteiro de specs
- ADRs 0001 a 0008
- Diagramas C4, modelo de dados e estrutura de pastas por feature

### Alterado

- A `main` passa a exigir PR e histórico linear, também para administradores; o repositório aceita só merge com squash, com o título do PR como mensagem, e apaga a branch depois do merge
- Área de toque mínima de 48 px no Button, no TextField, na ação do Toast e nos ícones e avatar da TopBar, sem mudar o desenho; a TopBar mantém 56 e 48 px de altura e ganhou `avatarLabel`
- Rótulo do Button reduz com reticências quando falta espaço, em vez de estourar a linha
- Modelo de PR movido para `.github/pull_request_template.md`, onde o GitHub o aplica; README sem links quebrados, com as telas de Início e a página de cores do catálogo no lugar dos GIFs que entram depois do M1

### Corrigido

- `Dockerfile` do servidor roda o executável com o nome gerado pelo `dart build cli` (`bin/main`); renomeado, ele não achava o próprio snapshot no Linux e o container saía com status 255
