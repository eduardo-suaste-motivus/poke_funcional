import 'package:programacion_funcional/core/utils/typedefs.dart';

import '../../../core/utils/usecase.dart';
import '../entities/poke_entity.dart';
import '../repositories/poke_repository.dart';

class GetPokeUseCase extends UseCaseWithoutParams<List<PokeEntity>> {
  final PokeRepository repository;

  GetPokeUseCase(this.repository);

  @override
  FutureResult<List<PokeEntity>> call() {
    return repository.getPokemons();
  }
}
