// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:material_ui/material_ui.dart';
import '../models/media_item.dart';
import '../services/tmdb_service.dart';
import 'home_screen.dart';
import 'details_screen.dart';
import 'settings_screen.dart';

const _gold = Color(0xFFD99A25);
const _ink = Color(0xFF11141D);
const _paper = Color(0xFFF7F7FA);

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  final List<MediaItem> _saved = [];

  void _openDetails(MediaItem item) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => DetailsScreen(
      item: item,
      isSaved: _saved.any((e) => e.id == item.id),
      onSave: () => setState(() {
        if (_saved.any((e) => e.id == item.id)) {
          _saved.removeWhere((e) => e.id == item.id);
        } else { _saved.add(item); }
      }),
    )));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onItemTap: _openDetails, onLibraryTap: () => setState(() => _index = 1)),
      _LibraryPage(items: _saved, onTap: _openDetails),
      _SearchPage(onTap: _openDetails),
      const _DownloadsPage(),
      _ProfilePage(savedCount: _saved.length, onSettings: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()))),
    ];
    return Theme(
      data: ThemeData(useMaterial3: true, brightness: Brightness.light, scaffoldBackgroundColor: _paper,
        colorScheme: ColorScheme.fromSeed(seedColor: _gold, brightness: Brightness.light), fontFamily: 'Roboto'),
      child: Scaffold(
        backgroundColor: _paper,
        body: IndexedStack(index: _index, children: pages),
        bottomNavigationBar: _BottomDock(index: _index, onChanged: (v) => setState(() => _index = v)),
      ),
    );
  }
}

class _BottomDock extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;
  const _BottomDock({required this.index, required this.onChanged});
  static const icons = [Icons.home_rounded, Icons.video_library_rounded, Icons.search_rounded, Icons.download_rounded, Icons.person_rounded];
  static const labels = ['Home', 'Library', 'Search', 'Download', 'Profile'];

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Container(
      height: 72,
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: const Color(0xFFE7E5E2)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .10), blurRadius: 22, offset: const Offset(0, 5))],
      ),
      child: Row(
        children: List.generate(5, (i) => Expanded(
          child: GestureDetector(
            onTap: () => onChanged(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              padding: const EdgeInsets.symmetric(vertical: 3),
              decoration: BoxDecoration(
                color: index == i && i != 2 ? _gold : Colors.transparent,
                borderRadius: BorderRadius.circular(18),
                boxShadow: index == i && i != 2 ? [BoxShadow(color: _gold.withValues(alpha: .25), blurRadius: 12)] : [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (i == 2)
                    Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(color: _ink, shape: BoxShape.circle, boxShadow: [BoxShadow(color: _gold.withValues(alpha: .25), blurRadius: 12)]),
                      child: const Icon(Icons.search_rounded, size: 23, color: _gold),
                    )
                  else
                    Icon(icons[i], size: 21, color: index == i ? Colors.white : const Color(0xFF68707D)),
                  if (i != 2) ...[
                    const SizedBox(height: 3),
                    Text(labels[i], style: TextStyle(fontSize: 10, fontWeight: index == i ? FontWeight.w800 : FontWeight.w500, color: index == i ? Colors.white : const Color(0xFF68707D))),
                  ],
                ],
              ),
            ),
          ),
        )),
      ),
    ),
  );
}

class _LibraryPage extends StatefulWidget {
  final List<MediaItem> items; final ValueChanged<MediaItem> onTap;
  const _LibraryPage({required this.items, required this.onTap});
  @override State<_LibraryPage> createState() => _LibraryPageState();
}
class _LibraryPageState extends State<_LibraryPage> {
  String filter = 'All';
  @override Widget build(BuildContext context) {
    final items = widget.items.where((e) => filter == 'All' || filter == 'Watchlist' || (filter == 'Movies' ? e.mediaType != 'tv' : e.mediaType == 'tv')).toList();
    return SafeArea(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.fromLTRB(22,18,22,12), child: Row(children: [const Expanded(child: Text('My Library', style: TextStyle(color: _ink, fontSize: 26, fontWeight: FontWeight.w900))), IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded, color: _ink))])),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Row(children: ['All','Movies','Series','Watchlist'].map((s) => Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text(s), selected: filter == s, onSelected: (_) => setState(() => filter = s), selectedColor: _gold, backgroundColor: const Color(0xFFEDEEF2), labelStyle: TextStyle(color: filter == s ? Colors.white : _ink, fontWeight: FontWeight.w700)))).toList())),
      const SizedBox(height: 14),
      Expanded(child: items.isEmpty ? _EmptyState(icon: Icons.movie_filter_outlined, title: 'Your library is waiting', subtitle: 'Save movies and series to build your personal collection.') : GridView.builder(padding: const EdgeInsets.fromLTRB(18,4,18,20), itemCount: items.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: .57, crossAxisSpacing: 12, mainAxisSpacing: 14), itemBuilder: (_,i) => _PosterTile(item: items[i], onTap: () => widget.onTap(items[i])))),
    ]));
  }
}

