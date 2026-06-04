import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon_model.dart';

class PokeApiDataSource {
  final String baseUrl = "https://pokeapi.co/api/v2/pokemon";

  //crear un metodo asincronico fetch
  Future <List<PokemonModel>> fetchPokemons(int limit, int offset) async {
    final url =Uri.parse("$baseUrl?limit=$limit&offset=$offset");
    final resp = await http.get(url);
    if (resp.statusCode != 200) {
      throw Exception("Error al obtener los pokemons: ${resp.statusCode}");
    }
    //decodificación
    //json decode
    //json encode

    final data = json.decode(resp.body);
    final List results = data["results"];

    //itera sobre cada elemento json
    return results.map((e) => PokemonModel.fromJson(e)).toList();

  }

}