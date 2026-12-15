import 'package:flutter/material.dart';
import '../models/media_item.dart';
import '../services/tmdb_service.dart';
import '../widgets/media_section.dart';
import 'details_screen.dart';
import '../theme/cinevault_theme.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<MediaItem> onItemTap;
  const HomeScreen({super.key, required this.onItemTap});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = TmdbService();
  late Future<List<MediaItem>> _trending;
  late Future<List<MediaItem>> _movies;
  late Future<List<MediaItem>> _tv;

  @override
  void initState() {
    super.initState();
    _trending = _service.trending();
    _movies = _service.popularMovies();
    _tv = _service.popularTv();
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(gradient: LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [Color(0xFF17102B), Color(0xFF080812), Color(0xFF080812)],
      )),
      child: SafeArea(
        child: RefreshIndicator(
          color: const Color(0xFFFFC94A),
          onRefresh: () async {
            setState(() {
              _trending = _service.trending();
              _movies = _service.popularMovies();
              _tv = _service.popularTv();
            });
            await Future.wait([_trending, _movies, _tv]);
          },
          child: CustomScrollView(slivers: [
            SliverToBoxAdapter(child: _header()),
            SliverToBoxAdapter(child: _hero()),
            SliverToBoxAdapter(child: _futureSection('Trending This Week',
              Icons.local_fire_department_rounded, _trending)),
            SliverToBoxAdapter(child: _futureSection('Popular Movies',
              Icons.movie_creation_rounded, _movies)),
            SliverToBoxAdapter(child: _futureSection('Popular Series',
              Icons.live_tv_rounded, _tv)),
            const SliverToBoxAdapter(child: SizedBox(height: 22)),
          ]),
        ),
      ),
    ),
  );

  Widget _header() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
    child: Row(children: [
      Container(width: 39, height: 39,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFFFFD86B), Color(0xFFFF942E)]),
          borderRadius: BorderRadius.circular(13),
          boxShadow: [BoxShadow(color: const Color(0xFFFFC94A).withOpacity(.3), blurRadius: 16)],
        ),
        child: const Icon(Icons.play_arrow_rounded, color: Colors.black, size: 31)),
      const SizedBox(width: 9),
      const Text('Cine', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
      const Text('Vault', style: TextStyle(fontSize: 23, color: Color(0xFFFFC94A), fontWeight: FontWeight.w900)),
      const Spacer(),
      IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded)),
      IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded)),
    ]),
  );

  Widget _hero() {
    final p = CineVaultThemeController.instance.selected;
    final layout = p.layout;
    final editorial = layout == 'editorial' || layout == 'ticket';
    final clean = layout == 'clean_grid' || layout == 'minimal_list';
    return Container(
    height: editorial ? 270 : (clean ? 190 : 230),
    margin: const EdgeInsets.fromLTRB(17, 3, 17, 9),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(layout == 'minimal_list' ? 8 : (editorial ? 30 : (layout == 'cyber_grid' ? 3 : 22))),
      gradient: LinearGradient(
        begin: layout == 'ticket' ? Alignment.centerLeft : Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [p.secondary.withOpacity(.88), p.surface, p.background],
      ),
      border: Border.all(color: p.primary.withOpacity(layout == 'cyber_grid' ? .9 : .45), width: layout == 'cyber_grid' ? 1.6 : 1),
      boxShadow: [BoxShadow(color: p.secondary.withOpacity(.16), blurRadius: layout == 'neon_grid' ? 30 : 18)],
    ),
    child: Stack(children: [
      Positioned(right: -10, top: 0, bottom: 0,
        child: Icon(editorial ? Icons.local_movies_rounded : (layout == 'cyber_grid' ? Icons.bolt_rounded : Icons.movie_filter_rounded), size: editorial ? 250 : 210, color: p.primary.withOpacity(.10))),
      Positioned(left: 20, bottom: 20, right: 18, child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('YOUR NEXT\nFAVORITE STORY', style: TextStyle(
            fontSize: editorial ? 24 : (layout == 'cyber_grid' ? 29 : 27), height: 1.05, fontWeight: FontWeight.w900, letterSpacing: layout == 'cyber_grid' ? 1.4 : .5)),
          const SizedBox(height: 8),
          const Text('Discover movies and series worth remembering.',
            style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 15),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: p.primary,
              foregroundColor: p.background,
            ),
            onPressed: () {},
            icon: Icon(editorial ? Icons.local_activity_rounded : Icons.explore_rounded),
            label: const Text('Explore now', style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ],
      )),
    ]),
  );
  }

  Widget _futureSection(String title, IconData icon, Future<List<MediaItem>> future) =>
    FutureBuilder<List<MediaItem>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(snapshot.error.toString(),
                style: const TextStyle(color: Colors.orangeAccent, fontSize: 11)),
            ]),
          );
        }
        return MediaSection(
          title: title,
          icon: icon,
          items: snapshot.data ?? const [],
          loading: snapshot.connectionState != ConnectionState.done,
          onTap: widget.onItemTap,
        );
      },
    );
}
