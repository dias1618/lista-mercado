# Contrato visual — IU-001

## Fluxo

1. **Primeira abertura:** tela cheia de boas-vindas com campo “Como podemos te chamar?” e botão **Continuar** (desabilitado se vazio). Sem drawer.
2. **Aberturas seguintes:** entra direto em **Listas** com drawer disponível.
3. **Listas:** lista de modelos; FAB ou botão destacado **Nova lista**; toque no modelo abre detalhe.
4. **Detalhe do modelo:** nome do modelo no topo; seletor de ordenação (chip ou menu: Nome, Categoria, Ordem de cadastro); lista de itens; FAB **Adicionar item**; ação **Iniciar compra** no rodapé ou app bar quando houver itens.
5. **Adicionar/editar item:** modal ou página com produto, quantidade, unidade (combo), categoria (combo); salvar e voltar.
6. **Compra em andamento:** título com data editável; lista com checkbox “comprado”; ao expandir ou em linha secundária: mercado e valor (opcionais); ordenação igual ao modelo; **Concluir compra** fixo no rodapé.
7. **Histórico:** lista por data; toque abre detalhe somente leitura.
8. **Drawer:** saudação com apelido no topo; itens na ordem Listas, Histórico de compras, Sobre, Configurações, divisor, Sair (ícone de saída).

## Função na frente

**Listas (modelos)** — criar e reutilizar modelos é o centro; compra e histórico são fluxos a partir daí.

## Hierarquia

- Verde primário em app bar, FAB e botões de ação principal; fundo predominante branco ou verde muito claro (#F5FBF7 sugerido).
- Verde escuro para texto em app bar e ícones ativos; cinza neutro para secundário.
- Apelido no drawer, não competir com título da tela atual.

## Ação principal

- Listas: **Nova lista**
- Detalhe modelo: **Adicionar item** / **Iniciar compra**
- Compra: **Concluir compra**

## Estados

- Vazio Listas: ilustração leve ou ícone carrinho; texto “Nenhuma lista ainda”; CTA **Nova lista**.
- Vazio modelo sem itens: “Adicione itens ao seu modelo”; CTA adicionar.
- Vazio histórico: “Nenhuma compra registrada”; sem botão que simule compra fora do fluxo modelo.
- Carregando: indicador central discreto em verde.
- Erro: banner ou snackbar vermelho semântico; validação de quantidade ≤ 0 ao lado do campo.

## Mobile

- Drawer padrão Material; largura confortável; itens com altura mínima 48dp.
- FAB verde com ícone “+” branco onde aplicável.
- Listas com cards leves (borda sutil ou sombra baixa), cantos 12dp.
- Compra: checkbox grande à esquerda; campos opcionais colapsados ou segunda linha para não poluir.

## Web

- Mesma árvore; drawer persistente em larguras ≥ 840px; conteúdo limitado a max-width ~600px centralizado em telas largas para leitura de lista.

## Layout

Moderno, minimalista, profissional; tipografia sistema (Roboto/Material 3); sem gradientes chamativos; paleta **verde** (#2E7D32 primário, #1B5E20 escuro, #E8F5E9 superfície) e **branco**.

## Não fazer

- Hub de engenharia ou rotas “/test”.
- Configurações com toggles falsos.
- Login ou avatar de conta.
- Mais de uma cor de marca além do verde (semânticos erro/aviso permitidos).

## Revisão

pendente

### Bloqueios

1. Nenhum

### Sugestões

1. Nenhuma

### O que não foi visto

Nada (contrato pré-implementação)