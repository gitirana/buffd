# Seção "Design" das specs

Toda `spec.md` com interface tem esta seção, preenchida depois da aprovação no Figma e antes do `/speckit-plan`.

Depois de rodar `specify init`, cole o bloco abaixo em `.specify/templates/spec-template.md`, logo após a seção de requisitos. Assim toda spec nova já nasce com ela.

```markdown
## Design *(obrigatória para features com interface)*

**Status do design**: [Não iniciado | Em andamento | Aprovado em AAAA-MM-DD]

### Telas

| Tela | Estados | Celular | Web |
| --- | --- | --- | --- |
| [Nome da tela] | Padrão, vazio, carregando, erro | [link do frame] | [link do frame] |

### Componentes do design system

| Componente | Existe? | Observação |
| --- | --- | --- |
| [GameCard] | Sim | |
| [NovoComponente] | Não | Criar em D0 antes da implementação |

### Protótipo

- Fluxo: [link do protótipo começando no primeiro frame]
- Caminho principal: [Tela A] → [Tela B] → [Tela C]

### Decisões de design

- [Decisão e motivo, com link para o comentário ou frame]
```

Os links de frame são copiados no Figma com "Copiar link para a seleção" e têm o formato `https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/?node-id=123-456`.
