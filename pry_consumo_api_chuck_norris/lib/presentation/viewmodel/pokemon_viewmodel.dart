import 'package:flutter/material.dart';
import '../../domain/entities/pokemon.dart';

import '../../domain/usecase/get_pokemons_usecase.dart';

class PokemonViewModel extends ChangeNotifier{
  final GetPokemonsUsecase getPokemonsUsecase;

  PokemonViewModel(this.getPokemonsUsecase);

  //listas
  List<Pokemon> pokemons = [];
  bool loading = false;
  String? errorMessege;

  Future<void> loadPokemons() async {
    loading = true;
    notifyListeners();

    try{
      pokemons = await getPokemonsUsecase();
    }catch(e){
      errorMessege = "error al cargar los datos del pokemon";
    }
    loading = false;
    notifyListeners();

  }

}