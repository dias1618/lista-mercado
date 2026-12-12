# Revisão — IU-001

## Veredito

ALTERACOES_NECESSARIAS

## Rodada

1

## Evidência

Diff em `lib/` e `test/` (duas entregas: app base/modelos + compra/histórico), REQ-001, IU-001, contrato IU-001-ui. Reexecução local de `flutter test` (22 pass) e `flutter analyze` (4 erros em `compra_repository_drift.dart`). Compilação web falha com `Type 'CompraSessaoItensData' not found`.

## Sensor

FALHOU

`flutter test` — PASS (22). `flutter analyze` — falha: quatro erros no adaptador Drift de compra; demais achados são info.

## Causa

implementação

## Obrigatórios

1. **[ALTO]** `lib/infrastructure/adapter/compra_repository_drift.dart`: métodos `_mapearItemSessao` e `_mapearItemHistorico` referenciam classes inexistentes (`CompraSessaoItensData`, `CompraHistoricoItensData`). O código gerado pelo Drift em `app_database.g.dart` expõe `CompraSessaoIten` e `CompraHistoricoIten`. Com isso o adaptador de sessão/histórico não compila; a suíte unitária passa só com dublê de porta e não cobre esse caminho. Corrigir tipos de linha (e inferência de `List<ItemCompra>` nas linhas ~41 e ~138) até `flutter analyze` concluir sem erros.

## Sugestões

1. **[MÉDIO]** IU-001 pede teste de integração do adaptador Drift (banco em memória/arquivo temporário); hoje só há testes em `test/domain` com fakes.
2. **[MÉDIO]** Contrato web (drawer persistente ≥840px, conteúdo max-width ~600px): `AppShell` usa drawer mobile padrão sem adaptação responsiva.
3. **[BAIXO]** `CompraSessaoScreen` duplica regras de ordenação em vez de reutilizar `OrdenacaoItens` do domínio (modelo já usa o serviço).
4. **[BAIXO]** Revisão visual do contrato IU-001-ui permanece `pendente` (designer).

## Próximo

developer — corrigir adaptador Drift de compra e revalidar sensores da IU.