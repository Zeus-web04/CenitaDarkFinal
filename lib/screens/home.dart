import 'package:flutter/material.dart';
import '../widgets/quote_card.dart';
import '../data/quotes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> favorites = [];
  List<String> remainingQuotes = List.from(quotes);

  void addToFavorites(String quote) {
    setState(() {
      if (!favorites.contains(quote)) {
        favorites.add(quote);
      }
      // Remove from home list
      remainingQuotes.remove(quote);
    });

    /// ✅ Improved floating, rounded SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Added to favorites"),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(
          bottom: 80, // moves above the button
          left: 16,
          right: 16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// ✅ ADD NEW QUOTE FEATURE
  void addNewQuote() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add New Quote"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Enter your motivational quote",
            ),
          ),
          actions: [
            TextButton(
              child: const Text("Cancel"),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: const Text("Add"),
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  setState(() {
                    remainingQuotes.add(controller.text.trim());
                  });
                }
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Motivation"),
        centerTitle: true,
        elevation: 4,
        backgroundColor: Colors.blueAccent,
      ),

      /// FAB — Add new quote
      floatingActionButton: FloatingActionButton(
        onPressed: addNewQuote,
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add),
      ),

      body: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: remainingQuotes.map((q) {
                  return QuoteCard(
                    quote: q,
                    isFavorite: favorites.contains(q),
                    onFavorite: () => addToFavorites(q),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () async {
                final updatedFavorites = await Navigator.pushNamed(
                  context,
                  "/favorites",
                  arguments: favorites,
                );

                if (updatedFavorites != null) {
                  setState(() {
                    favorites = List<String>.from(updatedFavorites as List);

                    /// Recalculate remaining quotes
                    remainingQuotes = quotes
                        .where((quote) => !favorites.contains(quote))
                        .toList();
                  });
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 197, 202, 211),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                "View Favorites",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
