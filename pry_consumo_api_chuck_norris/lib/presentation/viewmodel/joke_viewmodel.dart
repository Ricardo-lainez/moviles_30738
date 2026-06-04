import 'package:flutter/material.dart';
import '../../domain/entities/joke.dart';
import '../../domain/usecase/get_jokes_usecase.dart';

class JokeViewModel extends ChangeNotifier {
  final GetJokesUseCase getJokesUseCase;
  
  List<Joke> jokes = [];
  bool isLoading = false;
  String? errorMessage;

  JokeViewModel(this.getJokesUseCase);

  Future<void> loadJokes() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      jokes = await getJokesUseCase();
    } catch (e) {
      errorMessage = "Error al cargar los chistes de Chuck Norris";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
