import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection_container.dart';
import '../bloc/pokemon_bloc.dart';

class PokeScreen extends StatelessWidget {
  const PokeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final bloc = sl.get<PokemonBloc>();
        return bloc..add(GetPokemonsEvent());
      },
      child: const PokeView(),
    );
  }
}

class PokeView extends StatelessWidget {
  const PokeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<PokemonBloc, PokemonState>(
        builder: (context, state) {
          if (state is PokemonLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PokemonError) {
            return Center(child: Text(state.message));
          }

          if (state is PokemonLoaded) {
            return ListView.builder(
              itemCount: state.pokemons.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(state.pokemons[index].name));
              },
            );
          }

          return SizedBox.shrink();
        },
      ),
    );
  }
}
