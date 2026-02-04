import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:programacion_funcional/pokemons/domain/entities/poke_entity.dart';

import '../../domain/usecases/get_poke_usecase.dart';

part 'pokemon_event.dart';
part 'pokemon_state.dart';

class PokemonBloc extends Bloc<PokemonEvent, PokemonState> {
  final GetPokeUseCase _getPokeUseCase;
  PokemonBloc(this._getPokeUseCase) : super(PokemonInitial()) {
    on<PokemonEvent>((event, emit) {});

    on<GetPokemonsEvent>((event, emit) async {
      emit(PokemonLoading());
      final result = await _getPokeUseCase().run();
      result.match(
        (failure) => emit(PokemonError(failure.message)),
        (pokemons) => emit(PokemonLoaded(pokemons)),
      );
    });
  }
}
