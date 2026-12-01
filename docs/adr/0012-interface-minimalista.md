# 0012. Interface minimalista

- **Status:** Aceito
- **Data:** 2026-12-01

## Contexto

As telas da fase 1 passavam impressão de poluição: muitos cards com borda, vários destaques coloridos na mesma tela, textos de ajuda fixos e blocos de informação secundária competindo com a ação principal. Um dos objetivos do Buffd é uma interface extremamente minimalista, limpa e intuitiva.

## Decisão

Toda tela segue as diretrizes de minimalismo do [style guide](../design/style-guide.md#minimalismo). Na fase 1 isso significou:

- Listas planas: ActivityItem e GameCard sem borda nem fundo, separados só por espaço.
- Uma ação principal por tela; ações secundárias viram botão ghost (Zerei, Avaliar, Escrever review).
- Gamificação discreta no Início: só XP e ofensiva no topo; fichas ficam em Progresso. A explicação dos badges aparece só no toque longo.
- Página do jogo: descrição em 2 linhas, amigos e parceiros sem cabeçalho de seção, 1 review em destaque, edições e DLCs no menu de mais opções.
- Buscar: um único chip "Filtros" (ou só o filtro ativo); "Em alta" como lista.
- Folhas: sem textos de ajuda fixos; recompensa de XP como uma linha discreta acima do botão; "+ Outra" junto das plataformas.
- Cor de destaque só para a ação principal, a navegação ativa e o progresso.

## Consequências

- Positivas: menos carga cognitiva, hierarquia clara, telas mais rápidas de escanear e implementar.
- Negativas: algumas informações ficam a um toque de distância (fichas, edições, todas as reviews).
- Obrigatório: tela nova passa pelo checklist de minimalismo antes da aprovação no fluxo de design.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Manter os cards com borda e reduzir só o texto | A grade de caixas continuava sendo a maior fonte de ruído visual |
| Esconder a gamificação no Início | A ofensiva é o principal gancho de retorno; ficou, mas discreta |
