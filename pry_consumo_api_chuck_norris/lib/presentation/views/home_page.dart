import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/pokemon_viewmodel.dart';

class HomePage extends StatefulWidget {

  //super contructor de la widget
  HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();

}

class HomePageState extends State<HomePage>{
  @override
  void initState() {

    super.initState();
    Future.microtask(()=>
        Provider.of<PokemonViewModel>(context, listen: false).loadPokemons()
    );

}


  @override
  Widget build(BuildContext context) {
    //obtencion del view model
    final vm = Provider.of<PokemonViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: Text("pokemones"),),
      body: ListView.builder(
        itemCount: vm.pokemons.length,
        itemBuilder:(_, index){
          final p = vm.pokemons[index];
          return ListTile(
            leading: Image.network(p.imageUrl),
            title: Text(p.name.toUpperCase()),
            subtitle: Text("ID: ${p.id}"),
            onTap: (){
              Navigator.pushNamed(context, "/detalle", arguments: p);
            },
          );
        },


      ),
    );
  }

}