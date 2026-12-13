import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../application/usecase/adicionar_item_compra_use_case.dart';
import '../../application/usecase/adicionar_item_modelo_use_case.dart';
import '../../application/usecase/atualizar_item_modelo_use_case.dart';
import '../../application/usecase/remover_item_modelo_use_case.dart';
import '../../application/usecase/remover_item_compra_use_case.dart';
import '../../application/usecase/atualizar_mercado_use_case.dart';
import '../../application/usecase/criar_mercado_use_case.dart';
import '../../application/usecase/excluir_mercado_use_case.dart';
import '../../application/usecase/listar_mercados_use_case.dart';
import '../../application/usecase/atualizar_data_compra_use_case.dart';
import '../../application/usecase/atualizar_item_compra_use_case.dart';
import '../../application/usecase/cancelar_compra_use_case.dart';
import '../../application/usecase/concluir_compra_use_case.dart';
import '../../application/usecase/iniciar_compra_use_case.dart';
import '../../application/usecase/obter_compra_sessao_ativa_use_case.dart';
import '../../application/usecase/listar_historico_compra_use_case.dart';
import '../../application/usecase/obter_historico_compra_use_case.dart';
import '../../application/usecase/criar_modelo_lista_use_case.dart';
import '../../application/usecase/excluir_modelo_lista_use_case.dart';
import '../../application/usecase/listar_modelos_lista_use_case.dart';
import '../../application/usecase/obter_modelo_lista_use_case.dart';
import '../../application/usecase/renomear_modelo_lista_use_case.dart';
import '../../application/usecase/salvar_apelido_use_case.dart';
import '../../domain/entity/compra_sessao.dart';
import '../../domain/catalogo/catalogo_mensagens.dart';
import '../../domain/catalogo/catalogo_sistema.dart';
import '../../domain/port/compra_repository.dart';
import '../../domain/port/mercado_repository.dart';
import '../../domain/port/modelo_lista_repository.dart';
import '../../domain/port/preferencias_local.dart';
import '../../domain/service/ordenacao_itens.dart';
import '../../domain/value/ordenacao_itens_modo.dart';
import '../../infrastructure/adapter/compra_repository_drift.dart';
import '../../infrastructure/adapter/mercado_repository_drift.dart';
import '../../infrastructure/adapter/modelo_lista_repository_drift.dart';
import '../../infrastructure/adapter/preferencias_local_shared_prefs.dart';
import '../../infrastructure/persistence/app_database.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('SharedPreferences não injetado'),
);

final catalogoMensagensProvider =
    Provider<CatalogoMensagens>((ref) => CatalogoMensagens());

final catalogoSistemaProvider =
    Provider<CatalogoSistema>((ref) => CatalogoSistema());

final ordenacaoItensProvider =
    Provider<OrdenacaoItens>((ref) => OrdenacaoItens());

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final preferenciasLocalProvider = Provider<PreferenciasLocal>((ref) {
  return PreferenciasLocalSharedPrefs(ref.watch(sharedPreferencesProvider));
});

final modeloListaRepositoryProvider = Provider<ModeloListaRepository>((ref) {
  return ModeloListaRepositoryDrift(
    appDatabase: ref.watch(appDatabaseProvider),
  );
});

final compraRepositoryProvider = Provider<CompraRepository>((ref) {
  return CompraRepositoryDrift(
    appDatabase: ref.watch(appDatabaseProvider),
  );
});

final salvarApelidoUseCaseProvider = Provider<SalvarApelidoUseCase>((ref) {
  return SalvarApelidoUseCase(
    catalogoMensagens: ref.watch(catalogoMensagensProvider),
    preferenciasLocal: ref.watch(preferenciasLocalProvider),
  );
});

final criarModeloListaUseCaseProvider = Provider<CriarModeloListaUseCase>((ref) {
  return CriarModeloListaUseCase(
    catalogoMensagens: ref.watch(catalogoMensagensProvider),
    modeloListaRepository: ref.watch(modeloListaRepositoryProvider),
  );
});

final listarModelosListaUseCaseProvider =
    Provider<ListarModelosListaUseCase>((ref) {
  return ListarModelosListaUseCase(
    modeloListaRepository: ref.watch(modeloListaRepositoryProvider),
  );
});

final obterModeloListaUseCaseProvider = Provider<ObterModeloListaUseCase>((ref) {
  return ObterModeloListaUseCase(
    modeloListaRepository: ref.watch(modeloListaRepositoryProvider),
  );
});

final renomearModeloListaUseCaseProvider =
    Provider<RenomearModeloListaUseCase>((ref) {
  return RenomearModeloListaUseCase(
    catalogoMensagens: ref.watch(catalogoMensagensProvider),
    modeloListaRepository: ref.watch(modeloListaRepositoryProvider),
  );
});

final excluirModeloListaUseCaseProvider =
    Provider<ExcluirModeloListaUseCase>((ref) {
  return ExcluirModeloListaUseCase(
    modeloListaRepository: ref.watch(modeloListaRepositoryProvider),
  );
});

final adicionarItemModeloUseCaseProvider =
    Provider<AdicionarItemModeloUseCase>((ref) {
  return AdicionarItemModeloUseCase(
    catalogoMensagens: ref.watch(catalogoMensagensProvider),
    catalogoSistema: ref.watch(catalogoSistemaProvider),
    modeloListaRepository: ref.watch(modeloListaRepositoryProvider),
  );
});

