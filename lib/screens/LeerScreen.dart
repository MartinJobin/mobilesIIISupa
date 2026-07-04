import 'package:app_12/main.dart';
import 'package:flutter/material.dart';

class Leerscreen extends StatelessWidget {
  const Leerscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: lista(),
    );
  }
}

// FUNCIÓN QUE TRAE EL ARREGLO
Future<List<dynamic>> leerSupa() async {
  final data = await supabase
  .from('auto')
  .select();

  return data;
}

//////////////////////////////

class lista extends StatefulWidget {
  const lista({super.key});

  @override
  State<lista> createState() => _listaState();
}

class _listaState extends State<lista> {
  List data = [];

  Future<void> cargarDatos() async {
    final fetchData = await leerSupa();

    setState(() {
      data = fetchData;
    });
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(future: leerSupa(), builder:(context, snapshot) { 

    if( snapshot.connectionState == ConnectionState.waiting){
      return CircularProgressIndicator();
    }


    if( snapshot.hasData){
      final data = snapshot.data!;

      return ListView.builder( itemCount: data.length ,itemBuilder:(context, index) {
        final auto = data[index];

        return ListTile(
          title: Text(auto['placa']),
          trailing: IconButton(onPressed: (){eliminar(auto['placa']);
          cargarDatos();}, icon: Icon(Icons.delete)),
          leading: IconButton(onPressed: ()=>Navigator.pushNamed(context, "/detalles", arguments:auto ), icon: Icon(Icons.edit)),
        );


      },);

    }else{
      return Text("No hay DATA");
    }

  },);
}
  }

///



Future<void> eliminar(placa) async {
  await supabase
  .from('auto')
  .delete()
  .eq('placa', placa);

}