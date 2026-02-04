import 'package:dio/dio.dart';

import '../../domain/entities/poke_entity.dart';

class PokemonDatasource {
  final _dio = Dio();

  Future<List<PokeEntity>> getPokemons() async {
    final response =
        await _dio.get('https://pokeapi.co/api/v2/pokemon?limit=20');

    return (response.data['results'] as List)
        .map((poke) => PokeEntity.fromJson(poke))
        .toList();
  }
}