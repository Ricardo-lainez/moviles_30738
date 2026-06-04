import '../../domain/entities/pokemon.dart';
import '../datasources/pokeapi_datasource.dart';

class PokemonRepositoryImpl{
  final PokeApiDataSource pokeApiDataSource;
  PokemonRepositoryImpl(this.pokeApiDataSource);
  Future<List<Pokemon>> getPokemons({int limit=30, int offset=0}) async{
    return pokeApiDataSource.fetchPokemons(limit, offset);
  }
}