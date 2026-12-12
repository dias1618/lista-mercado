# Plano de testes — IU-001

## Mapa

| ID | Tipo | Porquê | Regra coberta | Cenário | Resultado esperado |
|----|------|--------|---------------|---------|--------------------|
| T-01 | Unidade | Catálogo fixo do sistema | RN-005 | Consultar categorias prontas | Contém as dez categorias mínimas do REQ |
| T-02 | Unidade | Catálogo fixo do sistema | RN-005 | Consultar unidades prontas | Contém as oito unidades mínimas do REQ |
| T-03 | Unidade | Quantidade sempre positiva no item | RN-004 | Criar item com quantidade zero | Rejeição (AlertaException) |
| T-04 | Unidade | Quantidade sempre positiva no item | RN-004 | Criar item com quantidade negativa | Rejeição (AlertaException) |
| T-05 | Unidade | Combos fixos | RN-004 / RN-005 | Unidade fora do catálogo | Rejeição na construção do item |
| T-06 | Unidade | Combos fixos | RN-004 / RN-005 | Categoria fora do catálogo | Rejeição na construção do item |
| T-07 | Unidade | Nome do modelo obrigatório | RN-003 | Criar modelo com nome vazio | Rejeição na construção |
| T-08 | Unidade | Apelido persistido localmente | RN-001 | Salvar apelido via use case | Porta PreferenciasLocal recebe valor |
| T-09 | Unidade | Apelido não repetido na lógica | RN-001 | Consultar se onboarding concluído após salvar | `true` quando apelido gravado |
| T-10 | Unidade | CRUD modelos | RN-003 | Criar modelo | Repositório contém novo modelo |
| T-11 | Unidade | CRUD modelos | RN-003 | Renomear modelo existente | Nome atualizado na porta |
| T-12 | Unidade | CRUD modelos | RN-003 | Excluir modelo | Modelo removido da porta |
| T-13 | Unidade | Itens no modelo | RN-004 | Adicionar item válido ao modelo | Item persistido no agregado |
| T-14 | Unidade | Ordenação na tela do modelo | RN-006 | Modo nome | Ordem A–Z por produto |
| T-15 | Unidade | Ordenação na tela do modelo | RN-006 | Modo categoria | Agrupa/ordena por categoria depois nome |
| T-16 | Unidade | Ordenação na tela do modelo | RN-006 | Modo ordem de cadastro | Preserva sequência de inclusão |

## O que não será testado

- Tema verde/branco, drawer, onboarding e rotas (widget/integration) — validação manual no portão; ArchUnit/E2E fora do bloco IU.
- Histórico e compra em andamento (entrega 2).
- Confirmação de exclusão na UI (RN-003) — apresentação; domínio cobre exclusão via use case.
- Adaptador Drift nesta rodada (developer pode acrescentar teste de integração depois).

## Comando

- `flutter test test/domain` — obrigatório entrega 1 (domínio e use cases)

## Sensores opcionais (preencher só se a IU pedir)

| Tema | ID teste / spec | Comando ou tag |
|------|-----------------|----------------|
| — | — | `flutter analyze` na entrega |

## Estado após o tester

BLOQUEADO — `flutter test test/domain` falha por compilação (arquivos `lib/domain/**` e `lib/application/**` ainda não existem). RED inválido até esqueleto mínimo.

## Lacunas

- Developer cria esqueleto em `lib/domain` e `lib/application` conforme imports dos testes; em seguida reexecutar `flutter test test/domain` para confirmar RED comportamental.