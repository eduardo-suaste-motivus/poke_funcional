import 'package:get_it/get_it.dart';
import 'package:programacion_funcional/pokemons/poke_injection.dart';

final GetIt sl = GetIt.instance;

void initInjection() {
  pokeInjection(sl);
}
