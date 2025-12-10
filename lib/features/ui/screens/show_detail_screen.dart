import 'package:flutter/material.dart';
import '../../../core/app_data.dart';
import '../../models/show_model.dart';

class ShowDetailScreen extends StatefulWidget {
  final ShowModel show;

  const ShowDetailScreen({super.key, required this.show});

  @override
  State<ShowDetailScreen> createState() => _ShowDetailScreenState();
}

class _ShowDetailScreenState extends State<ShowDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.show.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.show.genre, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            DropdownButton<String>(
              value: widget.show.status,
              items: const [
                DropdownMenuItem(value: "watched", child: Text("Watched")),
                DropdownMenuItem(value: "watching", child: Text("Watching")),
                DropdownMenuItem(value: "want_to_watch", child: Text("Want to Watch")),
              ],
              onChanged: (value) {
                setState(() => widget.show.status = value!);
              },
            ),
            Slider(
              value: widget.show.rating,
              min: 0,
              max: 5,
              divisions: 5,
              label: widget.show.rating.toString(),
              onChanged: (v) => setState(() => widget.show.rating = v),
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Review"),
              onChanged: (v) => widget.show.review = v,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                AppData.watchlistService.add(widget.show);
                Navigator.pop(context);
              },
              child: const Text("Add to Watchlist"),
            )
          ],
        ),
      ),
    );
  }
}
