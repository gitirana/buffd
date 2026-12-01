# Seção "Design" das specs

Toda `spec.md` com interface tem esta seção, preenchida depois da aprovação no Figma e antes do `/speckit-plan`.

O bloco abaixo está em `.specify/templates/overrides/spec-template.md`, logo após a seção de requisitos, e toda spec criada pelo `/speckit-specify` já nasce com ela. O override tem prioridade sobre o modelo padrão do Spec Kit e não é sobrescrito quando o Spec Kit é atualizado. Ao mudar o bloco, mude os dois arquivos.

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
