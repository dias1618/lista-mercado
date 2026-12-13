# Plano de testes — IU-004

## Mapa

| ID | Tipo | Porquê | Regra coberta | Cenário | Resultado esperado |
|----|------|--------|---------------|---------|--------------------|
| T-NF205-01 | Integração Drift inMemory | Sem transação, `limparSessao` commita antes dos inserts; falha no meio apaga a sessão anterior | NF-205 | Sessão com 3 itens gravada; nova gravação com 3 itens falha no 2º insert | `obterSessaoAtiva` devolve a sessão original intacta |
| T-NF205-02 | Integração Drift inMemory | Mesmo padrão delete+insert no modelo | NF-205 | Modelo com 2 itens; nova gravação com 3 itens falha no 2º insert | `obterPorId` devolve os 2 itens originais |
| T-NF205-03 | Integração Drift inMemory | Regressão do caminho feliz da persistência real | NF-205 (caminho feliz) | `salvarSessao` com itens; leitura via use case | Sessão ativa espelha o que foi salvo |
| T-NF205-04 | Integração Drift inMemory | Regressão salvar/obter modelo | NF-205 (caminho feliz) | `salvar` modelo com itens; `obterPorId` | Modelo e itens consistentes |

## O que não será testado

- `ObterModeloListaUseCase` — citado na função «Fluxos lista, modelo e compra», não na preparação RED atual; classe ainda não existe em `lib/`.
- Migração `schemaVersion` 5, histórico Drift e N+1 — sugestão MÉDIO da auditoria; fora da preparação NF-205.
- Widget / E2E.

## Comando

- `cd /home/dias1618/Projetos/lista_mercado && flutter test` — unit + integração; banco inMemory isolado.

## Sensores opcionais (preencher só se a IU pedir)

| Tema | ID teste / spec | Comando ou tag |
|------|-----------------|----------------|
| — | — | — |

## Estado após o tester

RED — T-NF205-01 e T-NF205-02 falham: produção não envolve reescrita em `transaction()`; falha no meio deixa agregado inconsistente ou sem sessão anterior.

## Lacunas

- Nenhuma para esta rodada preparatória.