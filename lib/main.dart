import 'package:flutter/material.dart';

void main() {
  runApp(JoKenPokemonApp());
}

final List<Pokemon> starters = [
  Pokemon(name: "Charmander", imagePath: "images/charmander.png"),
  Pokemon(name: "Bulbassaur", imagePath: "images/bulbassaur.png"),
  Pokemon(name: "Squirtle", imagePath: "images/squirtle.png"),
];

class Pokemon {
  final String name;
  final String imagePath;

  Pokemon({required this.name, required this.imagePath});
}

class JoKenPokemonApp extends StatefulWidget {
  const JoKenPokemonApp({super.key});

  @override
  State<JoKenPokemonApp> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<JoKenPokemonApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "JoKenPokemon", home: const JokenPokemonScreen());
  }
}

class JokenPokemonScreen extends StatelessWidget {
  const JokenPokemonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PokeHeader(),
            PokeFooter(options: starters),
          ],
        ),
      ),
    );
  }
}

// Components

class PokeHeader extends StatelessWidget {
  const PokeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 32),
      child: Image.asset("images/logo_pokemon.png", height: 200),
    );
  }
}

class PokeFooter extends StatelessWidget {
  final List<Pokemon> options;

  const PokeFooter({super.key, required this.options});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: options.map((p) {
        return Column(
          children: [
            Image.asset(p.imagePath),
            Text(
              p.name,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ],
        );
      }).toList(),
    );
  }
}
