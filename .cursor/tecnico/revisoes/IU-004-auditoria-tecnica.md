# Auditoria técnica — IU-004

Revisão holística do repositório (manutenibilidade, desempenho, testes). Sem diff de entrega única; baseline antes do redesign UI.

## Veredito

ALTERACOES_NECESSARIAS

## Rodada

1 (auditoria)

## Evidência

- `flutter test` — 32 testes, todos passando (~3 s).
- `flutter analyze` — **0 erros e 0 warnings**; 43 avisos `info` (41× `prefer_initializing_formals`, 2× `use_build_context_synchronously` em `modelo_detalhe_screen.dart`). Exit code 1 por causa dos `info`.
- Leitura de `lib/` (~79 arquivos Dart), ADR-001, testes em `test/domain/` e adaptadores Drift.
- Correção da IU-001 (tipos Drift em `compra_repository_drift.dart`) confirmada: adaptador compila.

## Sensor

PASS

`flutter test` PASS. `flutter analyze` sem erros de compilação; avisos não impedem build.

## Causa

implementação (persistência e apresentação); cobertura de testes (lacunas planejadas)

## Arquitetura e manutenibilidade

**Pontos sólidos**

- Camadas `domain` / `application` / `infrastructure` / `presentation` alinhadas ao ADR-001.
- Casos de uso com método único `execute`; portas segregadas (`CompraRepository`, `ModeloListaRepository`, `MercadoRepository`, `PreferenciasLocal`).
- Domínio rico nas entidades (`ItemModelo`, `ModeloLista`, `Mercado`, comandos via construtor + `AlertaException`).
- Testes de domínio usam fakes de porta, não reflexão em produção.
- Maioria das telas muta estado via use cases; ordenação de **modelo** reutiliza `OrdenacaoItens`.

**Dívidas**

- `ModeloDetalheScreen._carregar` e `CompraSessaoScreen._carregar` leem `modeloListaRepositoryProvider` / `compraRepositoryProvider` direto, sem use case de leitura (`ObterModeloLista`, `ObterCompraSessaoAtiva` já existe só parcialmente). Viola espírito do ADR (portas só na aplicação) e dificita mock na UI.
- Ordenação de itens de **compra** duplicada em `compra_sessao_screen.dart` (`_itensOrdenados`) em vez de estender `OrdenacaoItens` ou extrair comparador compartilhado.
- Telas grandes (`modelo_detalhe_screen`, `compra_sessao_screen` ~500+ linhas) com padrão repetido carregar/`setState`/SnackBar — candidatas a extrair widgets ou controllers na fase de redesign.
- `AppShell` sem layout responsivo web (drawer fixo, sem rail ≥840px) — já apontado na IU-001; mantém-se para IU-004 (UX).

## Desempenho

- **N+1:** `ModeloListaRepositoryDrift.listar` e `CompraRepositoryDrift.listarHistorico` consultam itens por cabeçalho em loop. Aceitável com poucos registros; escala mal com histórico longo.
- **Reescrita total do agregado:** `salvarSessao` e `ModeloListaRepositoryDrift.salvar` apagam filhos e reinserem tudo. Cada marcação de item na compra dispara delete+cabeçalho+N inserts + novo `obterSessaoAtiva` na tela — custo O(n) por toque e I/O SQLite desnecessário.
- Drift expõe `AppDatabase.inMemory()` mas nenhum teste o usa.

## Testes

| Área | Cobertura |
|------|-----------|
| Modelos, ordenação, compra (use cases principais) | Boa com fakes |
| Mercados (criar/listar/atualizar/excluir) | **Ausente** |
| `AtualizarItemCompra`, adicionar/remover item na compra | **Ausente** (só fluxos indiretos) |
| Adaptadores Drift (SQLite) | **Ausente** — caminho real de persistência não exercido |
| Widget / golden / integração UI | **Ausente** |

Suíte atual (~32 testes) protege regras de negócio centrais, mas **não** valida mapeamento Drift nem regressões de schema/migração.

## Obrigatórios

1. **[ALTO]** `lib/infrastructure/adapter/compra_repository_drift.dart` — `salvarSessao` executa `limparSessao`, insert de cabeçalho e inserts de itens **sem** `transaction()`. Falha ou kill do app no meio da sequência pode deixar a pessoa **sem sessão ativa** após marcar item (operação frequente). Mesmo padrão em `modelo_lista_repository_drift.dart` `salvar` (delete itens + inserts). Envolver cada reescrita em transação Drift atômica ou atualizar linha a linha sem apagar o agregado inteiro.

## Sugestões

1. **[MÉDIO]** Adicionar testes de integração Drift com `AppDatabase.inMemory()` para pelo menos: salvar/obter modelo, sessão ativa, histórico e migração `schemaVersion` 5.
2. **[MÉDIO]** Testes de use case para mercados e para `AtualizarItemCompraUseCase` (mercado/valor/comprado).
3. **[MÉDIO]** Unificar ordenação de `ItemCompra` com o serviço de domínio; eliminar sort duplicado na tela de compra.
4. **[MÉDIO]** Introduzir use cases de leitura (`ObterModeloListaUseCase` já implícito) e fazer telas deixarem de injetar repositórios na apresentação.
5. **[MÉDIO]** Otimizar persistência da sessão: update do item alterado ou batch em transação, em vez de delete+recreate a cada toggle.
6. **[MÉDIO]** `modelo_detalhe_screen.dart` linhas ~70–101: rechecar `mounted` após `await` antes de `showDialog` / `ScaffoldMessenger` (`use_build_context_synchronously`).
7. **[BAIXO]** Consolidar construtores com `prefer_initializing_formals` ou ignorar regra em lote se equipe preferir legibilidade atual.
8. **[BAIXO]** CI local documentado: `flutter analyze` retorna exit 1 com só `info` — definir se pipeline falha ou usa `--no-fatal-infos`.
9. **[BAIXO]** Layout responsivo web conforme contratos anteriores (rail, max-width).

## Próximo

- Priorizar obrigatório (transações Drift) na função **Correções técnica/segurança** da IU-004, em paralelo ou antes do redesign UI pesado.
- Redesign UI pode seguir com architect/designer; incorporar sugestões de apresentação durante a refatoração de telas.
- Após correções: reexecutar `flutter test` e `flutter analyze`; considerar testes Drift como critério de aceite da próxima revisão.