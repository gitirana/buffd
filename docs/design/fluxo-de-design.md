# Fluxo de design

O design roda num fluxo próprio, separado do Spec Kit, e se conecta a ele em dois pontos: começa depois da spec da feature estar clara e termina antes do `/speckit-plan` (princípio VIII da constitution).

```mermaid
flowchart LR
  S1["/speckit-specify<br/>+ /speckit-clarify"] --> D1
  subgraph Design
    D1[D1 Fluxo] --> D2[D2 Wireframe]
    D2 --> D3[D3 Alta fidelidade]
    D3 --> D4[D4 Estados]
    D4 --> D5[D5 Protótipo]
    D5 --> G{Aprovação}
    G -- ajustes --> D3
  end
  D0[D0 Fundamentos<br/>uma vez] -.-> D3
  G -- aprovado --> S2["Seção Design na spec.md<br/>+ /speckit-plan"]
```

## Etapas

| Etapa | Quando | Entrega | Onde |
| --- | --- | --- | --- |
| D0 Fundamentos | Uma vez, revisado quando a identidade muda | Variáveis, estilos e componentes base | Páginas de Fundamentos e Componentes |
| D1 Fluxo | Por feature | Mapa de navegação da feature | FigJam ou página da spec |
| D2 Wireframe | Por feature | Estrutura das telas em tons de cinza, sem identidade | Página `NNN` da spec |
| D3 Alta fidelidade | Por feature | Telas só com componentes e tokens do design system | Idem |
| D4 Estados | Por feature | Vazio, carregando, erro e sucesso; celular (393 px) e web (1440 px) | Idem |
| D5 Protótipo | Por feature | Fluxo principal navegável | Página Protótipo |

## Como o design é gerado

O design é gerado pelo Claude por meio do servidor MCP do Figma, com direção e revisão minhas:

1. Eu passo a spec da feature e o que quero validar.
2. O Claude lê o design system existente no arquivo e monta a etapa pedida usando só componentes e variáveis já criados.
3. Eu reviso no Figma, comento o que mudar e aprovo ou peço outra rodada.
4. A decisão e o que foi gerado vão para o diário do projeto.

Componente que não existe no design system não é desenhado solto dentro da tela: ele volta para D0, ganha sua página em Componentes e entra no [code-connect.md](code-connect.md), e só então é usado.

## Checklist de aprovação

- [ ] Só usa componentes do design system e variáveis (nenhuma cor ou espaçamento solto)
- [ ] Todos os estados desenhados: vazio, carregando, erro, sucesso
- [ ] Versões celular (393 px) e web (1440 px)
- [ ] Contraste AA em textos e ícones
- [ ] Áreas de toque de no mínimo 44 × 44 px
- [ ] Textos realistas em pt-BR, sem lorem ipsum
- [ ] Frames nomeados no padrão `NNN/Feature/Tela/Estado`
- [ ] Auto-layout em todos os containers
- [ ] Fluxo principal no protótipo

## Ligação com o Spec Kit

Aprovado o design, a `spec.md` da feature recebe a seção "Design" ([modelo](secao-design-spec.md)) e o `/speckit-plan` é executado. O plano técnico lista os widgets do design system que a feature usa e os que precisam ser criados.

Antes da aprovação, toda tela passa pelo [checklist de minimalismo](style-guide.md#minimalismo).
