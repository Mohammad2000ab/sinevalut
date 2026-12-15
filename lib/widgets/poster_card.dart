import 'package:flutter/material.dart';
import '../models/media_item.dart';
import '../services/tmdb_service.dart';
import '../theme/cinevault_theme.dart';

class PosterCard extends StatefulWidget {
  final MediaItem item;
  final VoidCallback onTap;
  final double width;
  const PosterCard({
    super.key,
    required this.item,
    required this.onTap,
    this.width = 142,
  });

  @override
  State<PosterCard> createState() => _PosterCardState();
}

class _PosterCardState extends State<PosterCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entry;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _entry = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 450 + (widget.item.id % 5) * 90),
    )..forward();
  }

  @override
  void dispose() {
    _entry.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = CineVaultThemeController.instance.selected;
    final layout = palette.layout;
    final radius = layout == 'minimal_list' ? 5.0 : (layout == 'cyber_grid' ? 4.0 : (layout == 'editorial' ? 24.0 : (layout == 'ticket' ? 12.0 : 17.0)));
    final path = widget.item.posterPath;
    final imageUrl = path.isEmpty ? '' : '${TmdbService.imageBase}w500$path';
    return FadeTransition(
      opacity: CurvedAnimation(parent: _entry, curve: Curves.easeOut),
      child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(.16, .08), end: Offset.zero)
            .animate(CurvedAnimation(parent: _entry, curve: Curves.easeOutCubic)),
        child: GestureDetector(
          onTap: widget.onTap,
          onTapDown: (_) => setState(() => _pressed = true),
          onTapCancel: () => setState(() => _pressed = false),
          onTapUp: (_) => setState(() => _pressed = false),
          child: AnimatedScale(
            scale: _pressed ? .94 : 1,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutBack,
            child: Container(
              width: widget.width,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(radius),
                border: Border.all(
                  color: _pressed ? palette.primary : palette.secondary.withValues(alpha: layout == 'cyber_grid' ? .8 : .25),
                  width: layout == 'cyber_grid' ? 1.5 : 1,
                ),
                boxShadow: _pressed
                    ? [BoxShadow(color: const Color(0xFFFFC94A).withValues(alpha: .32), blurRadius: layout == 'cyber_grid' ? 26 : 22)]
                    : [const BoxShadow(color: Colors.black45, blurRadius: 10)],
              ),
              child: Stack(fit: StackFit.expand, children: [
                if (imageUrl.isNotEmpty)
                  Image.network(imageUrl, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _placeholder(palette))
                else
                  _placeholder(palette),
                DecoratedBox(decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, layout == 'minimal_list' ? const Color(0x99000000) : const Color(0xE9000000)],
                    stops: const [.35, 1],
                  ),
                )),
                Positioned(left: 8, top: 8, child: _rating(palette, layout)),
                Positioned(left: 9, right: 8, bottom: 11, child: Text(
                  widget.item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, height: 1.1),
                )),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _rating(CineVaultPalette palette, String layout) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
    decoration: BoxDecoration(
      color: layout == 'ticket' ? palette.surface.withValues(alpha: .94) : Colors.black.withValues(alpha: .70),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.star_rounded, color: palette.primary, size: 13),
      const SizedBox(width: 3),
      Text(widget.item.rating.toStringAsFixed(1),
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
    ]),
  );

  Widget _placeholder(CineVaultPalette palette) => Container(
    color: palette.surface,
    child: const Center(child: Icon(Icons.movie_rounded, color: Color(0xFFFFC94A), size: 34)),
  );
}
