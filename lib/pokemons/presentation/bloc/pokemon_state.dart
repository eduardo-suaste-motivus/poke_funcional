part of 'pokemon_bloc.dart';

sealed class PokemonState {}

final class PokemonInitial extends PokemonState {}
final class PokemonLoading extends PokemonState {}

final class PokemonLoaded extends PokemonState {
  final List<PokeEntity> pokemons;
  PokemonLoaded(this.pokemons);
}

final class PokemonError extends PokemonState {
  final String message;
  PokemonError(this.message);
}
