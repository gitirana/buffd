# 0006. Gamificação calculada no servidor

- **Status:** Aceito
- **Data:** 2026-11-30

## Contexto

XP, ofensiva, ligas, conquistas e fichas têm valor para o usuário e são alvo natural de abuso. O app funciona offline e pode reenviar ações. A tabela de XP precisa ser ajustada sem lançar versão nova do app.

## Decisão

Toda recompensa é calculada no servidor a partir de eventos de domínio (`SessionLogged`, `ReviewPublished`, `GameCompleted`...). Cada ganho vira um registro imutável em `xp_events` com chave de idempotência. Os valores e limites de XP ficam em configuração no banco.

## Consequências

- Positivas: impossível ganhar XP alterando o app; reenvios offline não duplicam recompensas; estorno simples quando um conteúdo é removido; histórico auditável.
- Negativas: o app depende do servidor para mostrar o XP atualizado (mitigado com atualização otimista na tela, confirmada pela resposta).
- Obrigatório: testes de propriedade para idempotência e limites diários; ofensiva e ligas calculadas no fuso horário do usuário.

## Alternativas consideradas

| Alternativa | Por que não |
| --- | --- |
| Cálculo no app | Fácil de burlar e inconsistente entre dispositivos |
| Contador simples no perfil | Sem auditoria e sem estorno |
