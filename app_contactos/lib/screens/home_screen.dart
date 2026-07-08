import 'package:flutter/material.dart';
import '../models/contacto.dart';
import '../widgets/contacto_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController telefonoController = TextEditingController();

  final List<Contacto> contactos = [];

  void agregarContacto() {
    if (nombreController.text.isNotEmpty &&
        telefonoController.text.isNotEmpty) {
      setState(() {
        contactos.add(
          Contacto(
            nombre: nombreController.text,
            telefono: telefonoController.text,
          ),
        );
      });

      nombreController.clear();
      telefonoController.clear();
    }
  }

  void eliminarContacto(int index) {
    setState(() {
      contactos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agenda de Contactos"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            TextField(
              controller: nombreController,
              decoration: const InputDecoration(
                labelText: "Nombre",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: telefonoController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Teléfono",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: agregarContacto,
                child: const Text("Agregar Contacto"),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: contactos.isEmpty
                  ? const Center(
                      child: Text(
                        "No hay contactos registrados",
                        style: TextStyle(fontSize: 18),
                      ),
                    )
                  : ListView.builder(
                      itemCount: contactos.length,
                      itemBuilder: (context, index) {
                        return ContactoCard(
                          contacto: contactos[index],
                          onDelete: () => eliminarContacto(index),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}