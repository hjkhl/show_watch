import 'package:flutter/material.dart';
import '../../widgets/show_card.dart';
import '../../../core/app_data.dart';
import 'genre_suggestion_screen.dart';
import 'watchlist_screen.dart';
import 'show_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final shows = [
    ShowModel(title: "Breaking Bad", genre: "Drama", image: ""),
    ShowModel(title: "The Office", genre: "Comedy", image: ""),
    ShowModel(title: "John Wick", genre: "Action", image: ""),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("WatchMate")),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.favorite),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const WatchlistScreen()),
          );
        },
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const GenreSuggestionScreen()),
              );
            },
            child: const Text("Get Genre Suggestions"),
          ),
          const SizedBox(height: 16),
          const Text(
            "Popular Shows",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          ...shows.map(
                (show) => ShowCard(
              show: show,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ShowDetailScreen(show: show),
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
