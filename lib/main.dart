import 'package:flutter/material.dart';

void main() {
  runApp(const ZoraDramaApp());
}

class Drama {
  final String title;
  final String country;
  final String genre;
  final String description;

  const Drama(this.title, this.country, this.genre, this.description);
}

const dramas = [
  Drama('O Amor da Minha Vida', 'Coreia do Sul', 'Romance',
      'Uma história de encontros, escolhas e novos começos.'),
  Drama('Destino de Princesa', 'China', 'Fantasia',
      'Uma jovem descobre um destino inesperado.'),
  Drama('Corações em Tóquio', 'Japão', 'Drama',
      'Duas pessoas tentam recomeçar suas vidas.'),
  Drama('Meu Primeiro Amor', 'Coreia do Sul', 'Romance',
      'Uma história sobre amizade e primeiro amor.'),
  Drama('O Reino dos Sonhos', 'China', 'Fantasia',
      'Uma aventura em um mundo cheio de mistérios.'),
];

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
          primary: Color(0xFFB66CFF),
          surface: Color(0xFF20202B),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String search = '';
  String country = 'Todos';
  bool favoritesOnly = false;
  final Set<String> favorites = {};

  List<Drama> get filteredDramas {
    return dramas.where((drama) {
      final matchesSearch =
          drama.title.toLowerCase().contains(search.toLowerCase()) ||
          drama.genre.toLowerCase().contains(search.toLowerCase()) ||
          drama.country.toLowerCase().contains(search.toLowerCase());

      final matchesCountry =
          country == 'Todos' || drama.country == country;

      final matchesFavorite =
          !favoritesOnly || favorites.contains(drama.title);

      return matchesSearch && matchesCountry && matchesFavorite;
    }).toList();
  }

  void toggleFavorite(Drama drama) {
    setState(() {
      if (favorites.contains(drama.title)) {
        favorites.remove(drama.title);
      } else {
        favorites.add(drama.title);
      }
    });
  }

  void showDetails(Drama drama) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF20202B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              drama.title,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text('${drama.country} • ${drama.genre}'),
            const SizedBox(height: 16),
            Text(drama.description),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(this.context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Ainda não existe uma fonte de vídeo autorizada conectada.',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.play_arrow),
                label: const Text('Assistir'),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = filteredDramas;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF101014),
        title: const Text(
          'ZORA DRAMA ✨',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Mostrar favoritos',
            icon: Icon(
              favoritesOnly ? Icons.favorite : Icons.favorite_border,
              color: const Color(0xFFFF65A3),
            ),
            onPressed: () {
              setState(() => favoritesOnly = !favoritesOnly);
            },
          ),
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
          const SizedBox(height: 8),
          const Text(
            'Histórias para se apaixonar.',
            style: TextStyle(color: Colors.white60),
          ),
          const SizedBox(height: 22),
          TextField(
            onChanged: (value) => setState(() => search = value),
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
            spacing: 8,
            children: [
              _countryChip('Todos'),
              _countryChip('Coreia do Sul'),
              _countryChip('China'),
              _countryChip('Japão'),
            ],
          ),
          const SizedBox(height: 25),
          Text(
            favoritesOnly ? 'Meus favoritos' : 'Dramas em destaque',
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          if (results.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: Text('Nenhum drama encontrado.'),
              ),
            ),
          ...results.map((drama) => Card(
                color: const Color(0xFF202029),
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  onTap: () => showDetails(drama),
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFF49331F),
                    child: Icon(
                      Icons.movie,
                      color: Color(0xFFB66CFF),
                    ),
                  ),
                  title: Text(
                    drama.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${drama.country} • ${drama.genre}'),
                  trailing: IconButton(
                    icon: Icon(
                      favorites.contains(drama.title)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: const Color(0xFFFF65A3),
                    ),
                    onPressed: () => toggleFavorite(drama),
                  ),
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

  Widget _countryChip(String name) {
    final selected = country == name;
    return ChoiceChip(
      label: Text(name),
      selected: selected,
      onSelected: (_) => setState(() => country = name),
      selectedColor: const Color(0xFF713DA5),
      backgroundColor: const Color(0xFF292832),
    );
  }
}
