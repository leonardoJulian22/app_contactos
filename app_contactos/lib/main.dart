import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const AgendaContactosApp());
}

class AgendaContactosApp extends StatelessWidget {
  const AgendaContactosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Agenda de Contactos',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}