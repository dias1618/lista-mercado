# Handoff — IU-004

## Status

BLOQUEADO

## Rodada

3 (bloco Histórico, configurações e fechamento)

## Arquivos de produção

- `lib/presentation/screens/historico_detalhe_screen.dart`
- `lib/presentation/screens/historico_screen.dart` (total monetário)
- `lib/presentation/screens/configuracoes_screen.dart`
- `lib/presentation/screens/mercados_screen.dart`
- `lib/presentation/screens/sobre_screen.dart`
- `lib/presentation/screens/compra_sessao_screen.dart` (exibição monetária)
- `lib/presentation/screens/modelo_detalhe_screen.dart` (guards após async)
- `lib/presentation/widgets/banner_compra_em_andamento.dart`
- `lib/presentation/util/entrada_monetaria.dart` (`exibirReais`)

## Testes

Nenhum arquivo de teste foi editado.

## Sensor

| Comando | Resultado |
|---------|-----------|
| `flutter test` | PASS |
| `flutter analyze` | PASS |

## Critérios

### Bloco 3 — Histórico, configurações e fechamento

- [x] Detalhe histórico: card resumo, itens leitura estilo compra, RN-206
- [x] Configurações: cards + `PageSectionHeader`
- [x] Mercados: `EmptyState`, cards, diálogos padrão
- [x] Sobre: marca, tema, nota agendamentos (RN-207)
- [x] Banner compra: borda/outline com tokens
- [x] `use_build_context_synchronously`: guards `mounted` revisados em modelo/mercados
- [ ] Revisão visual IU-004-ui (designer) — pendente portão

### IU global (não fechados nesta rodada)

- [ ] REQ-004 RN-201 a RN-208 atendidos nas telas do escopo (revisão reviewer)
- [ ] NF-201 a NF-205
- [ ] IU-004-ui aprovado na revisão visual

## Risco residual

Nenhum.

## Relaxamento

Nenhum.