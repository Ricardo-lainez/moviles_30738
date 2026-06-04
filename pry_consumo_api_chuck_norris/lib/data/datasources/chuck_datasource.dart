import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/joke_model.dart';

class ChuckDataSource {
  final String baseUrl = "https://api.chucknorris.io/jokes/search?query=all";

  Future<List<JokeModel>> fetchJokes() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['result'];
      return results.map((json) => JokeModel.fromJson(json)).toList();
    } else {
      throw Exception("Error al cargar los chistes de Chuck Norris");
    }
  }
}
