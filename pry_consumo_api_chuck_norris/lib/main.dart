import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Pokemones
import 'data/datasources/pokeapi_datasource.dart';
import 'data/repository/pokemon_repository_imp.dart';
import 'domain/usecase/get_pokemons_usecase.dart';
import 'presentation/viewmodel/pokemon_viewmodel.dart';

// Chuck Norris
import 'data/datasources/chuck_datasource.dart';
import 'data/repository/joke_repository_impl.dart';
import 'domain/usecase/get_jokes_usecase.dart';
import 'presentation/viewmodel/joke_viewmodel.dart';

import 'presentation/routes/app_routes.dart';
import 'theme/app_theme.dart';

void main() {
  // Inyección de dependencias - Pokemones
  final pokeDatasource = PokeApiDataSource();
  final pokeRepository = PokemonRepositoryImpl(pokeDatasource);
  final pokeUsecase = GetPokemonsUsecase(repositoryImpl: pokeRepository);

  // Inyección de dependencias - Chuck Norris
  final chuckDatasource = ChuckDataSource();
  final chuckRepository = JokeRepositoryImpl(chuckDatasource);
  final chuckUsecase = GetJokesUseCase(chuckRepository);

  runApp(MyApp(
    pokeUsecase: pokeUsecase,
    chuckUsecase: chuckUsecase,
  ));
}

class MyApp extends StatelessWidget {
  final GetPokemonsUsecase pokeUsecase;
  final GetJokesUseCase chuckUsecase;

  const MyApp({
    super.key,
    required this.pokeUsecase,
    required this.chuckUsecase,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PokemonViewModel(pokeUsecase)),
        ChangeNotifierProvider(create: (_) => JokeViewModel(chuckUsecase)),
      ],
      child: MaterialApp(
        title: "App de Consumo API",
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: "/chuck", // Cambiado a /chuck para que veas el Grid de Chuck Norris al iniciar
        routes: AppRoutes.routes,
      ),
    );
  }
}
