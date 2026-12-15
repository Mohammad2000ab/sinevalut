import 'package:flutter/material.dart';
import '../models/media_item.dart';
import '../services/tmdb_service.dart';
import '../theme/cinevault_theme.dart';

class DetailsScreen extends StatelessWidget {
  final MediaItem item;
  final bool isSaved;
  final VoidCallback onSave;
  const DetailsScreen({
    super.key,
    required this.item,
    required this.isSaved,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final palette = CineVaultThemeController.instance.selected;
    final path = item.backdropPath.isNotEmpty ? item.backdropPath : item.posterPath;
    final image = path.isEmpty ? '' : '${TmdbService.imageBase}w780$path';
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 330,
          pinned: true,
          backgroundColor: palette.background,
          actions: [
            IconButton(onPressed: onSave,
              icon: Icon(isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                color: palette.primary)),
          ],
          flexibleSpace: FlexibleSpaceBar(
            title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
            background: Stack(fit: StackFit.expand, children: [
              if (image.isNotEmpty) Image.network(image, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _fallback(palette))
              else _fallback(palette),
              DecoratedBox(decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
                  colors: [Colors.transparent, palette.background], stops: const [.35, 1]),
              )),
            ]),
          ),
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.star_rounded, color: Color(0xFFFFC94A)),
              const SizedBox(width: 4),
              Text(item.rating.toStringAsFixed(1)),
              const SizedBox(width: 12),
              Text(item.releaseDate.isEmpty ? 'Release date unknown' : item.releaseDate,
                style: const TextStyle(color: Colors.white60)),
              const Spacer(),
              Text(item.mediaType.toUpperCase(),
                style: const TextStyle(color: Color(0xFFFFC94A), fontWeight: FontWeight.bold)),
            ]),
            const SizedBox(height: 22),
            const Text('Overview', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
            const SizedBox(height: 9),
            Text(item.overview.isEmpty ? 'No overview is available yet.' : item.overview,
              style: const TextStyle(color: Colors.white70, height: 1.55)),
            const SizedBox(height: 25),
            SizedBox(width: double.infinity, child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: palette.primary,
                foregroundColor: palette.background,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: onSave,
              icon: Icon(isSaved ? Icons.bookmark_remove_rounded : Icons.bookmark_add_rounded),
              label: Text(isSaved ? 'Remove from My List' : 'Add to My List',
                style: const TextStyle(fontWeight: FontWeight.w900)),
            )),
          ]),
        )),
      ]),
    );
  }

  Widget _fallback(CineVaultPalette palette) => Container(
    color: palette.surface,
    child: const Center(child: Icon(Icons.movie_rounded, size: 70, color: Color(0xFFFFC94A))),
  );
}
