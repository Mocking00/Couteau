import 'package:flutter/material.dart';
import 'views/home_view.dart';
import 'views/gender_view.dart';
import 'views/age_view.dart';
import 'views/universities_view.dart';
import 'views/weather_view.dart';
import 'views/pokemon_view.dart';
import 'views/wordpress_view.dart';
import 'views/about_view.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.indigo),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipOval(
                  child: Image.asset(
                    'assets/icon.png',
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.network(
                        'https://cdn-icons-png.flaticon.com/512/2921/2921222.png',
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                const Text('Caja de Herramientas', style: TextStyle(color: Colors.white, fontSize: 18)),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Inicio'),
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeView())),
          ),
          ListTile(
            leading: const Icon(Icons.person_search),
            title: const Text('Predecir Género'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GenderView())),
          ),
          ListTile(
            leading: const Icon(Icons.cake),
            title: const Text('Determinar Edad'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AgeView())),
          ),
          ListTile(
            leading: const Icon(Icons.school),
            title: const Text('Universidades por País'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UniversitiesView())),
          ),
          ListTile(
            leading: const Icon(Icons.wb_sunny),
            title: const Text('Clima en RD'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WeatherView())),
          ),
          ListTile(
            leading: const Icon(Icons.bug_report),
            title: const Text('Pokémon'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PokemonView())),
          ),
          ListTile(
            leading: const Icon(Icons.article),
            title: const Text('Noticias (WordPress)'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WordPressView())),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('Acerca de'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutView())),
          ),
        ],
      ),
    );
  }
}