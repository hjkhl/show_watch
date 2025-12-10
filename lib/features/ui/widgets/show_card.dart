import 'package:flutter/material.dart';
import '../../models/show_model.dart';

class ShowCard extends StatelessWidget {
  final ShowModel show;
  final VoidCallback onTap;

  const ShowCard({super.key, required this.show, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(show.title),
        subtitle: Text(show.genre),
        onTap: onTap,
      ),
    );
  }
}
