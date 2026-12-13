# Estado

## IU

IU-003

## Caminho

completo

## Status

AGUARDANDO_TESTE

## Revisão aceita

REQ-003 aprovado no pedido do chat.

## Próximo papel

pessoa

## Perguntas abertas

Nenhuma

## Último cartão

Feito:
Histórico mostra valor por item (snapshot) e total; conclusão pede total; config nova preferência; migração Drift v5.
Alterado nesta rodada:
CompraHistorico com `precoPorItemHabilitado` e `valorTotalCompra`; switch **Valor total ao concluir** (padrão ligado).
Preciso de você:
Testar concluir compra (com e sem total), histórico lista/detalhe, desligar preferências; reportar ou Seguir.
Próximo:
pessoa
Resto:
Reviewer se desejar após teste.

## Função atual

Valores histórico e total compra

## Funções

- [ ] Valores histórico e total compra

## Processos do ciclo

Nenhum

## Decisões de trabalho já perguntadas

| Decisão | Escolha |
|---------|---------|
| Continuar implementação | Mercados + agendamentos (REQ-002) |

## Commit sugerido

Título:
feat: total da compra e valores fixos no histórico

Descrição:
Snapshot de preço por item e valor total ao concluir; exibição no histórico; preferência valor total (padrão ligado); migração schema 5.