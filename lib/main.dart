// lib/main.dart
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'pokemon.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'API Demo',
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 1. Cliente HTTP
  final dio = Dio(); 
  
  // 2. Variables de estado
  Pokemon? _pokemon;
  int _pokemonId = 1;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchPokemon();
  }

  // 3. Función para realizar la petición HTTP y mapear la respuesta
  Future<void> _fetchPokemon() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // URL para el Pokémon actual
      final url = 'https://pokeapi.co/api/v2/pokemon/$_pokemonId';
      
      final response = await dio.get(url);

      final newPokemon = Pokemon.fromJson(response.data);

      setState(() {
        _pokemon = newPokemon;
        _isLoading = false;
      });
    } catch (e) {

      print('Error al obtener el Pokémon: $e');
      setState(() {
        _isLoading = false;
        _pokemon = null;
      });
    }
  }

  // Función para cargar el siguiente Pokémon
  void _loadNextPokemon() {
    _pokemonId++;
    _fetchPokemon();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consumo de API con Dio'),
      ),
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator() // Muestra carga
            : _pokemon == null
                ? const Text('No se encontraron datos del Pokémon.')
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        'ID: $_pokemonId',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _pokemon!.name.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Mostrar la imagen desde la red
                      Image.network(
                        _pokemon!.imageUrl,
                        height: 200,
                        width: 200,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
      ),
      // Botón flotante para cargar el siguiente Pokémon
      floatingActionButton: FloatingActionButton(
        onPressed: _loadNextPokemon,
        child: const Icon(Icons.navigate_next),
      ),
    );
  }
}