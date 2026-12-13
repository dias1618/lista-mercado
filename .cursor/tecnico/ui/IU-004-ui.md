# Contrato visual — IU-004 (redesign holístico)

Auditoria das telas atuais (Flutter, Material 3, paleta verde IU-001) e direção para UI de produto final em todo o app.

## Diagnóstico (estado atual)

| Área | Achado | Impacto |
|------|--------|---------|
| **Tema** (`app_theme.dart`) | Só AppBar, FAB, drawer e scaffold; cards, inputs, chips, tipografia e listas usam defaults do Material | Visual “gerado”, sem identidade nem ritmo |
| **Shell** | AppBar verde em todas as telas; drawer só em `telaPrincipal`; sem destaque da rota ativa; web = mobile esticado | Parece protótipo; navegação pouco orientadora em telas largas |
| **Listas / Histórico / Mercados** | `Card` + `ListTile` cru; vazios com ícone cinza e uma linha | Falta calor, hierarquia e CTA claro (Mercados sem botão no vazio) |
| **Detalhe do modelo** | Chips soltos; vazio só texto; item com swipe + dois ícones redundantes | Poluído e inconsistente com tela de compra |
| **Compra** | Itens mais trabalhados, mas data em `ListTile` solta, sem barra de progresso global | Fluxo principal forte, enquadramento fraco |
| **Histórico detalhe** | Cabeçalho em texto solto; itens genéricos | Leitura “relatório bruto”, não recibo de compra |
| **Configurações** | `SwitchListTile` em sequência; divisores duplicados; sem agrupamento visual | Lista de engenharia, não painel de preferências |
| **Sobre** | Estilos hardcoded fora do tema | Quebra consistência |
| **Onboarding** | Estrutura correta, mas sem marca nem refinamento de campo/botão | Primeira impressão mediana |
| **Diálogos** | Todos `AlertDialog` estreito; formulários longos sem título de seção | Funcional, pouco confortável no toque |
| **Banner compra** | Conteúdo bom; superfície `primaryContainer` plana | Não se distingue como “retomar agora” |

**Veredito de auditoria:** fluxos e rotas já são de produto (shell, drawer, go_router). O gap é **sistema visual compartilhado** — componentes, densidade, estados vazio/carregando/erro e adaptação web — não reestruturar negócio.

## Princípios visuais (design system alvo)

Mantém a marca IU-001 (verde único + neutros + semânticos). Três “cores de marca” no contrato:

| Token | Uso | Hex (referência) |
|-------|-----|------------------|
| **Primário** | FAB, botão principal, checkbox ativo, ênfase em quantidade na compra | `#2E7D32` |
| **Primário escuro** | Títulos fortes, ícones ativos, texto em AppBar | `#1B5E20` |
| **Superfície** | Fundo do app | `#F5FBF7` |
| **Superfície elevada** | Cards, sheets, campos filled | `#FFFFFF` |
| **Container primário** | Banner compra, chips selecionados | `#E8F5E9` |
| **Neutro** | Subtítulos, meta, itens comprados | `#616161` / `#9E9E9E` |
| **Semântico erro** | Excluir, swipe, validação | vermelho Material `error` |

**Tipografia (escala fixa no tema):**

- **Título de tela (AppBar):** 18–20sp, semibold, branco na AppBar.
- **Título de card / produto:** 16–18sp semibold.
- **Corpo / subtítulo de item:** 14sp regular.
- **Meta (data, contagem, categoria):** 12–13sp, neutro.
- **Quantidade em compra:** 20–22sp bold, primário (manter legibilidade no corredor).

**Forma e espaço:**

- Raio de card e campo: **12dp** (modais e bottom sheets: **16dp** topo).
- Padding de página: **16dp** horizontal; seções internas **8dp** entre blocos relacionados.
- Cards: elevação **0** com borda `outlineVariant` 1dp OU sombra muito suave — uma regra só no app.
- Altura mínima de linha tocável: **48dp**; ícones de ação em lista: **40dp** hit area.

**Tom:** minimalista, calmo, “lista de mercado” — sem gradientes, sem ilustrações pesadas; ícones outline Material; vazios com ícone em círculo `primaryContainer` + título + uma frase + um CTA.

## Shell do app (produto final)

### Mobile (largura &lt; 840px)

```
┌─────────────────────────────────────┐
│ ≡  [Título da rota]          [···]? │  ← AppBar verde; ≡ abre drawer em telas raiz
├─────────────────────────────────────┤
│ [Banner compra — só em Listas]      │
│                                     │
│  ┌ conteúdo com scroll ──────────┐  │
│  │ max largura = tela             │  │
│  └───────────────────────────────┘  │
│                              [FAB]  │
├─────────────────────────────────────┤
│ [Barra ação fixa — Compra / Modelo] │  ← SafeArea, botão cheio, sombra leve
└─────────────────────────────────────┘
```

**Drawer:**

