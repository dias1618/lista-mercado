import '../../domain/entity/compra_sessao.dart';
import '../../domain/port/compra_repository.dart';

class ObterCompraSessaoAtivaUseCase {
  ObterCompraSessaoAtivaUseCase({required CompraRepository compraRepository})
      : _compraRepository = compraRepository;

  final CompraRepository _compraRepository;

  Future<CompraSessao?> execute() => _compraRepository.obterSessaoAtiva();
}