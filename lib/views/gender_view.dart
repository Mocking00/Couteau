import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class GenderView extends StatefulWidget {
  const GenderView({super.key});

  @override
  State<GenderView> createState() => _GenderViewState();
}

class _GenderViewState extends State<GenderView> {
  final TextEditingController _controller = TextEditingController();
  Color _bgColor = Colors.white;
  String _result = '';

  Future<void> _predictGender() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;
    final response = await http.get(Uri.parse('https://api.genderize.io/?name=$name'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        if (data['gender'] == 'male') {
          _bgColor = Colors.blue.shade100;
          _result = 'Masculino (${data['probability'] ?? ''})';
        } else if (data['gender'] == 'female') {
          _bgColor = Colors.pink.shade100;
          _result = 'Femenino (${data['probability'] ?? ''})';
        } else {
          _bgColor = Colors.grey.shade100;
          _result = 'Desconocido';
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(title: const Text('Predecir Género')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'Ingresa un nombre'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _predictGender, child: const Text('Predecir')),
            const SizedBox(height: 20),
            Text(_result, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}