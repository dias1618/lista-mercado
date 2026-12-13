# Revisão — IU-004

## Veredito

APROVADO

## Rodada

1 (entrega completa — três blocos + correções pós-auditoria)

## Evidência

- Diff não commitado em `lib/` e `test/` (branch `main` local com alterações de IU-004).
- REQ-004 e IU-004; contrato `.cursor/tecnico/ui/IU-004-ui.md` confrontado por leitura de código (shell, widgets compartilhados, telas do escopo).
- Handoff `IU-004-handoff.md` usado só para lista de arquivos e comandos.

### Conformidade REQ-004 (amostra verificada no diff)

| Regra | Evidência |
|-------|-----------|
| RN-201 design system | `AppTheme` estendido; widgets `EmptyState`, `AppSurfaceCard`, `OrdenacaoChipsBar`, `ListaModeloCard`, `StickyActionBar`, etc. nas telas do escopo. |
| RN-202 web ≥840px | `AppTheme.breakpointLargo` 840; `AppShell` com `AppNavigationPanel` fixo 240dp e `larguraConteudoMax` 640 centralizado. |
| RN-203 drawer estável | `apelidoProvider` hidratado no `main.dart`; `AppNavigationPanel` usa `ref.watch(apelidoProvider)` sem `FutureBuilder`. |
| RN-204 ordenação compra | `OrdenacaoItens.aplicarItensCompra` via `ordenacaoItensProvider` em `compra_sessao_screen.dart`. |
| RN-205 toggle sem loading full-screen | `_toggleComprado` com update otimista local; `CircularProgressIndicator` só em `_carregandoInicial`. |
| RN-206 monetário | `EntradaMonetaria`, `DialogoEntradaMonetaria`, `exibirReais` em compra e histórico. |
| RN-207 agendamentos | Texto em `sobre_screen.dart`; sem item no drawer. |
| RN-208 data/hora histórico | `formatarDataHoraCompra` em lista e detalhe; teste de conclusão com hora em `compra_use_cases_test.dart`. |
| NF-201 sem repositório na UI | Telas usam providers de use case; repositórios só em `dependencias.dart`. |
| NF-205 transação Drift | `transaction()` em `compra_repository_drift.dart` e `modelo_lista_repository_drift.dart`; testes `*_nf205_test.dart` com Drift em memória. |

### Escopo IU

Três blocos da IU implementados; domínio sem Flutter; `ObterModeloListaUseCase` com `execute` único. Limites da IU respeitados.

### Testes

39 testes passando (domínio, apresentação `entrada_monetaria`, integração Drift NF-205). Regras de auditoria técnica (transação) cobertas por testes novos do tester.

## Sensor

PASS

- `flutter test` → 39 passed
- `flutter analyze` → 0 errors, 43 issues `info` (majoritariamente `prefer_initializing_formals`; 1× `depend_on_referenced_packages` em `test/flutter_test_config.dart`). Exit code 1 por `info` apenas — atende NF-202 (sem erros).

## Causa

nenhuma

## Obrigatórios

1. Nenhum

## Sugestões

1. **[MÉDIO]** Concluir revisão visual formal do designer contra IU-004-ui antes do portão final de fechamento da IU (critério ainda aberto na IU; implementação alinhada ao contrato na leitura de código).
2. **[MÉDIO]** `test/flutter_test_config.dart`: declarar `sqlite3` em `dev_dependencies` ou usar API exposta pelo pacote Drift para evitar `depend_on_referenced_packages`.
3. **[MÉDIO]** Persistência da sessão ainda reescreve o agregado a cada toggle (custo O(n)); transação atômica mitiga inconsistência; update incremental permanece melhoria futura (auditoria técnica).
4. **[BAIXO]** Alguns fluxos de confirmação (ex. remover item na compra) ainda usam `AlertDialog` cru em vez do raio/tema dos modais monetários — coerência visual menor.

## Próximo

Encerrar fase técnica da IU; pessoa no portão `AGUARDANDO_TESTE` (validação manual em dispositivo); designer pode assinar revisão visual IU-004-ui em paralelo.