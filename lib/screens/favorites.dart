import 'package:flutter/material.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late List<String> favorites;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    favorites = List<String>.from(
      ModalRoute.of(context)!.settings.arguments as List,
    );
  }

  void removeFavoriteAndReturn(String quote) {
    favorites.remove(quote);

    // Balik sa Home + send updated list
    Navigator.pop(context, favorites);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite Quotes")),
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView(
              padding: const EdgeInsets.all(8),
              children: favorites.map((q) {
                return Card(
                  child: ListTile(
                    leading: GestureDetector(
                      onTap: () => removeFavoriteAndReturn(q),
                      child: const Icon(Icons.favorite, color: Colors.red),
                    ),
                    title: Text(q),
                  ),
                );
              }).toList(),
            ),
    );
  }
}