```
┌──────────────────┐
│ [ícone carrinho] │
│ Lista Mercado    │  ← marca; linha 2: "Olá, {apelido}"
├──────────────────┤
│ ● Listas         │  ← item selecionado: fundo container + ícone filled
│ ○ Compra… *      │  ← só se sessão ativa
│ ○ Histórico      │
│ ○ Configurações  │
│ ○ Sobre          │
├──────────────────┤
│ Sair             │
└──────────────────┘
```

\* “Compra em andamento” com subtítulo do modelo e progresso `n/total`.

Telas empilhadas (detalhe, compra, mercados): **voltar** na AppBar; sem drawer.

### Web / tablet (≥ 840px)

```
┌────────┬────────────────────────────────────────┐
│ Nav    │  AppBar (mesmo verde, título)          │
│ fixa   ├──────────────────────────────────────┤
│ 240dp  │     ┌──────────────────────────┐     │
│ ou     │     │ conteúdo max ~640px        │     │
│ Rail   │     │ centralizado               │     │
│ 72dp   │     └──────────────────────────┘     │
└────────┴────────────────────────────────────────┘
```

- Mesma árvore de rotas; **não** sidebar espremida no celular.
- Conteúdo de listas centralizado para leitura; FAB vira **botão “Nova lista”** alinhado ao topo do conteúdo em web (FAB reservado ao mobile).

### Componentes de shell compartilhados

- **`EmptyState`:** ícone 48dp em círculo 96dp `primaryContainer`, título 16sp semibold, corpo 14sp neutro, `FilledButton` único.
- **`PageSectionHeader`:** rótulo 12sp caps ou semibold neutro (“Preferências”, “Itens”).
- **`StickyActionBar`:** fundo superfície + divisão superior; um primário + secundário opcional (modelo com compra salva).
- **`ListaModeloCard` / `HistoricoCard`:** título + meta em duas linhas + chevron; sem `ListTile` cru.
- **`SheetFormularioItem`:** em largura &gt; 600 usar bottom sheet ou dialog largo com campos agrupados (produto → quantidade/unidade → categoria).

## Fluxo (ordem da pessoa)

1. **Onboarding** (só primeira vez): apelido → Listas.
2. **Listas:** hub; banner se compra ativa; abrir modelo ou criar lista.
3. **Modelo:** ordenar, itens, iniciar/continuar compra.
4. **Compra:** marcar itens, data, opcionais preço/mercado; concluir → Histórico.
5. **Histórico:** linha do tempo → detalhe leitura.
6. **Configurações** → Mercados, preferências; **Sobre** informativo.
7. **Drawer / nav fixa** em qualquer tela raiz.

## Função na frente

**Listas (modelos)** permanecem o centro do produto; compra e histórico são desdobramentos visuais claros a partir daí.

## Hierarquia global

1. Ação primária da tela (FAB ou barra inferior).
2. Conteúdo da lista ou formulário.
3. Controles secundários (ordenar, editar no menu).
4. Meta e configuração recuada (drawer, switches).

## Ação principal por rota

| Rota | Ação principal |
|------|----------------|
| Onboarding | Continuar |
| Listas | Nova lista |
| Modelo | Adicionar item / Continuar compra |
| Compra | Concluir compra |
| Histórico | (navegação) abrir registro |
| Mercados | Novo mercado |
| Configurações | — (edição inline) |

## Wireframes textuais por tela

### Onboarding

```
        (superfície cheia)
    [logo: ícone carrinho em círculo marca]

      Bem-vindo ao Lista Mercado
      Organize compras e reutilize listas

      ┌─────────────────────────────┐
      │ Como podemos te chamar?      │  ← filled, raio 12
      └─────────────────────────────┘

      [ Continuar — largura total, disabled se vazio ]
```

### Listas

```
[Banner: Compra em andamento | modelo · 3/12 | barra progresso fina | Continuar]

Título seção: "Suas listas" (opcional se houver modelos)

┌─────────────────────────────────┐
│ Semanal                         │
│ 14 itens · atualizado implicit  │
└─────────────────────────────────┘
...

(empty)
  [ícone]  Nenhuma lista ainda
           Crie um modelo para usar no mercado
           [ Nova lista ]
```

### Detalhe do modelo

```
AppBar: nome da lista    [⋮ menu: Renomear, Excluir]

Ordenar: (Nome) (Categoria) (Ordem)   ← segmented ou chips com label "Ordenar"

┌─────────────────────────────────┐
│ Arroz                           │
│ 2 kg · Mercearia          [···] │  ← menu: Editar, Remover (swipe mantém)
└─────────────────────────────────┘

(empty)
  [ícone]  Lista vazia
           Adicione o que você costuma comprar
           [ Adicionar item ]

[Sticky]
  Status: "12 itens prontos para comprar" OU barra compra salva 3/12
  [ Iniciar compra ]  OU  [ Nova compra ] [ Continuar compra ]
```

