import 'package:flutter/material.dart';
import '../../domain/entities/pokemon.dart';

class DetallePage extends StatelessWidget{

  //crear el super constructor
  DetallePage({super.key});

  @override
  Widget build(BuildContext context) {
    final pokemon = ModalRoute.of(context)?.settings.arguments as Pokemon;
    return Scaffold(
      appBar: AppBar(title: Text(pokemon.name),),
      body: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(pokemon.imageUrl,width: 150,),
            Text(pokemon.name.toUpperCase()),
            SizedBox(height: 10,),
            Text("ID: ${pokemon.id}", style: TextStyle(fontSize: 20),),
          ],
        ),
      ),
    );
  }

}