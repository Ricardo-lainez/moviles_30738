import '../entities/joke.dart';
import '../../data/repository/joke_repository_impl.dart';

class GetJokesUseCase {
  final JokeRepositoryImpl repository;

  GetJokesUseCase(this.repository);

  Future<List<Joke>> call() {
    return repository.getJokes();
  }
}
