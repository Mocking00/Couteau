import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';

class WordPressView extends StatefulWidget {
  const WordPressView({super.key});

  @override
  State<WordPressView> createState() => _WordPressViewState();
}

class _WordPressViewState extends State<WordPressView> {
  List _posts = [];

  @override
  void initState() {
    super.initState();
    _fetchPosts();
  }

  Future<void> _fetchPosts() async {
    // API de WordPress para traer los últimos 3 posts
    final response = await http.get(Uri.parse('https://blog.playstation.com/wp-json/wp/v2/posts?per_page=3'));
    if (response.statusCode == 200) {
      setState(() {
        _posts = json.decode(response.body);
      });
    }
  }

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url)) throw Exception('No se pudo abrir $url');
  }

  // Elimina las etiquetas HTML que vienen en el resumen de WP
  String _stripHtml(String htmlString) {
    return htmlString.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Noticias')),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Image.network('https://gmedia.playstation.com/is/image/SIEPDC/ps-blog-logo-white-desktop-01-20sep24', height: 80, color: Colors.indigo,),
          const SizedBox(height: 10),
          Expanded(
            child: _posts.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
              itemCount: _posts.length,
              itemBuilder: (context, index) {
                final post = _posts[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(post['title']['rendered'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        const SizedBox(height: 5),
                        Text(_stripHtml(post['excerpt']['rendered']), maxLines: 3, overflow: TextOverflow.ellipsis),
                        TextButton(
                          onPressed: () => _launchUrl(post['link']),
                          child: const Text('Visitar Noticia Original'),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}