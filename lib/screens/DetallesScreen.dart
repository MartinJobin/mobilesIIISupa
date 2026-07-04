import 'package:app_12/main.dart';
import 'package:flutter/material.dart';

class Detallesscreen extends StatelessWidget {
  const Detallesscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle del auto"),
      ),
      body: const Formulario(),
    );
  }
}

class Formulario extends StatefulWidget {
  const Formulario({super.key});

  @override
  State<Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<Formulario> {
  late Map argumentos;

  late TextEditingController placa;
  late TextEditingController marca;
  late TextEditingController precio;

  bool datosCargados = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!datosCargados) {
      argumentos = ModalRoute.of(context)!.settings.arguments as Map;

      placa = TextEditingController(
        text: argumentos['placa']?.toString() ?? '',
      );

      marca = TextEditingController(
        text: argumentos['marca']?.toString() ?? '',
      );

      precio = TextEditingController(
        text: argumentos['precio']?.toString() ?? '',
      );

      datosCargados = true;
    }
  }

  @override
  void dispose() {
    placa.dispose();
    marca.dispose();
    precio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!datosCargados) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return Center(
      child: SizedBox(
        width: 350,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: placa,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Placa",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.credit_card),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: marca,
              decoration: const InputDecoration(
                labelText: "Marca",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.directions_car),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: precio,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Precio",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers_outlined),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: editar,
              icon: const Icon(Icons.edit),
              label: const Text("Editar"),
            ),

            const SizedBox(height: 10),

            FilledButton.icon(
              onPressed: () => Navigator.pushNamed(context, "/leer"),
              icon: const Icon(Icons.list),
              label: const Text("Leer"),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> editar() async {
    try {
      if (marca.text.trim().isEmpty || precio.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Marca y precio son obligatorios"),
          ),
        );
        return;
      }

      final precioConvertido = double.tryParse(
        precio.text.trim().replaceAll(',', '.'),
      );

      if (precioConvertido == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("El precio debe ser un número válido"),
          ),
        );
        return;
      }

      await supabase.from('auto').update({
        'marca': marca.text.trim(),
        'precio': precioConvertido,
      }).eq('placa', argumentos['placa']);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Auto editado correctamente"),
        ),
      );

      Navigator.pushReplacementNamed(context, "/leer");
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error al editar: $e"),
        ),
      );
    }
  }
}