import 'package:flutter/material.dart';

class Welcomescreen extends StatelessWidget {
  final _cambiarTema;
  const Welcomescreen(this._cambiarTema,{super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(actions: [
        IconButton(onPressed: ()=>_cambiarTema(), icon: Icon(Icons.brightness_1_sharp))
      ],),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: 
            NetworkImage("https://4kwallpapers.com/images/walls/thumbs_2t/26357.jpg"),
            fit: BoxFit.cover
            )
        ),

        child: Center( child: Column(
          mainAxisSize: MainAxisSize.min,
           children: [
          ElevatedButton(
            onPressed: ()=> Navigator.pushNamed(context, "/login"), 
            child: Text("Login")),
        
          FilledButton(
            onPressed: ()=> Navigator.pushNamed(context, "/registro"), 
            child: Text("Registro"))
        ],),),
      ),
    );
  }
}