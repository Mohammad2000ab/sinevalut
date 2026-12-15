import 'package:flutter/material.dart';
import '../models/media_item.dart';
import 'home_screen.dart';
import 'discover_screen.dart';
import 'watchlist_screen.dart';
import 'profile_screen.dart';
import 'details_screen.dart';
import '../theme/cinevault_theme.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  final List<MediaItem> _saved = [];

  void _openDetails(MediaItem item) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => DetailsScreen(
        item: item,
        isSaved: _saved.any((e) => e.id == item.id),
        onSave: () {
          setState(() {
            if (_saved.any((e) => e.id == item.id)) {
              _saved.removeWhere((e) => e.id == item.id);
            } else {
              _saved.add(item);
            }
          });
        },
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onItemTap: _openDetails),
      DiscoverScreen(onItemTap: _openDetails),
      WatchlistScreen(items: _saved, onItemTap: _openDetails),
      const ProfileScreen(),
    ];
    final palette = CineVaultThemeController.instance.selected;
    final customNav = palette.layout == 'cyber_grid' || palette.layout == 'ticket' || palette.layout == 'minimal_list';
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: customNav
        ? Container(
            margin: const EdgeInsets.fromLTRB(12, 4, 12, 10),
            padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 5),
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(palette.layout == 'ticket' ? 8 : (palette.layout == 'cyber_grid' ? 5 : 18)),
              border: Border.all(color: palette.primary.withOpacity(.38)),
            ),
            child: Row(children: List.generate(4, (i) {
              final icons = [Icons.home_rounded, Icons.explore_rounded, Icons.bookmark_rounded, Icons.person_rounded];
              final labels = ['Home', 'Discover', 'My List', 'Profile'];
              final active = i == _index;
              return Expanded(child: InkWell(
                onTap: () => setState(() => _index = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: active ? palette.primary.withOpacity(.16) : Colors.transparent,
                    borderRadius: BorderRadius.circular(palette.layout == 'ticket' ? 5 : 13),
                  ),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(icons[i], color: active ? palette.primary : Colors.white54),
                    const SizedBox(height: 3),
                    Text(labels[i], style: TextStyle(fontSize: 9,
                      color: active ? palette.primary : Colors.white54,
                      fontWeight: active ? FontWeight.w900 : FontWeight.w500)),
                  ]),
                ),
              ));
            })),
          )
        : NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        backgroundColor: palette.surface,
        indicatorColor: palette.primary.withOpacity(.20),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.explore_rounded), label: 'Discover'),
          NavigationDestination(icon: Icon(Icons.bookmark_rounded), label: 'My List'),
          NavigationDestination(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}
