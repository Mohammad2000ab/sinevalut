import 'package:flutter/material.dart';
import '../models/media_item.dart';
import '../services/tmdb_service.dart';

const _gold = Color(0xFFD99A25);
const _ink = Color(0xFF11141D);
const _paper = Color(0xFFF7F7FA);

class HomeScreen extends StatefulWidget {
  final ValueChanged<MediaItem> onItemTap;
  final VoidCallback onLibraryTap;
  const HomeScreen({super.key, required this.onItemTap, required this.onLibraryTap});
  @override State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  final _service = TmdbService();
  late Future<List<MediaItem>> _trending, _movies, _tv;
  @override void initState(){super.initState();_load();TmdbService.configRevision.addListener(_reload);}
  void _load(){_trending=_service.trending();_movies=_service.popularMovies();_tv=_service.popularTv();}
  void _reload(){if(mounted)setState(_load);}
  @override void dispose(){TmdbService.configRevision.removeListener(_reload);_service.dispose();super.dispose();}
  @override Widget build(BuildContext context)=>Scaffold(backgroundColor:_paper,body:SafeArea(child:RefreshIndicator(color:_gold,onRefresh:()async{setState(_load);await Future.wait([_trending,_movies,_tv]);},child:CustomScrollView(slivers:[
    SliverToBoxAdapter(child:_header()),
    SliverToBoxAdapter(child:FutureBuilder<List<MediaItem>>(future:_trending,builder:(context,s)=>_hero(s.data?.isNotEmpty==true?s.data!.first:null))),
    SliverToBoxAdapter(child:FutureBuilder<List<MediaItem>>(future:_trending,builder:(context,s)=>_section('Trending Now',s.data??const[],s.connectionState!=ConnectionState.done))),
    SliverToBoxAdapter(child:FutureBuilder<List<MediaItem>>(future:_movies,builder:(context,s)=>_section('Popular Movies',s.data??const[],s.connectionState!=ConnectionState.done))),
    SliverToBoxAdapter(child:FutureBuilder<List<MediaItem>>(future:_tv,builder:(context,s)=>_section('Popular Series',s.data??const[],s.connectionState!=ConnectionState.done))),
    SliverToBoxAdapter(child:_continueWatching()),
    const SliverToBoxAdapter(child:SizedBox(height:24)),
  ]))));

  Widget _header()=>Padding(padding:const EdgeInsets.fromLTRB(20,12,18,14),child:Row(children:[
    Container(width:40,height:40,clipBehavior:Clip.antiAlias,decoration:BoxDecoration(color:_ink,borderRadius:BorderRadius.circular(13),boxShadow:[BoxShadow(color:_gold.withValues(alpha: .25),blurRadius:10)]),child:Image.asset('assets/icon/cinevault_icon.png',fit:BoxFit.cover,errorBuilder:(_,__,___)=>const Icon(Icons.play_arrow_rounded,color:_gold,size:31))),
    const SizedBox(width:9),const Text('Cine',style:TextStyle(color:_ink,fontSize:23,fontWeight:FontWeight.w900)),const Text('Vault',style:TextStyle(color:_gold,fontSize:23,fontWeight:FontWeight.w900)),
    const Spacer(),IconButton(onPressed:widget.onLibraryTap,icon:const Icon(Icons.notifications_none_rounded,color:_ink)),const CircleAvatar(radius:17,backgroundColor:_ink,child:Icon(Icons.person,color:_gold,size:20)),
  ]));

