
import 'package:flutter/material.dart';

void main() {
  runApp(const ZoraDramaApp());
}

class ZoraDramaApp extends StatelessWidget {
  const ZoraDramaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Zora Drama',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101014),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE7A34B),
          surface: Color(0xFF1C1C24),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final dramas = const [
    ['O Amor da Minha Vida', 'Coreia do Sul', 'Romance'],
    ['Destino de Princesa', 'China', 'Fantasia'],
    ['Corações em Tóquio', 'Japão', 'Drama'],
    ['Meu Primeiro Amor', 'Coreia do Sul', 'Romance'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF101014),
        title: const Text(
          '🎬 ZORA DRAMA',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        actions: const [
          Icon(Icons.favorite_border),
          SizedBox(width: 18),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Seu próximo drama favorito começa aqui.',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            decoration: InputDecoration(
              hintText: 'Buscar dramas...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: const Color(0xFF24242D),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Explore por país',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 9,
            children: [
              '🇰🇷 Coreia',
              '🇨🇳 China',
              '🇯🇵 Japão',
            ].map((country) => Chip(
              label: Text(country),
              backgroundColor: const Color(0xFF292832),
            )).toList(),
          ),
          const SizedBox(height: 25),
          const Text(
            'Dramas em destaque',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...dramas.map((drama) => Card(
            color: const Color(0xFF202029),
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF49331F),
                child: Icon(Icons.movie, color: Color(0xFFE7A34B)),
              ),
              title: Text(
                drama[0],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${drama[1]} • ${drama[2]}'),
              trailing: const Icon(Icons.play_circle_outline),
            ),
          )),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Zora Drama • Seu universo de histórias',
              style: TextStyle(color: Colors.white54),
            ),
          ),
        ],
      ),
    );
  }
}
