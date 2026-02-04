import 'package:get_it/get_it.dart';
import 'package:programacion_funcional/pokemons/data/datasources/pokemon_datasource.dart';
import 'package:programacion_funcional/pokemons/data/repositories/poke_repository_impl.dart';
import 'package:programacion_funcional/pokemons/domain/repositories/poke_repository.dart';
import 'package:programacion_funcional/pokemons/domain/usecases/get_poke_usecase.dart';

import 'presentation/bloc/pokemon_bloc.dart';

Future<void> pokeInjection(GetIt sl) async {
  sl
  .. registerLazySingleton<PokemonDatasource>(() => PokemonDatasource())
  ..registerLazySingleton<PokeRepository>(() => PokeRepositoryImpl(sl()))
  ..registerLazySingleton<GetPokeUseCase>(() => GetPokeUseCase(sl()),)
  .. registerFactory(() => PokemonBloc(sl()),);
}