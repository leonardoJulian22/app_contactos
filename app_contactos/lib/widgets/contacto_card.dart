import 'package:flutter/material.dart';
import '../models/contacto.dart';

class ContactoCard extends StatelessWidget {
  final Contacto contacto;
  final VoidCallback onDelete;

  const ContactoCard({
    super.key,
    required this.contacto,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      elevation: 3,
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.person),
        ),
        title: Text(contacto.nombre),
        subtitle: Text(contacto.telefono),
        trailing: IconButton(
          icon: const Icon(
            Icons.delete,
            color: Colors.red,
          ),
          onPressed: onDelete,
        ),
      ),
    );
  }
}