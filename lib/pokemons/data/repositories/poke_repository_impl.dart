import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:programacion_funcional/core/errors/dio_failure_mapper.dart';

import '../../../core/errors/failure.dart';
import '../../../core/utils/typedefs.dart';
import '../../domain/entities/poke_entity.dart';
import '../../domain/repositories/poke_repository.dart';
import '../datasources/pokemon_datasource.dart';

class PokeRepositoryImpl implements PokeRepository {
  final PokemonDatasource datasource;

  PokeRepositoryImpl(this.datasource);

  @override
  FutureResult<List<PokeEntity>> getPokemons() {
    return TaskEither.tryCatch(() => datasource.getPokemons(), (
      error,
      stackTrace,
    ) {
      if (error is DioException) {
        return mapDioError(error);
      } else {
        return UnexpectedFailure('Unexpected error: $error', error.toString());
      }
    });
  }
}