class _SearchPage extends StatefulWidget {
  final ValueChanged<MediaItem> onTap;
  const _SearchPage({required this.onTap});
  @override State<_SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<_SearchPage> {
  final controller = TextEditingController();
  final service = TmdbService();
  List<MediaItem> results = [];
  bool busy = false;

  Future<void> search(String query) async {
    if (query.trim().isEmpty) return;
    setState(() => busy = true);
    try {
      final found = await service.search(query);
      if (mounted) setState(() => results = found);
    } catch (_) {
      if (mounted) setState(() => results = []);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  void dispose() { controller.dispose(); service.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Container(
      color: _ink,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
          child: Row(children: [
            const Expanded(child: Text('Discover', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900))),
            IconButton(onPressed: () => search(controller.text), icon: const Icon(Icons.tune, color: Colors.white70)),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: TextField(
            controller: controller,
            onSubmitted: search,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, color: Colors.white70),
              hintText: 'Search movies, series...',
              hintStyle: const TextStyle(color: Colors.white54),
              filled: true,
              fillColor: const Color(0xFF242A36),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: BorderSide.none),
              suffixIcon: IconButton(onPressed: () => search(controller.text), icon: const Icon(Icons.arrow_forward, color: _gold)),
            ),
          ),
        ),
        if (results.isEmpty)
          _DiscoverSuggestions(onSearch: (value) { controller.text = value; search(value); })
        else if (busy)
          const Expanded(child: Center(child: CircularProgressIndicator(color: _gold)))
        else
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: results.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: .56, crossAxisSpacing: 12, mainAxisSpacing: 14),
              itemBuilder: (_, i) => _PosterTile(item: results[i], onTap: () => widget.onTap(results[i]), dark: true),
            ),
          ),
      ]),
    ),
  );
}

class _DiscoverSuggestions extends StatelessWidget {
  final ValueChanged<String> onSearch;
  const _DiscoverSuggestions({required this.onSearch});
  @override
  Widget build(BuildContext context) => Expanded(
    child: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Popular searches', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Wrap(spacing: 9, runSpacing: 10, children: ['Dune', 'John Wick', 'Marvel', 'Netflix', 'Batman', 'Interstellar'].map((value) => ActionChip(
          label: Text(value), backgroundColor: const Color(0xFF303746), labelStyle: const TextStyle(color: Colors.white), onPressed: () => onSearch(value),
        )).toList()),
        const SizedBox(height: 30),
        const Text('Explore genres', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        Wrap(spacing: 10, runSpacing: 10, children: ['⚔️ Action', '🎭 Drama', '😃 Comedy', '🪐 Sci-Fi', '🕵️ Thriller', '🐉 Fantasy'].map((value) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(color: const Color(0xFF1C2431), borderRadius: BorderRadius.circular(16), border: Border.all(color: _gold.withValues(alpha: .25))),
          child: Text(value, style: const TextStyle(color: Colors.white)),
        )).toList()),
      ]),
    ),
  );
}

class _DownloadsPage extends StatelessWidget { const _DownloadsPage(); @override Widget build(BuildContext context)=>SafeArea(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Padding(padding:EdgeInsets.fromLTRB(22,20,22,14),child:Text('Downloads',style:TextStyle(color:_ink,fontSize:26,fontWeight:FontWeight.w900))),const Expanded(child:_EmptyState(icon:Icons.download_for_offline_outlined,title:'Nothing downloaded yet',subtitle:'Your offline movies and episodes will appear here.'))])); }

