import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';

class UniversitiesView extends StatefulWidget {
  const UniversitiesView({super.key});

  @override
  State<UniversitiesView> createState() => _UniversitiesViewState();
}

class _UniversitiesViewState extends State<UniversitiesView> {
  final TextEditingController _controller = TextEditingController();
  List _universities = [];

  Future<void> _searchUniversities() async {
    final country = _controller.text.replaceAll(' ', '+');
    final response = await http.get(Uri.parse('https://adamix.net/proxy.php?country=$country'));
    if (response.statusCode == 200) {
      setState(() {
        _universities = json.decode(response.body);
      });
    }
  }

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url)) throw Exception('No se pudo abrir $url');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Universidades')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'País en inglés (ej. Dominican Republic)'),
            ),
            ElevatedButton(onPressed: _searchUniversities, child: const Text('Buscar')),
            Expanded(
              child: ListView.builder(
                itemCount: _universities.length,
                itemBuilder: (context, index) {
                  final uni = _universities[index];
                  return ListTile(
                    title: Text(uni['name']),
                    subtitle: Text(uni['domains'][0]),
                    trailing: const Icon(Icons.open_in_new),
                    onTap: () => _launchUrl(uni['web_pages'][0]),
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