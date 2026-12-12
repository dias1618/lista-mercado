import '../../domain/entity/compra_sessao.dart';
import '../../domain/port/compra_repository.dart';

class ObterHistoricoCompraUseCase {
  ObterHistoricoCompraUseCase({required CompraRepository compraRepository})
      : _compraRepository = compraRepository;

  final CompraRepository _compraRepository;

  Future<CompraHistorico?> execute(String id) =>
      _compraRepository.obterHistoricoPorId(id);
}