final atualizarItemModeloUseCaseProvider =
    Provider<AtualizarItemModeloUseCase>((ref) {
  return AtualizarItemModeloUseCase(
    catalogoMensagens: ref.watch(catalogoMensagensProvider),
    catalogoSistema: ref.watch(catalogoSistemaProvider),
    modeloListaRepository: ref.watch(modeloListaRepositoryProvider),
  );
});

final removerItemModeloUseCaseProvider =
    Provider<RemoverItemModeloUseCase>((ref) {
  return RemoverItemModeloUseCase(
    catalogoMensagens: ref.watch(catalogoMensagensProvider),
    modeloListaRepository: ref.watch(modeloListaRepositoryProvider),
  );
});

final iniciarCompraUseCaseProvider = Provider<IniciarCompraUseCase>((ref) {
  return IniciarCompraUseCase(
    catalogoMensagens: ref.watch(catalogoMensagensProvider),
    modeloListaRepository: ref.watch(modeloListaRepositoryProvider),
    compraRepository: ref.watch(compraRepositoryProvider),
  );
});

final obterCompraSessaoAtivaUseCaseProvider =
    Provider<ObterCompraSessaoAtivaUseCase>((ref) {
  return ObterCompraSessaoAtivaUseCase(
    compraRepository: ref.watch(compraRepositoryProvider),
  );
});

final cancelarCompraUseCaseProvider = Provider<CancelarCompraUseCase>((ref) {
  return CancelarCompraUseCase(
    compraRepository: ref.watch(compraRepositoryProvider),
  );
});

final compraSessaoAtivaVersaoProvider = StateProvider<int>((ref) => 0);

final compraSessaoAtivaProvider = FutureProvider<CompraSessao?>((ref) async {
  ref.watch(compraSessaoAtivaVersaoProvider);
  return ref.read(obterCompraSessaoAtivaUseCaseProvider).execute();
});

void notificarCompraSessaoAlterada(WidgetRef ref) {
  ref.read(compraSessaoAtivaVersaoProvider.notifier).state++;
}

final atualizarDataCompraUseCaseProvider =
    Provider<AtualizarDataCompraUseCase>((ref) {
  return AtualizarDataCompraUseCase(
    compraRepository: ref.watch(compraRepositoryProvider),
  );
});

final atualizarItemCompraUseCaseProvider =
    Provider<AtualizarItemCompraUseCase>((ref) {
  return AtualizarItemCompraUseCase(
    compraRepository: ref.watch(compraRepositoryProvider),
  );
});

final adicionarItemCompraUseCaseProvider =
    Provider<AdicionarItemCompraUseCase>((ref) {
  return AdicionarItemCompraUseCase(
    catalogoMensagens: ref.watch(catalogoMensagensProvider),
    catalogoSistema: ref.watch(catalogoSistemaProvider),
    compraRepository: ref.watch(compraRepositoryProvider),
  );
});

final removerItemCompraUseCaseProvider =
    Provider<RemoverItemCompraUseCase>((ref) {
  return RemoverItemCompraUseCase(
    compraRepository: ref.watch(compraRepositoryProvider),
  );
});

final concluirCompraUseCaseProvider = Provider<ConcluirCompraUseCase>((ref) {
  return ConcluirCompraUseCase(
    compraRepository: ref.watch(compraRepositoryProvider),
  );
});

final listarHistoricoCompraUseCaseProvider =
    Provider<ListarHistoricoCompraUseCase>((ref) {
  return ListarHistoricoCompraUseCase(
    compraRepository: ref.watch(compraRepositoryProvider),
  );
});

final obterHistoricoCompraUseCaseProvider =
    Provider<ObterHistoricoCompraUseCase>((ref) {
  return ObterHistoricoCompraUseCase(
    compraRepository: ref.watch(compraRepositoryProvider),
  );
});

final mercadoRepositoryProvider = Provider<MercadoRepository>((ref) {
  return MercadoRepositoryDrift(appDatabase: ref.watch(appDatabaseProvider));
});

final criarMercadoUseCaseProvider = Provider<CriarMercadoUseCase>((ref) {
  return CriarMercadoUseCase(
    catalogoMensagens: ref.watch(catalogoMensagensProvider),
    mercadoRepository: ref.watch(mercadoRepositoryProvider),
  );
});

final listarMercadosUseCaseProvider = Provider<ListarMercadosUseCase>((ref) {
  return ListarMercadosUseCase(
    mercadoRepository: ref.watch(mercadoRepositoryProvider),
  );
});

final atualizarMercadoUseCaseProvider = Provider<AtualizarMercadoUseCase>((ref) {
  return AtualizarMercadoUseCase(
    catalogoMensagens: ref.watch(catalogoMensagensProvider),
    mercadoRepository: ref.watch(mercadoRepositoryProvider),
  );
});

final excluirMercadoUseCaseProvider = Provider<ExcluirMercadoUseCase>((ref) {
  return ExcluirMercadoUseCase(
    mercadoRepository: ref.watch(mercadoRepositoryProvider),
  );
});

final ordenacaoModoProvider =
    StateProvider<OrdenacaoItensModo>((ref) => OrdenacaoItensModo.ordemCadastro);

final onboardingConcluidoProvider = StateProvider<bool>((ref) => false);

/// Apelido carregado no composition root; atualizado ao salvar no onboarding.
final apelidoProvider = StateProvider<String?>((ref) => null);