# Roadmap

O caminho do projeto até o MVP no ar e o que vem depois. Features do produto estão em [specs/README.md](../specs/README.md); telas em [design/inventario-de-telas.md](design/inventario-de-telas.md).

## Objetivos

1. **Produto:** um MVP no ar, na web e no celular, que resolva o registro rápido de jogos com os diferenciais (gamificação, parceiros da Steam, status automático e plataformas do usuário).
2. **Engenharia:** um processo completo e documentado: pesquisa, requisitos, design system, arquitetura, testes, CI e uso de IA com transparência.
3. **Comunidade:** documentar as decisões enquanto acontecem e apresentar o lançamento aos primeiros jogadores.

Cada etapa abaixo serve pelo menos a um desses objetivos.

## Onde estamos

**Etapa 5, desenvolvimento do MVP.** A spec 001 (fundação) está concluída e a homologação está no ar: a [web](https://gitirana.github.io/buffd/) mostra "Servidor disponível" vindo do Render, com banco no Neon e erros no Sentry. Com o repositório padronizado (#4), o pré-desenvolvimento está fechado e o próximo passo é o M1, começando pela spec 002 (#13).

| Etapa | Objetivo | Status |
| --- | --- | --- |
| 0. Descoberta e requisitos | Produto | Feita |
| 1. Arquitetura e processo | Engenharia | Feita, falta o `specify init` (etapa 4) |
| 2. Fundamentos de design | Produto e engenharia | Feita |
| 3. Design do fluxo principal | Produto | Feita |
| 4. Preparação do desenvolvimento | Produto e engenharia | Feita |
| 5. Desenvolvimento do MVP | Produto | Em andamento: M1, começando pela spec 002 (#13) |
| 6. Lançamento | Produto | Pendente |
| 7. Lançamento público | Comunidade | Pendente |
| 8. Pós-MVP | Produto | Futuro |

## Fim do pré-desenvolvimento

O pré-desenvolvimento termina quando as etapas 2, 3 e 4 estiverem fechadas. Não é preciso desenhar as 71 telas antes de programar: pelo [fluxo de design](design/fluxo-de-design.md), cada feature tem as telas desenhadas entre o `/speckit-clarify` e o `/speckit-plan`. O design anda uma feature à frente do código.

Faltam:

1. ~~Decisões: nome (Buffd) e tipografia por tema~~ — feito.
2. ~~Fundamentos: estilos de texto definitivos e ícones da Tabler~~ — feito.
3. ~~Protótipo do fluxo principal com animações e mapa de navegação~~ — feito.
4. ~~**Spec Kit:** `specify init`, recolocar a constitution e colar a seção "Design" no modelo de spec~~ — feito (#2).
5. ~~**Spec 001 (fundação):** specify, clarify, plan e tasks~~ — feito (#5); código entregue nas sub-issues #6–#11 e #37–#40.
6. ~~**Homologação no ar:** Neon, Render, Sentry, `API_URL` e as validações T074, T082 e T090~~ — feito (#39, #11, #40).
7. ~~**Repositório padronizado:** issue forms, `CODEOWNERS`, `SECURITY.md`, `CODE_OF_CONDUCT.md` e convenção de branches~~ — feito (#4).

## Etapas

### 0. Descoberta e requisitos — feita

| Item | Status |
| --- | --- |
| Pesquisa de concorrentes e fóruns | Feito |
| Requisitos do MVP (RF01–RF52, RNF01–RNF19) e versões futuras | Feito |
| Diferenciais: gamificação, parceiros da Steam, status automático, plataformas do usuário | Feito |

### 1. Arquitetura e processo — feita

| Item | Status |
| --- | --- |
| Constitution 1.1.0, ADRs 0000–0010, C4, modelo de dados e estrutura de pastas | Feito |
| Roteiro de specs 001–014 com prompts | Feito |
| Fluxo de design separado do Spec Kit (D0–D5) | Feito |
| Documentação contínua: decisões, diário e changelog | Feito, segue atualizada |

### 2. Fundamentos de design — feita

| Item | Depende de | Status |
| --- | --- | --- |
| Temas Gamer e Cozy como modos, tintas e contraste AA | — | Feito |
| 16 componentes e 11 padrões, uma página por componente, prévia nos dois temas | — | Feito |
| Nome do app: Buffd | — | Feito |
| Logo do Buffd: brand kit nos dois temas, componentes Logo e App Icon, capa do Figma e SideNavigation | — | Feito |
| Ícone do app, favicon e splash no app Flutter, a partir de `docs/assets/brand/` | App Flutter criado (feito na 001) | Pendente, fora do escopo da 001 |
| Tipografia por tema: Chakra Petch + Inter e Fredoka + Nunito ([ADR 0011](adr/0011-tipografia-e-icones-por-tema.md)) | — | Feito |
| Estilos de texto definitivos, ligados às variáveis `font/*` | — | Feito |
| Ícones da Tabler no lugar dos provisórios | — | Feito |

### 3. Design do fluxo principal — em andamento

| Item | Depende de | Status |
| --- | --- | --- |
| Telas da fase 1 (9 de 71), celular e web, com estados | — | Feito e aprovado |
| Correções dos comentários (troca de tema, tooltip, sugestões, medalhas, favorito, plataforma do zerado, horas opcionais) | — | Feito |
| Protótipo navegável buscar → registrar → XP, com ramos de avaliar e zerar | — | Feito |
| Animações no protótipo (clique, favoritar, XP, zerar com confete) | — | Feito |
| Mapa de navegação do MVP no FigJam | — | Feito |

### 4. Preparação do desenvolvimento — feita

Acompanhada no [GitHub Projects](https://github.com/users/gitirana/projects/2), épico [#1](https://github.com/gitirana/buffd/issues/1).

| Item | Depende de | Status |
| --- | --- | --- |
| Repositório público `gitirana/buffd`, GitHub Projects com marcos, épicos, campos e views | — | Feito |
| Formulários de issue, `CODEOWNERS`, `SECURITY.md`, `CODE_OF_CONDUCT.md`, convenção de branches e `main` com PR obrigatório e histórico linear | — | Feito (#4) |
| `specify init --here --force --integration claude --script ps`, constitution e seção "Design" no modelo | — | Feito (#2) |
| Spec 001 fundação: spec, plano e tarefas | `specify init` | Feito (#5) |
| Spec 001 fundação: monorepo, Serverpod, tokens e componentes no código | Spec 001 planejada | Feito (#6–#10, #37, #38) |
| Componentes do design system no Flutter (Icon e 14 componentes do Figma) com golden tests nos dois temas | Tokens no código | Feito (#8); use cases no Widgetbook no #9 |
| 11 padrões do Figma no Flutter, teste de acessibilidade de todos os widgets e `code-connect.md` completo | Componentes no código | Feito (#38); ajuste do contraste de `text/secondary` sobre `primary/subtle` no Cozy (4,498:1) pendente no Figma |
| Homologação gratuita (Render, Neon, GitHub Pages) com segurança de mercado | Spec 001 | Feito (#39): limite por IP, erro genérico, Dockerfile e Dependabot; Neon (`buffd-homologacao`, papel `buffd_app` sem privilégios), Render (`buffd-api`, Free, auto-deploy após o CI) e `API_URL`; quickstart §6 e §7 validados |
| Monitoramento de erros e logs estruturados | Spec 001 | Feito (#11): Sentry no app e no servidor e log JSON por requisição; projetos `buffd-app` e `buffd-server` com IP não armazenado; erros de teste recebidos (quickstart §8) |
| Textos em pt-BR verificados no CI | Spec 001 | Feito (#37) |
| Classes de tokens do Flutter geradas a partir de `design/tokens/temas.json` | Spec 001 | Feito ([ADR 0015](adr/0015-tokens-e-verificacoes.md)) |
| CI (análise, formatação, testes, cobertura) e deploy da web a cada merge | Spec 001 | Feito (#10); web e catálogo no GitHub Pages |
| Template de PR em `.github/` | Spec 001 | Feito |
| Storybook do design system (Widgetbook) publicado na web | Componentes no código | Feito (#9, #10): publicado em [/buffd/catalogo/](https://gitirana.github.io/buffd/catalogo/) |

### 5. Desenvolvimento do MVP — em andamento

Cada marco segue specify → clarify → design (telas da fase correspondente) → plan → tasks → implement. O design de um marco é feito enquanto o anterior é programado.

| Marco | Specs | Telas | Entrega |
| --- | --- | --- | --- |
| M1. Núcleo | 002 auth e perfil, 003 catálogo, 004 biblioteca e diário | Fases 2, 5 e 6 | Primeira versão usável: criar conta, buscar e registrar jogos |
| M2. Social | 005 reviews e listas, 006 feed, 007 notificações | Fases 3 e 8 | Reviews, listas, seguir e feed |
| M3. Gamificação | 008 gamificação, 009 ligas | Fase 4 | XP, ofensiva, medalhas, metas e ligas |
| M4. Steam | 010 Steam, 011 parceiros, 012 status automático | Fases 7 e 8 | Importação, amigos da Steam, tempo e medalhas automáticos |
| M5. Dados e fechamento | 013 importar e exportar | Fases 9 e 10 | Configurações, CSV, LGPD e polimento |

Ao fim de cada marco: diário e changelog atualizados, e o GIF "Do Figma ao código" no README depois do M1.

### 6. Lançamento — pendente

| Item | Depende de | Status |
| --- | --- | --- |
| Testes com um grupo pequeno de jogadores (beta fechado) | M5 | Pendente |
| Correções do beta e checklist de qualidade (acessibilidade AA, desempenho, cobertura) | Beta | Pendente |
| Web no ar com domínio próprio | Nome do app | Pendente |
| Android e iOS nas lojas, ou em teste aberto | Contas de desenvolvedor | Pendente |
| Link público do Figma (só visualização) | Lançamento | Pendente |

### 7. Lançamento público — pendente

| Item | Depende de | Status |
| --- | --- | --- |
| Resultados e aprendizados do MVP documentados | Lançamento | Pendente |
| Anúncio do lançamento | MVP no ar | Pendente |

### 8. Pós-MVP — futuro

| Item | Depende de | Status |
| --- | --- | --- |
| Sorteador de jogos (spec 014, versão 1.1, primeira prioridade) | MVP | Próxima versão |
| Cronômetro de sessão; com a Steam, o tempo vem sozinho (RF38) | MVP; horas opcionais (RF46) | Futuro |
| Temas personalizáveis: vários temas pré-definidos | MVP; tokens já preparados | Futuro |
| Medalhas do PlayStation e do Xbox/Game Pass | API oficial ou parceria | Em avaliação |
| Fórum por jogo com controle de spoiler (RFF01–RFF09) | MVP; moderação (RNF09) | Futuro |
| Code Connect com rótulo Flutter | Plano Organization do Figma | Futuro |
| Exportar o JSON direto das variáveis do Figma | Spec 001 | Futuro |
