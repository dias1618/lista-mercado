# Lista Mercado

Aplicativo Flutter para criar modelos de lista de compras, registrar idas ao mercado a partir desses modelos e consultar histórico — tudo com dados armazenados apenas no aparelho, sem conta ou login.

## Tecnologias

- **Flutter** — interface Android e iOS
- **Persistência local** — banco embarcado no dispositivo (detalhe na documentação técnica em `.cursor/`)

## Principais dependências

- **flutter_riverpod** — estado e injeção na UI
- **go_router** — rotas de produto
- **drift** / **drift_flutter** — SQLite local
- **shared_preferences** — apelido e onboarding
- **uuid** — identificadores de modelos

## Como colocar no ar

1. Instale o [Flutter SDK](https://docs.flutter.dev/get-started/install) compatível com o projeto.
2. Na raiz do repositório, obtenha dependências: `flutter pub get`
3. Execute em um emulador ou dispositivo: `flutter run`
4. Testes automatizados: `flutter test`

Documentação de requisitos e entregas: `.cursor/requisitos/` e `.cursor/tecnico/unidades-implementacao/`.