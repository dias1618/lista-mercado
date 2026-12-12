# ADR-001 — Flutter, Drift (SQLite) e camadas

## Status

ACEITO

## Contexto

App offline-first, sem backend. Precisa persistência relacional (modelos, itens, usos, histórico) e testes de domínio sem UI.

## Decisão

- **Flutter** estável para Android/iOS.
- **Drift** sobre SQLite para persistência local no adaptador.
- Estrutura `lib/`: `domain/` (entidades, portas), `application/` (use cases), `infrastructure/` (Drift, DAOs), `presentation/` (widgets, rotas, tema verde/branco).
- Estado de UI: **Riverpod** (ou Provider já no ecossystem) somente na apresentação; use cases recebem portas por injeção no composition root (`main`/módulo).

## Consequências

- Ganha: consultas tipadas, migrações Drift, domínio testável com dublê de porta.
- Perde: acoplamento ao ecossistema Drift só em `infrastructure/`.

## Alternativas recusadas

- **Hive/isar só documento** — histórico e ordenação por categoria favorecem SQL.
- **Lógica de negócio em widgets** — viola hexagonal e dificulta testes.

## Referências

- IU-001 / REQ-001