### Compra em andamento

```
AppBar: nome do modelo    [Cancelar compra → menu ou ícone com confirmação]

┌ Resumo ─────────────────────────┐
│ Data: 13/12/2026  [alterar]      │
│ Progresso ███████░░░  7/12       │
└─────────────────────────────────┘

Ordenar: chips (igual modelo)

┌─────────────────────────────────┐
│ ☐  LEITE          2 L             │  ← linha inteira toggle comprado
│    Laticínios                     │     preço/mercado: linha 3 se prefs
└─────────────────────────────────┘

[FAB mobile: + Produto]  [web: botão texto no topo da lista]

[Sticky: Concluir compra]
```

### Histórico (lista)

```
(empty)
  [ícone]  Nenhuma compra registrada
           Conclua uma compra para vê-la aqui

┌─────────────────────────────────┐
│ Compra semanal                  │
│ 13/12/2026 · 12/12 itens        │
│ Total R$ 245,80                 │
└─────────────────────────────────┘
```

### Histórico (detalhe)

```
┌ Cabeçalho resumo ───────────────┐
│ Compra semanal                  │
│ 13 de dezembro de 2026          │
│ Total R$ 245,80 (se houver)     │
└─────────────────────────────────┘

Lista itens (somente leitura, mesmo card compra mas sem ações)
```

### Configurações

```
Preferências
┌─────────────────────────────────┐
│ Controle por categoria      [○] │
│ …subtítulo uma linha            │
├─────────────────────────────────┤
│ Preço na hora da compra     [○] │
│ …                               │
└─────────────────────────────────┘
  (card agrupado, não switch solto na tela)

Cadastros
┌─────────────────────────────────┐
│ Mercados                    >   │
└─────────────────────────────────┘
```

### Mercados

```
(empty)
  [ícone]  Nenhum mercado
           Cadastre onde você costuma comprar
           [ Novo mercado ]

┌─────────────────────────────────┐
│ Supermercado X                  │
│ Rua …                      [🗑] │
└─────────────────────────────────┘
```

### Sobre

```
[ícone marca]

Lista Mercado
Versão 0.1.0

Texto de proposta (tema bodyLarge, neutro)

(opcional) link estilo texto para política futura — não obrigatório nesta IU
```

## Estados

| Estado | Padrão em todas as telas de lista |
|--------|-----------------------------------|
| **Vazio** | `EmptyState` com copy de produto + CTA quando fizer sentido |
| **Carregando** | `CircularProgressIndicator` central, cor primário; skeleton opcional só em listas longas |
| **Erro** | Snackbar semântico; validação em formulário abaixo do campo |
| **Compra ativa ausente** em `/compra` | EmptyState + “Ir para listas” |

## Mobile

- Drawer e gestos de swipe onde já existem; confirmar ações destrutivas.
- FAB verde apenas quando ação é “adicionar” frequente; barra inferior para concluir/iniciar compra.
- Banner compra: full-bleed com barra de progresso 2–4dp sob o texto.

## Web

- Nav persistente (drawer ou rail); conteúdo ~640px centrado.
- FAB → botão primário no header do conteúdo.
- Diálogos largos (max 480px) centralizados.

## Layout

Moderno, agradável, minimalista e profissional: superfície verde-clara, cards brancos, uma ação verde forte por contexto, tipografia Material 3 coerente, sem poluir linhas de item com ícones duplicados.

## Não fazer

- Nova paleta de marca ou gradientes chamativos.
- Hub de teste, rotas de engenharia ou telas sem nav.
- Duplicar editar/excluir no mesmo row que swipe (escolher swipe **ou** menu overflow).
- `ListTile` + `Card` default sem componente compartilhado após o redesign.
- Sidebar fixa em largura de telefone.
- Login, avatar ou configurações fictícias.

## Revisão

APROVADO

### Bloqueios

Nenhum.

### Sugestões

1. **Mercados em viewport largo:** Listas já usa botão “Nova lista” no topo sem FAB; Mercados ainda exibe FAB com lista preenchida — alinhar ao padrão web do contrato quando houver rodada cosmética.
2. **Detalhe do histórico — registro ausente:** estado “Registro não encontrado” é texto solto; opcional usar `EmptyState` ou mensagem em card para consistência.
3. **Compra no corredor:** manter olho na legibilidade da quantidade (22sp) e no contraste do strikethrough em itens não comprados no detalhe (pessoa já validou bloco 3 no aparelho).

### O que não foi visto

Render neste harness: **Flutter web** não compila (Drift/sqlite3 FFI); **Linux desktop** sem CMake no ambiente. Revisão apoiada em **inspeção de código** das telas do escopo, **validação da pessoa no bloco 3** (detalhe histórico, configurações, mercados, Sobre, banner) e coerência com blocos anteriores já exerciseados no ciclo. Não reexecutei onboarding, compra ao vivo nem janela ≥840px no render.