  Widget _hero(MediaItem? item){
    final backdrop=item?.backdropPath??'';final url=backdrop.isEmpty?'':'${TmdbService.imageBase}w1280$backdrop';
    return Container(height:390,margin:const EdgeInsets.fromLTRB(12,0,12,18),clipBehavior:Clip.antiAlias,decoration:BoxDecoration(borderRadius:BorderRadius.circular(30),border:Border.all(color:_gold.withValues(alpha: .55),width:1.2),boxShadow:[BoxShadow(color:_gold.withValues(alpha: .14),blurRadius:20,offset:const Offset(0,8))]),child:Stack(fit:StackFit.expand,children:[
      if(url.isNotEmpty)Image.network(url,fit:BoxFit.cover,errorBuilder:(_,__,___)=>_heroFallback()) else _heroFallback(),
      const DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Color(0x22000000),Color(0x33000000),Color(0xE6000000)],stops:[0,.38,1]))),
      Positioned(left:18,top:18,child:Container(padding:const EdgeInsets.symmetric(horizontal:12,vertical:6),decoration:BoxDecoration(color:_gold,borderRadius:BorderRadius.circular(20)),child:const Row(children:[Icon(Icons.star,size:13,color:_ink),SizedBox(width:4),Text('Popular',style:TextStyle(color:_ink,fontWeight:FontWeight.w900,fontSize:11))]))),
      Positioned(left:20,right:20,bottom:25,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(item?.title??'The Last Horizon',maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(color:Colors.white,fontSize:27,fontWeight:FontWeight.w900,height:1.08,shadows:[Shadow(color:Colors.black54,blurRadius:8)])),
        const SizedBox(height:7),Text('${item?.mediaType=='tv'?'Series':'Adventure'}  •  ${item?.releaseDate.isNotEmpty==true && item!.releaseDate.length>=4?item.releaseDate.substring(0,4):'2025'}',style:const TextStyle(color:Colors.white70,fontSize:12,fontWeight:FontWeight.w600)),
        const SizedBox(height:14),Row(children:[FilledButton.icon(onPressed:item==null?null:()=>widget.onItemTap(item),style:FilledButton.styleFrom(backgroundColor:Colors.white,foregroundColor:_ink,padding:const EdgeInsets.symmetric(horizontal:17,vertical:12)),icon:const Icon(Icons.play_arrow_rounded),label:const Text('Watch Now',style:TextStyle(fontWeight:FontWeight.w900))),const SizedBox(width:10),if(item!=null)IconButton(onPressed:()=>widget.onItemTap(item),style:IconButton.styleFrom(backgroundColor:Colors.black38,foregroundColor:Colors.white),icon:const Icon(Icons.info_outline))]),
        const SizedBox(height:10),const Row(mainAxisAlignment:MainAxisAlignment.center,children:[_Dot(active:true),_Dot(),_Dot()]),
      ])),
    ]));
  }
  Widget _heroFallback()=>Container(decoration:const BoxDecoration(gradient:LinearGradient(begin:Alignment.topLeft,end:Alignment.bottomRight,colors:[Color(0xFF243B5A),Color(0xFF101522),Color(0xFF05070C)])),child:const Center(child:Icon(Icons.movie_filter_rounded,color:Colors.white12,size:220)));

  Widget _section(String title,List<MediaItem> items,bool loading)=>Padding(padding:const EdgeInsets.only(bottom:19),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Padding(padding:const EdgeInsets.fromLTRB(20,2,18,11),child:Row(children:[const Icon(Icons.star_rounded,color:_gold,size:21),const SizedBox(width:6),Expanded(child:Text(title,style:const TextStyle(color:_ink,fontSize:18,fontWeight:FontWeight.w900))),TextButton(onPressed:(){},child:const Text('See All  ›',style:TextStyle(color:_ink,fontSize:11,fontWeight:FontWeight.w700)))])),
    if(loading&&items.isEmpty)const SizedBox(height:160,child:Center(child:CircularProgressIndicator(color:_gold,strokeWidth:2)))
    else if(items.isEmpty)Padding(padding:const EdgeInsets.symmetric(horizontal:20),child:Text(TmdbService.isConfigured?'No titles available right now.':'Add your TMDB API key in Profile → Settings → API Setup to load movies.',style:const TextStyle(color:Color(0xFF7C8490),fontSize:12)))
    else SizedBox(height:205,child:ListView.separated(padding:const EdgeInsets.symmetric(horizontal:18),scrollDirection:Axis.horizontal,itemCount:items.length.clamp(0,12).toInt(),separatorBuilder:(_,__)=>const SizedBox(width:12),itemBuilder:(context,i)=>_PosterCard(item:items[i],onTap:()=>widget.onItemTap(items[i])))),
  ]));

  Widget _continueWatching()=>Padding(padding:const EdgeInsets.fromLTRB(20,0,20,20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Row(children:[Icon(Icons.movie_creation_outlined,color:_ink),SizedBox(width:7),Text('Continue Watching',style:TextStyle(color:_ink,fontSize:18,fontWeight:FontWeight.w900)),Spacer(),Text('See All  ›',style:TextStyle(color:_ink,fontSize:11,fontWeight:FontWeight.w700))]),const SizedBox(height:12),Container(height:105,padding:const EdgeInsets.all(9),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(20),border:Border.all(color:const Color(0xFFE7E5E2)),boxShadow:[BoxShadow(color:Colors.black.withValues(alpha: .04),blurRadius:12)]),child:Row(children:[ClipRRect(borderRadius:BorderRadius.circular(13),child:Container(width:110,color:_ink,child:const Icon(Icons.movie_filter,color:_gold,size:40))),const SizedBox(width:12),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.center,children:[Text('Red Dead Redemption',style:TextStyle(color:_ink,fontWeight:FontWeight.w900,fontSize:13)),SizedBox(height:4),Text('Season 1  •  Episode 1',style:TextStyle(color:Color(0xFF77808E),fontSize:10)),SizedBox(height:12),ClipRRect(borderRadius:BorderRadius.all(Radius.circular(9)),child:LinearProgressIndicator(value:.68,minHeight:5,backgroundColor:Color(0xFFE7E7EA),color:_gold))])),const SizedBox(width:8),const CircleAvatar(backgroundColor:_ink,child:Icon(Icons.play_arrow,color:Colors.white))]))]));
}

class _Dot extends StatelessWidget{final bool active;const _Dot({this.active=false});@override Widget build(BuildContext context)=>Container(width:active?17:7,height:7,margin:const EdgeInsets.symmetric(horizontal:3),decoration:BoxDecoration(color:active?_gold:Colors.white70,borderRadius:BorderRadius.circular(8)));}
class _PosterCard extends StatelessWidget{final MediaItem item;final VoidCallback onTap;const _PosterCard({required this.item,required this.onTap});@override Widget build(BuildContext context){final url=item.posterPath.isEmpty?'':'${TmdbService.imageBase}w500${item.posterPath}';return GestureDetector(onTap:onTap,child:SizedBox(width:126,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Expanded(child:Container(decoration:BoxDecoration(borderRadius:BorderRadius.circular(15),boxShadow:[BoxShadow(color:Colors.black.withValues(alpha: .13),blurRadius:8,offset:const Offset(0,4))]),child:ClipRRect(borderRadius:BorderRadius.circular(15),child:url.isEmpty?Container(color:_ink,child:const Icon(Icons.movie,color:_gold)):Image.network(url,fit:BoxFit.cover,width:126,errorBuilder:(_,__,___)=>Container(color:_ink,child:const Icon(Icons.movie,color:_gold)))))),const SizedBox(height:6),Text(item.title,maxLines:1,overflow:TextOverflow.ellipsis,style:const TextStyle(color:_ink,fontSize:11,fontWeight:FontWeight.w900)),Row(children:[const Icon(Icons.star_rounded,color:_gold,size:14),Text(item.rating.toStringAsFixed(1),style:const TextStyle(color:_ink,fontSize:10,fontWeight:FontWeight.w700))])])));}}