class _ProfilePage extends StatelessWidget { final int savedCount; final VoidCallback onSettings; const _ProfilePage({required this.savedCount,required this.onSettings}); @override Widget build(BuildContext context)=>SafeArea(child:SingleChildScrollView(padding:const EdgeInsets.fromLTRB(20,18,20,24),child:Column(children:[Row(mainAxisAlignment:MainAxisAlignment.end,children:[IconButton(onPressed:onSettings,icon:const Icon(Icons.settings,color:_ink))]),const CircleAvatar(radius:48,backgroundColor:_ink,child:Icon(Icons.person,color:_gold,size:48)),const SizedBox(height:12),const Text('Mohammad Abdollahi',style:TextStyle(color:_ink,fontSize:21,fontWeight:FontWeight.w900)),const SizedBox(height:4),Row(mainAxisAlignment:MainAxisAlignment.center,children:[const Text('Premium Member',style:TextStyle(color:_ink,fontWeight:FontWeight.w700)),const SizedBox(width:5),Icon(Icons.workspace_premium,color:_gold,size:18)]),const SizedBox(height:20),Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:_ink,borderRadius:BorderRadius.circular(22),boxShadow:[BoxShadow(color:_gold.withValues(alpha: .18),blurRadius:18)]),child:Row(children:[_Stat(value:'124h',label:'Watch Time'),_Stat(value:'48',label:'Movies'),_Stat(value:'8.4',label:'Rating') ])),const SizedBox(height:18),FilledButton(onPressed:(){},style:FilledButton.styleFrom(backgroundColor:_gold,foregroundColor:_ink,minimumSize:const Size(190,48)),child:const Text('View Activity  →',style:TextStyle(fontWeight:FontWeight.w900))),const SizedBox(height:18),_ProfileRow(icon:Icons.bookmark_border,label:'My Watchlist',value:'$savedCount items',onTap:()=>{}),_ProfileRow(icon:Icons.download_outlined,label:'Downloads',onTap:()=>{}),_ProfileRow(icon:Icons.settings_outlined,label:'Settings',onTap:onSettings),_ProfileRow(icon:Icons.help_outline,label:'Help & Support',onTap:(){}),]))); }
class _Stat extends StatelessWidget {final String value,label;const _Stat({required this.value,required this.label});@override Widget build(BuildContext context)=>Expanded(child:Column(children:[Text(value,style:const TextStyle(color:_gold,fontSize:21,fontWeight:FontWeight.w900)),Text(label,style:const TextStyle(color:Colors.white70,fontSize:10))]));}
class _ProfileRow extends StatelessWidget {final IconData icon;final String label;final String? value;final VoidCallback onTap;const _ProfileRow({required this.icon,required this.label,required this.onTap,this.value});@override Widget build(BuildContext context)=>ListTile(onTap:onTap,leading:Icon(icon,color:_gold),title:Text(label,style:const TextStyle(color:_ink,fontWeight:FontWeight.w700)),subtitle:value==null?null:Text(value!),trailing:const Icon(Icons.chevron_right,color:_ink));}

class _PosterTile extends StatelessWidget { final MediaItem item; final VoidCallback onTap; final bool dark; const _PosterTile({required this.item,required this.onTap,this.dark=false}); @override Widget build(BuildContext context){final url=item.posterPath.isEmpty?'': '${TmdbService.imageBase}w500${item.posterPath}';return GestureDetector(onTap:onTap,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Expanded(child:ClipRRect(borderRadius:BorderRadius.circular(14),child:url.isEmpty?Container(color:_ink,child:const Icon(Icons.movie,color:_gold)):Image.network(url,fit:BoxFit.cover,width:double.infinity,errorBuilder:(_,__,___)=>Container(color:_ink,child:const Icon(Icons.movie,color:_gold))))),const SizedBox(height:5),Text(item.title,maxLines:1,overflow:TextOverflow.ellipsis,style:TextStyle(color:dark?Colors.white:_ink,fontSize:11,fontWeight:FontWeight.w800)),Row(children:[const Icon(Icons.star_rounded,color:_gold,size:13),Text(item.rating.toStringAsFixed(1),style:TextStyle(color:dark?Colors.white70:_ink,fontSize:10))]) ]));} }
class _EmptyState extends StatelessWidget {final IconData icon;final String title,subtitle;const _EmptyState({required this.icon,required this.title,required this.subtitle});@override Widget build(BuildContext context)=>Center(child:Padding(padding:const EdgeInsets.all(30),child:Column(mainAxisSize:MainAxisSize.min,children:[Icon(icon,size:58,color:_gold),const SizedBox(height:14),Text(title,style:const TextStyle(color:_ink,fontSize:19,fontWeight:FontWeight.w900)),const SizedBox(height:7),Text(subtitle,textAlign:TextAlign.center,style:const TextStyle(color:Color(0xFF77808E),height:1.4))])));}
