import 'package:flutter/material.dart';
import '../models/media_item.dart';
import '../theme/cinevault_theme.dart';
import 'poster_card.dart';

class MediaSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<MediaItem> items;
  final ValueChanged<MediaItem> onTap;
  final bool loading;

  const MediaSection({
    super.key, required this.title, required this.icon,
    required this.items, required this.onTap, this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    final palette = CineVaultThemeController.instance.selected;
    final layout = palette.layout;
    final listMode = layout == 'compact_list' || layout == 'minimal_list';
    final gridMode = layout == 'neon_grid' || layout == 'clean_grid' || layout == 'cyber_grid';
    final editorial = layout == 'editorial' || layout == 'ticket';
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(19, 0, 19, 12),
          child: Row(children: [
            Icon(icon, color: palette.primary, size: 21),
            const SizedBox(width: 9),
            Text(title, style: TextStyle(
              fontSize: layout == 'minimal_list' ? 15 : 17,
              fontWeight: FontWeight.w900,
              letterSpacing: layout == 'cyber_grid' ? 1.1 : 0,
            )),
            const Spacer(),
            Text(listMode ? 'VIEW ALL' : 'See all',
              style: TextStyle(color: palette.secondary, fontSize: 11,
                fontWeight: FontWeight.w800)),
            Icon(Icons.chevron_right, color: palette.secondary, size: 17),
          ]),
        ),
        if (loading)
          SizedBox(height: 180, child: Center(child: CircularProgressIndicator(color: palette.primary)))
        else if (items.isEmpty)
          const SizedBox(height: 90, child: Center(child: Text('No titles available')))
        else if (listMode)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(children: items.take(8).map((item) => _listTile(context, item, palette, layout)).toList()),
          )
        else if (gridMode)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length > 8 ? 8 : items.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: layout == 'cyber_grid' ? 2 : 3,
                crossAxisSpacing: 10, mainAxisSpacing: 12,
                childAspectRatio: layout == 'clean_grid' ? .68 : .62,
              ),
              itemBuilder: (_, i) => PosterCard(item: items[i], onTap: () => onTap(items[i]),
                width: double.infinity),
            ),
          )
        else
          SizedBox(
            height: editorial ? 244 : (layout == 'spotlight' ? 250 : 218),
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) => PosterCard(
                item: items[i], onTap: () => onTap(items[i]),
                width: editorial ? 158 : (layout == 'wide_cards' ? 174 : 142),
              ),
            ),
          ),
      ]),
    );
  }

  Widget _listTile(BuildContext context, MediaItem item, CineVaultPalette p, String layout) {
    final isMinimal = layout == 'minimal_list';
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Material(
        color: p.surface,
        borderRadius: BorderRadius.circular(isMinimal ? 7 : 16),
        child: InkWell(
          borderRadius: BorderRadius.circular(isMinimal ? 7 : 16),
          onTap: () => onTap(item),
          child: Padding(
            padding: const EdgeInsets.all(9),
            child: Row(children: [
              SizedBox(width: 58, height: 78,
                child: PosterCard(item: item, onTap: () => onTap(item), width: 58)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: isMinimal ? 13 : 14)),
                const SizedBox(height: 5),
                Text(item.releaseDate.isEmpty ? item.mediaType.toUpperCase() : item.releaseDate,
                  style: TextStyle(color: p.secondary, fontSize: 11)),
                const SizedBox(height: 5),
                Row(children: [
                  Icon(Icons.star_rounded, color: p.primary, size: 14),
                  const SizedBox(width: 3),
                  Text(item.rating.toStringAsFixed(1), style: const TextStyle(fontSize: 11)),
                ]),
              ])),
              Icon(Icons.chevron_right, color: p.secondary),
            ]),
          ),
        ),
      ),
    );
  }
}
