import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';

class PokemonView extends StatefulWidget {
  const PokemonView({super.key});

  @override
  State<PokemonView> createState() => _PokemonViewState();
}

class _PokemonViewState extends State<PokemonView> {
  final TextEditingController _controller = TextEditingController();
  final AudioPlayer _audioPlayer = AudioPlayer();
  Map<String, dynamic>? _pokemonData;

  Future<void> _searchPokemon() async {
    final name = _controller.text.trim().toLowerCase();
    if (name.isEmpty) return;
    final response = await http.get(Uri.parse('https://pokeapi.co/api/v2/pokemon/$name'));
    if (response.statusCode == 200) {
      setState(() {
        _pokemonData = json.decode(response.body);
      });
    } else {
      setState(() {
        _pokemonData = null;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pokémon no encontrado')));
      }
    }
  }

  void _playSound() async {
    if (_pokemonData != null) {
      final name = _pokemonData!['name'];
      final url = 'https://play.pokemonshowdown.com/audio/cries/$name.mp3';
      try {
        await _audioPlayer.play(UrlSource(url));
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No se pudo reproducir el sonido')));
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokémon')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _controller, decoration: const InputDecoration(labelText: 'Nombre del Pokémon')),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _searchPokemon, child: const Text('Buscar')),
            const SizedBox(height: 12),
            if (_pokemonData != null) ...[
              Image.network(_pokemonData!['sprites']['front_default'] ?? '', width: 120, height: 120),
              const SizedBox(height: 8),
              Text('Exp Base: ${_pokemonData!['base_experience']}', style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 8),
              Text('Habilidades: ${(_pokemonData!['abilities'] as List).map((a) => a['ability']['name']).join(', ')}'),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                icon: const Icon(Icons.volume_up),
                label: const Text('Reproducir Sonido'),
                onPressed: _playSound,
              )
            ]
          ],
        ),
      ),
    );
  }
}