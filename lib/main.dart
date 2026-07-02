import 'package:flutter/material.dart';
import 'menu_drawer.dart';

void main() => runApp(const MultiToolApp());

class MultiToolApp extends StatelessWidget {
  const MultiToolApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toolbox App',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Caja de Herramientas')),
      drawer: const MenuDrawer(),
      body: const Center(
        child: Text('Selecciona una herramienta en el menú.'),
      ),
    );
  }
}