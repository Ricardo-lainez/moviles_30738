import '../../domain/entities/joke.dart';
import '../datasources/chuck_datasource.dart';

class JokeRepositoryImpl {
  final ChuckDataSource dataSource;
  JokeRepositoryImpl(this.dataSource);

  Future<List<Joke>> getJokes() async {
    return await dataSource.fetchJokes();
  }
}
