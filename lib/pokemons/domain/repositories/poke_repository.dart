import 'package:programacion_funcional/core/utils/typedefs.dart';
import 'package:programacion_funcional/pokemons/domain/entities/poke_entity.dart';

abstract class PokeRepository {
  FutureResult<List<PokeEntity>> getPokemons();
}