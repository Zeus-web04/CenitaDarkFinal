import 'package:flutter/material.dart';

class QuoteCard extends StatelessWidget {
  final String quote;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const QuoteCard({
    super.key,
    required this.quote,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ListTile(
        leading: const Icon(Icons.format_quote, color: Colors.blueAccent),
        title: Text(
          quote,
          style: const TextStyle(fontSize: 16),
        ),
        trailing: IconButton(
          icon: Icon(
            Icons.favorite,
            color: isFavorite ? Colors.red : Colors.grey,
          ),
          onPressed: onFavorite,
        ),
      ),
    );
  }
}
