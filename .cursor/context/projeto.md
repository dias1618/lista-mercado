# Lista Mercado

## O que é

Aplicativo móvel (Flutter) para montar **modelos** de lista de compras (produto + quantidade com unidade em combo) e registrar **usos** — idas ao mercado em que a pessoa marca o que foi comprando, com data obrigatória e mercado/valor opcionais. Banco de dados totalmente local, sem login.

## Público

Pessoas que fazem compras recorrentes e querem reutilizar listas-modelo e acompanhar histórico.

## Stack

- Backend: nenhum (app standalone)
- Front: Flutter (Android/iOS)
- Mobile: Flutter
- Banco: persistência local (SQLite ou equivalente embarcado — decisão na IU/ADR)

## Monorepo

Raiz do repositório = app Flutter (`lib/`, `test/`, etc.).

## Paleta e UX

- Cores de marca: **verde e branco**
- Menu lateral (drawer): **Listas (modelos)** — página inicial; **Histórico de compras**; **Sobre**; **Configurações** (conteúdo definido depois); **Sair**
- Primeira abertura: pedir **como a pessoa gostaria de ser chamada** (persistir localmente; evoluções futuras)
- Ordenação nas telas de modelo/uso: por **nome**, por **categoria** (categorias prontas do sistema) ou pela **ordem de registro** — escolha do usuário

## Domínio (visão da pessoa)

- **Modelo de lista**: conjunto de itens; cada item = produto desejado + quantidade; unidade escolhida em combo pré-definido
- **Uso / compra**: partir de um modelo; registrar progresso do que foi comprando; data da compra registrada; mercado e valor por item opcionais
- **Categorias**: fornecidas pelo sistema para produtos
- **IU-002**: cadastro de mercados (Configurações) e agendamentos no drawer; lembretes por notificação ainda fora

## Padrões da pessoa

Seguir `~/.cursor/skills/padroes-projeto/` adaptado a app local (domínio rico, casos de uso por ação, portas para persistência). Exceções via ADR local.