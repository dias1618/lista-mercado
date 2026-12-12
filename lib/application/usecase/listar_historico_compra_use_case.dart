import '../../domain/entity/compra_sessao.dart';
import '../../domain/port/compra_repository.dart';

class ListarHistoricoCompraUseCase {
  ListarHistoricoCompraUseCase({required CompraRepository compraRepository})
      : _compraRepository = compraRepository;

  final CompraRepository _compraRepository;

  Future<List<CompraHistorico>> execute() => _compraRepository.listarHistorico();
}