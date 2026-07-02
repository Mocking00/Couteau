import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AgeView extends StatefulWidget {
  const AgeView({super.key});

  @override
  State<AgeView> createState() => _AgeViewState();
}

class _AgeViewState extends State<AgeView> {
  final TextEditingController _controller = TextEditingController();
  int? _age;
  String _status = '';

  Future<void> _predictAge() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;
    final response = await http.get(Uri.parse('https://api.agify.io/?name=$name'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        _age = data['age'];
        if (_age == null) {
          _status = 'Desconocida';
        } else if (_age! < 30) {
          _status = 'Joven';
        } else if (_age! < 60) {
          _status = 'Adulto';
        } else {
          _status = 'Anciano';
        }
      });
    }
  }

  String _statusImage() {
    if (_status == 'Joven') return 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400';
    if (_status == 'Adulto') return 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400';
    if (_status == 'Anciano') return 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400';
    return 'https://cdn-icons-png.flaticon.com/512/565/565547.png';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Determinar Edad')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'Ingresa un nombre'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _predictAge, child: const Text('Consultar Edad')),
            const SizedBox(height: 20),
            if (_age != null) ...[
              Text('Edad estimada: $_age', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text('Estado: $_status', style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 10),
              Image.network(_statusImage(), width: 150, height: 150, fit: BoxFit.cover),
            ] else ...[
              const Text('No hay datos aún', style: TextStyle(fontSize: 16)),
            ]
          ],
        ),
      ),
    );
  }
}
