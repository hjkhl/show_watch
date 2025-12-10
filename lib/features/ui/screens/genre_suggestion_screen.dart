import 'package:flutter/material.dart';
import '../../../core/app_data.dart';

class GenreSuggestionScreen extends StatefulWidget {
  const GenreSuggestionScreen({super.key});

  @override
  State<GenreSuggestionScreen> createState() => _GenreSuggestionScreenState();
}

class _GenreSuggestionScreenState extends State<GenreSuggestionScreen> {
  final genres = ["Action", "Comedy", "Drama", "Romance"];
  final selected = <String>[];
  List<String> results = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Choose Genres")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Wrap(
              spacing: 12,
              children: genres.map((g) {
                final isSelected = selected.contains(g);
                return ChoiceChip(
                  label: Text(g),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      isSelected ? selected.remove(g) : selected.add(g);
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  results = AppData.suggestionService.getSuggestions(selected);
                });
              },
              child: const Text("Suggest Shows"),
            ),
            const SizedBox(height: 20),
            ...results.map((r) => ListTile(title: Text(r)))
          ],
        ),
      ),
    );
  }
}
