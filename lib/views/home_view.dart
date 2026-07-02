import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Bienvenido a la Caja de Herramientas', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            Image.network(
              'https://cdn-icons-png.flaticon.com/512/1043/1043431.png', // URL de una caja de herramientas genérica
              width: 200,
            ),
          ],
        ),
      ),
    );
  }
}