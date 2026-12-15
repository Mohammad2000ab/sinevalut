import 'package:flutter/material.dart';
import '../theme/cinevault_theme.dart';
import '../models/media_item.dart';
import '../widgets/media_section.dart';

class WatchlistScreen extends StatelessWidget {
  final List<MediaItem> items;
  final ValueChanged<MediaItem> onItemTap;
  const WatchlistScreen({super.key, required this.items, required this.onItemTap});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('My List', style: TextStyle(fontWeight: FontWeight.w800))),
    body: items.isEmpty
      ? const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.bookmark_border_rounded, color: Color(0xFFFFC94A), size: 52),
          SizedBox(height: 12),
          Text('Your vault is waiting.'),
          SizedBox(height: 5),
          Text('Save movies and series to find them here.',
            style: TextStyle(color: Colors.white54, fontSize: 12)),
        ]))
      : ListView(children: [
          MediaSection(title: 'Saved Titles', icon: Icons.bookmarks_rounded,
            items: items, onTap: onItemTap),
        ]),
  );
}
