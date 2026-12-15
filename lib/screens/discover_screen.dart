import 'package:flutter/material.dart';
import '../models/media_item.dart';
import '../services/tmdb_service.dart';
import '../widgets/media_section.dart';

class DiscoverScreen extends StatefulWidget {
  final ValueChanged<MediaItem> onItemTap;
  const DiscoverScreen({super.key, required this.onItemTap});
  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final _controller = TextEditingController();
  final _service = TmdbService();
  List<MediaItem> _results = [];
  bool _busy = false;
  String? _error;

  Future<void> _search(String value) async {
    setState(() { _busy = true; _error = null; });
    try {
      final result = await _service.search(value);
      if (mounted) setState(() => _results = result);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _service.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Discover', style: TextStyle(fontWeight: FontWeight.w800))),
    body: Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
        child: TextField(
          controller: _controller,
          onSubmitted: _search,
          decoration: InputDecoration(
            hintText: 'Search movies, series, anime...',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: const Color(0xFF171426),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
          ),
        ),
      ),
      if (_busy) const LinearProgressIndicator(color: Color(0xFFFFC94A)),
      if (_error != null) Padding(padding: const EdgeInsets.all(12),
        child: Text(_error!, style: const TextStyle(color: Colors.orangeAccent))),
      Expanded(child: _results.isEmpty
        ? const Center(child: Text('Search for a title to get started.'))
        : ListView(
            children: [
              MediaSection(title: 'Search Results', icon: Icons.search_rounded,
                items: _results, onTap: widget.onItemTap),
            ],
          )),
    ]),
  );
}
