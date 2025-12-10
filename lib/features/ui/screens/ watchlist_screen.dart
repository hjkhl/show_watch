import 'package:flutter/material.dart';
import '../../../core/app_data.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final list = AppData.watchlistService.watchlist;

    return Scaffold(
      appBar: AppBar(title: const Text("Your Watchlist")),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (_, i) {
          final show = list[i];
          return ListTile(
            title: Text(show.title),
            subtitle: Text("${show.status} • Rating: ${show.rating}"),
          );
        },
      ),
    );
  }
}
