import '../entities/pokemon.dart';
import '../../data/repository/pokemon_repository_imp.dart';

// define que accion va a realizar la app

class GetPokemonsUsecase {
  //instanciar, comunica la api con la interfaz

  final PokemonRepositoryImpl repositoryImpl;

  GetPokemonsUsecase({required this.repositoryImpl});

  //future
  Future<List<Pokemon>> call(){
    return repositoryImpl.getPokemons(limit: 30, offset: 0);
  }

}