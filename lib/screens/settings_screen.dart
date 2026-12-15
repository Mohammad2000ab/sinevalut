import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/cinevault_theme.dart';
import '../services/tmdb_service.dart';
import 'package:url_launcher/url_launcher.dart';

class AppLanguage {
  final String code;
  final String englishName;
  final String nativeName;
  const AppLanguage(this.code, this.englishName, this.nativeName);
}

const List<AppLanguage> worldLanguages = [
  AppLanguage('aa', 'Afar', 'Afaraf'),
  AppLanguage('ab', 'Abkhazian', 'Аҧсуа'),
  AppLanguage('ae', 'Avestan', 'Avesta'),
  AppLanguage('af', 'Afrikaans', 'Afrikaans'),
  AppLanguage('ak', 'Akan', 'Akan'),
  AppLanguage('am', 'Amharic', 'አማርኛ'),
  AppLanguage('an', 'Aragonese', 'Aragonés'),
  AppLanguage('ar', 'Arabic', 'العربية'),
  AppLanguage('as', 'Assamese', 'অসমীয়া'),
  AppLanguage('av', 'Avaric', 'Авар мацӀ'),
  AppLanguage('ay', 'Aymara', 'Aymar aru'),
  AppLanguage('az', 'Azerbaijani', 'Azərbaycanca'),
  AppLanguage('ba', 'Bashkir', 'Башҡортса'),
  AppLanguage('be', 'Belarusian', 'Беларуская'),
  AppLanguage('bg', 'Bulgarian', 'Български'),
  AppLanguage('bh', 'Bihari', 'भोजपुरी'),
  AppLanguage('bi', 'Bislama', 'Bislama'),
  AppLanguage('bm', 'Bambara', 'Bamanankan'),
  AppLanguage('bn', 'Bengali', 'বাংলা'),
  AppLanguage('bo', 'Tibetan', 'བོད་སྐད་'),
  AppLanguage('br', 'Breton', 'Brezhoneg'),
  AppLanguage('bs', 'Bosnian', 'Bosanski'),
  AppLanguage('ca', 'Catalan', 'Català'),
  AppLanguage('ce', 'Chechen', 'Нохчийн мотт'),
  AppLanguage('ch', 'Chamorro', 'Chamoru'),
  AppLanguage('co', 'Corsican', 'Corsu'),
  AppLanguage('cr', 'Cree', 'ᓀᐦᐃᔭᐍᐏᐣ'),
  AppLanguage('cs', 'Czech', 'Čeština'),
  AppLanguage('cu', 'Church Slavic', 'Словѣньскъ'),
  AppLanguage('cv', 'Chuvash', 'Чӑвашла'),
  AppLanguage('cy', 'Welsh', 'Cymraeg'),
  AppLanguage('da', 'Danish', 'Dansk'),
  AppLanguage('de', 'German', 'Deutsch'),
  AppLanguage('dv', 'Divehi', 'ދިވެހި'),
  AppLanguage('dz', 'Dzongkha', 'རྫོང་ཁ'),
  AppLanguage('ee', 'Ewe', 'Eʋegbe'),
  AppLanguage('el', 'Greek', 'Ελληνικά'),
  AppLanguage('en', 'English', 'English'),
  AppLanguage('eo', 'Esperanto', 'Esperanto'),
  AppLanguage('es', 'Spanish', 'Español'),
  AppLanguage('et', 'Estonian', 'Eesti'),
  AppLanguage('eu', 'Basque', 'Euskara'),
  AppLanguage('fa', 'Persian', 'فارسی'),
  AppLanguage('ff', 'Fulah', 'Fulfulde'),
  AppLanguage('fi', 'Finnish', 'Suomi'),
  AppLanguage('fj', 'Fijian', 'Vosa Vakaviti'),
  AppLanguage('fo', 'Faroese', 'Føroyskt'),
  AppLanguage('fr', 'French', 'Français'),
  AppLanguage('fy', 'Western Frisian', 'Frysk'),
  AppLanguage('ga', 'Irish', 'Gaeilge'),
  AppLanguage('gd', 'Scottish Gaelic', 'Gàidhlig'),
  AppLanguage('gl', 'Galician', 'Galego'),
  AppLanguage('gn', 'Guarani', "Avañe'ẽ"),
  AppLanguage('gu', 'Gujarati', 'ગુજરાતી'),
  AppLanguage('gv', 'Manx', 'Gaelg'),
  AppLanguage('ha', 'Hausa', 'Hausa'),
  AppLanguage('he', 'Hebrew', 'עברית'),
  AppLanguage('hi', 'Hindi', 'हिन्दी'),
  AppLanguage('ho', 'Hiri Motu', 'Hiri Motu'),
  AppLanguage('hr', 'Croatian', 'Hrvatski'),
  AppLanguage('ht', 'Haitian Creole', 'Kreyòl ayisyen'),
  AppLanguage('hu', 'Hungarian', 'Magyar'),
  AppLanguage('hy', 'Armenian', 'Հայերեն'),
  AppLanguage('hz', 'Herero', 'Otjiherero'),
  AppLanguage('ia', 'Interlingua', 'Interlingua'),
  AppLanguage('id', 'Indonesian', 'Bahasa Indonesia'),
  AppLanguage('ie', 'Interlingue', 'Interlingue'),
  AppLanguage('ig', 'Igbo', 'Asụsụ Igbo'),
  AppLanguage('ii', 'Sichuan Yi', 'ꆈꌠꉙ'),
  AppLanguage('ik', 'Inupiaq', 'Iñupiaq'),
  AppLanguage('io', 'Ido', 'Ido'),
  AppLanguage('is', 'Icelandic', 'Íslenska'),
  AppLanguage('it', 'Italian', 'Italiano'),
  AppLanguage('iu', 'Inuktitut', 'ᐃᓄᒃᑎᑐᑦ'),
  AppLanguage('ja', 'Japanese', '日本語'),
  AppLanguage('jv', 'Javanese', 'Basa Jawa'),
  AppLanguage('ka', 'Georgian', 'ქართული'),
  AppLanguage('kg', 'Kongo', 'Kikongo'),
  AppLanguage('ki', 'Kikuyu', 'Gĩkũyũ'),
  AppLanguage('kj', 'Kuanyama', 'Kuanyama'),
  AppLanguage('kk', 'Kazakh', 'Қазақша'),
  AppLanguage('kl', 'Kalaallisut', 'Kalaallisut'),
  AppLanguage('km', 'Khmer', 'ខ្មែរ'),
  AppLanguage('kn', 'Kannada', 'ಕನ್ನಡ'),
  AppLanguage('ko', 'Korean', '한국어'),
  AppLanguage('kr', 'Kanuri', 'Kanuri'),
  AppLanguage('ks', 'Kashmiri', 'कॉशुर'),
  AppLanguage('ku', 'Kurdish', 'Kurdî'),
  AppLanguage('kv', 'Komi', 'Коми'),
  AppLanguage('kw', 'Cornish', 'Kernewek'),
  AppLanguage('ky', 'Kyrgyz', 'Кыргызча'),
  AppLanguage('la', 'Latin', 'Latina'),
  AppLanguage('lb', 'Luxembourgish', 'Lëtzebuergesch'),
  AppLanguage('lg', 'Ganda', 'Luganda'),
  AppLanguage('li', 'Limburgish', 'Limburgs'),
  AppLanguage('ln', 'Lingala', 'Lingála'),
  AppLanguage('lo', 'Lao', 'ລາວ'),
  AppLanguage('lt', 'Lithuanian', 'Lietuvių'),
  AppLanguage('lu', 'Luba-Katanga', 'Tshiluba'),
  AppLanguage('lv', 'Latvian', 'Latviešu'),
  AppLanguage('mg', 'Malagasy', 'Malagasy'),
  AppLanguage('mh', 'Marshallese', 'Kajin M̧ajeļ'),
  AppLanguage('mi', 'Māori', 'Te Reo Māori'),
  AppLanguage('mk', 'Macedonian', 'Македонски'),
  AppLanguage('ml', 'Malayalam', 'മലയാളം'),
  AppLanguage('mn', 'Mongolian', 'Монгол'),
  AppLanguage('mr', 'Marathi', 'मराठी'),
  AppLanguage('ms', 'Malay', 'Bahasa Melayu'),
  AppLanguage('mt', 'Maltese', 'Malti'),
  AppLanguage('my', 'Burmese', 'မြန်မာ'),
  AppLanguage('na', 'Nauru', 'Dorerin Naoero'),
  AppLanguage('nb', 'Norwegian Bokmål', 'Norsk bokmål'),
  AppLanguage('nd', 'North Ndebele', 'isiNdebele'),
  AppLanguage('ne', 'Nepali', 'नेपाली'),
  AppLanguage('ng', 'Ndonga', 'Owambo'),
  AppLanguage('nl', 'Dutch', 'Nederlands'),
  AppLanguage('nn', 'Norwegian Nynorsk', 'Norsk nynorsk'),
  AppLanguage('no', 'Norwegian', 'Norsk'),
  AppLanguage('nr', 'South Ndebele', 'isiNdebele'),
  AppLanguage('nv', 'Navajo', 'Diné bizaad'),
  AppLanguage('ny', 'Chichewa', 'Chichewa'),
  AppLanguage('oc', 'Occitan', 'Occitan'),
  AppLanguage('oj', 'Ojibwa', 'ᐊᓂᔑᓈᐯᒧᐎᓐ'),
  AppLanguage('om', 'Oromo', 'Afaan Oromoo'),
  AppLanguage('or', 'Odia', 'ଓଡ଼ିଆ'),
  AppLanguage('os', 'Ossetian', 'Ирон'),
  AppLanguage('pa', 'Punjabi', 'ਪੰਜਾਬੀ'),
  AppLanguage('pi', 'Pali', 'पालि'),
  AppLanguage('pl', 'Polish', 'Polski'),
  AppLanguage('ps', 'Pashto', 'پښتو'),
  AppLanguage('pt', 'Portuguese', 'Português'),
  AppLanguage('qu', 'Quechua', 'Runa Simi'),
  AppLanguage('rm', 'Romansh', 'Rumantsch'),
  AppLanguage('rn', 'Kirundi', 'Ikirundi'),
  AppLanguage('ro', 'Romanian', 'Română'),
  AppLanguage('ru', 'Russian', 'Русский'),
  AppLanguage('rw', 'Kinyarwanda', 'Ikinyarwanda'),
  AppLanguage('sa', 'Sanskrit', 'संस्कृतम्'),
  AppLanguage('sc', 'Sardinian', 'Sardu'),
  AppLanguage('sd', 'Sindhi', 'سنڌي'),
  AppLanguage('se', 'Northern Sami', 'Davvisámegiella'),
  AppLanguage('sg', 'Sango', 'Sängö'),
  AppLanguage('si', 'Sinhala', 'සිංහල'),
  AppLanguage('sk', 'Slovak', 'Slovenčina'),
  AppLanguage('sl', 'Slovenian', 'Slovenščina'),
  AppLanguage('sm', 'Samoan', 'Gagana Sāmoa'),
  AppLanguage('sn', 'Shona', 'ChiShona'),
  AppLanguage('so', 'Somali', 'Soomaali'),
  AppLanguage('sq', 'Albanian', 'Shqip'),
  AppLanguage('sr', 'Serbian', 'Српски'),
  AppLanguage('ss', 'Swati', 'SiSwati'),
  AppLanguage('st', 'Southern Sotho', 'Sesotho'),
  AppLanguage('su', 'Sundanese', 'Basa Sunda'),
  AppLanguage('sv', 'Swedish', 'Svenska'),
  AppLanguage('sw', 'Swahili', 'Kiswahili'),
  AppLanguage('ta', 'Tamil', 'தமிழ்'),
  AppLanguage('te', 'Telugu', 'తెలుగు'),
  AppLanguage('tg', 'Tajik', 'Тоҷикӣ'),
  AppLanguage('th', 'Thai', 'ไทย'),
  AppLanguage('ti', 'Tigrinya', 'ትግርኛ'),
  AppLanguage('tk', 'Turkmen', 'Türkmençe'),
  AppLanguage('tl', 'Tagalog', 'Tagalog'),
  AppLanguage('tn', 'Tswana', 'Setswana'),
  AppLanguage('to', 'Tongan', 'Lea fakatonga'),
  AppLanguage('tr', 'Turkish', 'Türkçe'),
  AppLanguage('ts', 'Tsonga', 'itsonga'),
  AppLanguage('tt', 'Tatar', 'Татарча'),
  AppLanguage('tw', 'Twi', 'Twi'),
  AppLanguage('ty', 'Tahitian', 'Reo Tahiti'),
  AppLanguage('ug', 'Uyghur', 'ئۇيغۇرچە'),
  AppLanguage('uk', 'Ukrainian', 'Українська'),
  AppLanguage('ur', 'Urdu', 'اردو'),
  AppLanguage('uz', 'Uzbek', 'Oʻzbekcha'),
  AppLanguage('ve', 'Venda', 'Tshivenḓa'),
  AppLanguage('vi', 'Vietnamese', 'Tiếng Việt'),
  AppLanguage('vo', 'Volapük', 'Volapük'),
  AppLanguage('wa', 'Walloon', 'Walon'),
  AppLanguage('wo', 'Wolof', 'Wolof'),
  AppLanguage('xh', 'Xhosa', 'isiXhosa'),
  AppLanguage('yi', 'Yiddish', 'ייִדיש'),
  AppLanguage('yo', 'Yoruba', 'Yorùbá'),
  AppLanguage('za', 'Zhuang', 'Saɯ cueŋƅ'),
  AppLanguage('zh', 'Chinese', '中文'),
  AppLanguage('zu', 'Zulu', 'isiZulu'),
];


class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabs;
  final _apiController = TextEditingController();
  final _languageSearch = TextEditingController();
  String _languageCode = 'en';
  String _languageQuery = '';
  bool _apiVisible = false;
  bool _testing = false;
  bool? _apiOk;
  String _apiMessage = 'Add your TMDB API key to connect CineVault to the catalogue.';

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 3, vsync: this);
    _loadPreferences();
    _languageSearch.addListener(() => setState(() => _languageQuery = _languageSearch.text.trim().toLowerCase()));
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _languageCode = prefs.getString('app_language_code') ?? 'en';
      _apiController.text = TmdbService.apiKey;
    });
  }

  Future<void> _saveApiKey() async {
    final key = _apiController.text.trim();
    await TmdbService.configure(key);
    if (!mounted) return;
    setState(() { _apiOk = null; _apiMessage = key.isEmpty ? 'API key removed from this device.' : 'API key saved on this device. Test the connection.'; });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('TMDB settings saved')));
  }

  Future<void> _testApiKey() async {
    final key = _apiController.text.trim();
    if (key.isEmpty) {
      setState(() { _apiOk = false; _apiMessage = 'Enter your TMDB API key first.'; });
      return;
    }
    setState(() { _testing = true; _apiOk = null; _apiMessage = 'Checking secure connection to TMDB…'; });
    try {
      await TmdbService.testKey(key);
      await TmdbService.configure(key);
      if (!mounted) return;
      setState(() { _apiOk = true; _apiMessage = 'Connection successful. CineVault can now load movies and series.'; });
    } catch (e) {
      if (!mounted) return;
      setState(() { _apiOk = false; _apiMessage = 'Connection failed. Check the key and your internet/VPN connection.'; });
    } finally { if (mounted) setState(() => _testing = false); }
  }

  Future<void> _selectLanguage(AppLanguage language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_language_code', language.code);
    if (!mounted) return;
    setState(() => _languageCode = language.code);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${language.nativeName} saved. Full interface translation will be enabled as localization files are added.')));
  }

  @override
  void dispose() {
    _tabs.dispose(); _apiController.dispose(); _languageSearch.dispose(); super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = CineVaultThemeController.instance.selected;
    return Scaffold(
      body: SafeArea(child: Column(children: [
        Padding(padding: const EdgeInsets.fromLTRB(20, 18, 20, 14), child: Row(children: [
          Container(width: 46, height: 46, decoration: BoxDecoration(gradient: LinearGradient(colors: [p.primary, p.accent]), borderRadius: BorderRadius.circular(15)), child: Icon(Icons.tune_rounded, color: p.background, size: 25)),
          const SizedBox(width: 13),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('CONTROL CENTER', style: TextStyle(fontSize: 10, letterSpacing: 2.2, color: Colors.white54, fontWeight: FontWeight.w800)), SizedBox(height: 3), Text('Settings', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900))])),
          IconButton(onPressed: () => Navigator.maybePop(context), icon: const Icon(Icons.close_rounded)),
        ])),
        Container(margin: const EdgeInsets.fromLTRB(18, 0, 18, 14), padding: const EdgeInsets.all(5), decoration: BoxDecoration(color: p.surface, borderRadius: BorderRadius.circular(17), border: Border.all(color: Colors.white.withValues(alpha: .07))), child: TabBar(
          controller: _tabs, dividerColor: Colors.transparent, indicatorSize: TabBarIndicatorSize.tab,
          indicator: BoxDecoration(gradient: LinearGradient(colors: [p.primary.withValues(alpha: .28), p.secondary.withValues(alpha: .16)]), borderRadius: BorderRadius.circular(12), border: Border.all(color: p.primary.withValues(alpha: .35))),
          labelColor: p.primary, unselectedLabelColor: Colors.white54, labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800), tabs: const [Tab(icon: Icon(Icons.auto_awesome_rounded, size: 17), text: 'Appearance'), Tab(icon: Icon(Icons.language_rounded, size: 17), text: 'Language'), Tab(icon: Icon(Icons.api_rounded, size: 17), text: 'API Setup')],
        )),
        Expanded(child: TabBarView(controller: _tabs, children: [_appearanceTab(p), _languageTab(p), _apiTab(p)])),
      ])),
    );
  }

  Widget _sectionIntro(CineVaultPalette p, String eyebrow, String title, String subtitle, IconData icon) => Container(
    margin: const EdgeInsets.fromLTRB(18, 5, 18, 18), padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [p.surface, p.background]), borderRadius: BorderRadius.circular(22), border: Border.all(color: p.primary.withValues(alpha: .2))),
    child: Row(children: [Container(width: 45, height: 45, decoration: BoxDecoration(color: p.primary.withValues(alpha: .13), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: p.primary)), const SizedBox(width: 13), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(eyebrow.toUpperCase(), style: TextStyle(color: p.primary, fontSize: 9, letterSpacing: 1.8, fontWeight: FontWeight.w900)), const SizedBox(height: 4), Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)), const SizedBox(height: 3), Text(subtitle, style: const TextStyle(color: Colors.white60, fontSize: 11))]))]),
  );

  Widget _appearanceTab(CineVaultPalette p) => AnimatedBuilder(animation: CineVaultThemeController.instance, builder: (context, _) {
    final selected = CineVaultThemeController.instance.selectedId;
    return ListView(padding: const EdgeInsets.only(bottom: 28), children: [
      _sectionIntro(p, 'Personalize your cinema', 'Choose your visual world', 'Every style changes the layout, cards, navigation and atmosphere.', Icons.palette_rounded),
      Padding(padding: const EdgeInsets.fromLTRB(20, 0, 20, 12), child: Row(children: [const Text('DESIGN COLLECTION', style: TextStyle(fontSize: 10, letterSpacing: 1.7, color: Colors.white60, fontWeight: FontWeight.w900)), const Spacer(), Text('${cineVaultPalettes.length} ORIGINAL STYLES', style: TextStyle(fontSize: 9, color: p.primary, fontWeight: FontWeight.w900))])),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: cineVaultPalettes.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.12, crossAxisSpacing: 12, mainAxisSpacing: 12), itemBuilder: (context, i) {
        final theme = cineVaultPalettes[i]; final active = selected == theme.id;
        return InkWell(borderRadius: BorderRadius.circular(19), onTap: () => CineVaultThemeController.instance.select(theme.id), child: AnimatedContainer(duration: const Duration(milliseconds: 260), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: theme.background, borderRadius: BorderRadius.circular(_themeRadius(theme.layout)), border: Border.all(color: active ? theme.primary : Colors.white.withValues(alpha: .13), width: active ? 2 : 1), boxShadow: active ? [BoxShadow(color: theme.primary.withValues(alpha: .17), blurRadius: 18)] : []), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Expanded(child: Text(theme.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900))), if (active) Icon(Icons.verified_rounded, color: theme.primary, size: 17)]),
          const SizedBox(height: 8), Expanded(child: _themePreview(theme)),
          const SizedBox(height: 7), Text(_layoutName(theme.layout), style: TextStyle(color: theme.primary, fontSize: 10, fontWeight: FontWeight.w900)),
          Text(theme.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white54, fontSize: 9)),
        ])));
      })),
      const SizedBox(height: 18),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: _infoCard(p, Icons.check_circle_outline_rounded, 'Live theme preview', 'Selecting a design updates the app theme immediately and saves your choice on this device.')),
    ]);
  });

  Widget _themePreview(CineVaultPalette p) {
    final layout = p.layout;
    final radius = _themeRadius(layout);

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: p.secondary.withValues(alpha: .25)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 19,
                height: 5,
                decoration: BoxDecoration(
                  color: p.primary,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              const SizedBox(width: 5),
              Expanded(child: Container(height: 4, color: Colors.white12)),
              Icon(Icons.more_horiz, size: 12, color: p.secondary),
            ],
          ),
          const SizedBox(height: 7),
          if (layout == 'compact_list' || layout == 'minimal_list')
            ...List.generate(
              3,
              (i) => Expanded(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 4),
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: p.background,
                    borderRadius: BorderRadius.circular(
                      layout == 'minimal_list' ? 2 : 6,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 15,
                        decoration: BoxDecoration(
                          color: p.secondary.withValues(alpha: .65),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Container(height: 4, color: Colors.white24),
                      ),
                      Icon(Icons.chevron_right, size: 10, color: p.primary),
                    ],
                  ),
                ),
              ),
            )
          else if (layout == 'neon_grid' ||
              layout == 'cyber_grid' ||
              layout == 'clean_grid')
            Expanded(
              child: Row(
                children: List.generate(
                  layout == 'cyber_grid' ? 2 : 3,
                  (i) => Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        color: p.secondary.withValues(alpha: .35 + i * .12),
                        borderRadius: BorderRadius.circular(radius),
                        border: Border.all(
                          color: p.primary.withValues(alpha: .5),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            )
          else ...[
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      p.secondary.withValues(alpha: .75),
                      p.background,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(radius),
                ),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Container(
                    width: 40,
                    height: 5,
                    margin: const EdgeInsets.all(6),
                    color: p.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),
            Row(
              children: List.generate(
                4,
                (i) => Expanded(
                  child: Container(
                    height: 13,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: p.secondary.withValues(alpha: .25 + i * .1),
                      borderRadius: BorderRadius.circular(radius),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  double _themeRadius(String layout) => layout == 'minimal_list' || layout == 'cyber_grid' ? 4 : layout == 'editorial' ? 22 : layout == 'ticket' ? 9 : 13;
  String _layoutName(String l) => {'cinematic':'Cinematic hero + rails','neon_grid':'Neon poster grid','clean_grid':'Clean discovery grid','spotlight':'Spotlight feature layout','compact_list':'Editorial compact list','editorial':'Soft editorial cards','cyber_grid':'Angular cyber layout','wide_cards':'Wide panorama cards','minimal_list':'Minimal monochrome list','ticket':'Cinema ticket layout'}[l] ?? 'Signature layout';

  Widget _languageTab(CineVaultPalette p) {
    final filtered = worldLanguages.where((e) => _languageQuery.isEmpty || e.englishName.toLowerCase().contains(_languageQuery) || e.nativeName.toLowerCase().contains(_languageQuery) || e.code == _languageQuery).toList();
    final current = worldLanguages.firstWhere((e) => e.code == _languageCode, orElse: () => worldLanguages.first);
    return Column(children: [
      _sectionIntro(p, 'Global experience', 'Your language', 'Choose a preferred language for the CineVault interface.', Icons.translate_rounded),
      Container(margin: const EdgeInsets.fromLTRB(18, 0, 18, 14), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: p.surface, borderRadius: BorderRadius.circular(17), border: Border.all(color: p.primary.withValues(alpha: .35))), child: Row(children: [Icon(Icons.public, color: p.primary), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('CURRENT SELECTION', style: TextStyle(fontSize: 9, color: Colors.white54, letterSpacing: 1.3)), Text('${current.nativeName}  ·  ${current.englishName}', style: const TextStyle(fontWeight: FontWeight.w800))])), Text(current.code.toUpperCase(), style: TextStyle(color: p.primary, fontWeight: FontWeight.w900))])),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: TextField(controller: _languageSearch, decoration: InputDecoration(hintText: 'Search languages…', prefixIcon: const Icon(Icons.search), filled: true, fillColor: p.surface, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none)))),
      Padding(padding: const EdgeInsets.fromLTRB(20, 12, 20, 7), child: Row(children: [Text('${filtered.length} LANGUAGES', style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.w900)), const Spacer(), const Text('ISO 639 catalogue', style: TextStyle(color: Colors.white38, fontSize: 10))])),
      Expanded(child: ListView.separated(padding: const EdgeInsets.fromLTRB(16, 0, 16, 20), itemCount: filtered.length, separatorBuilder: (_, __) => Divider(height: 1, color: Colors.white.withValues(alpha: .06)), itemBuilder: (context, i) {
        final lang = filtered[i]; final active = lang.code == _languageCode;
        return ListTile(onTap: () => _selectLanguage(lang), leading: Container(width: 40, height: 40, alignment: Alignment.center, decoration: BoxDecoration(color: active ? p.primary.withValues(alpha: .16) : p.surface, borderRadius: BorderRadius.circular(12)), child: Text(lang.code.toUpperCase(), style: TextStyle(color: p.primary, fontSize: 10, fontWeight: FontWeight.w900))), title: Text(lang.nativeName, textDirection: _isRtl(lang.code) ? TextDirection.rtl : TextDirection.ltr, style: const TextStyle(fontWeight: FontWeight.w700)), subtitle: Text(lang.englishName, style: const TextStyle(color: Colors.white54, fontSize: 11)), trailing: active ? Icon(Icons.check_circle, color: p.primary) : const Icon(Icons.circle_outlined, color: Colors.white24));
      }))
    ]);
  }

  Widget _apiTab(CineVaultPalette p) => ListView(padding: const EdgeInsets.only(bottom: 28), children: [
    _sectionIntro(p, 'Content connection', 'TMDB API configuration', 'Connect your own The Movie Database key to load live titles and artwork.', Icons.hub_rounded),
    Container(margin: const EdgeInsets.symmetric(horizontal: 18), padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: p.surface, borderRadius: BorderRadius.circular(22), border: Border.all(color: Colors.white.withValues(alpha: .08))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [const Icon(Icons.vpn_key_rounded), const SizedBox(width: 9), const Expanded(child: Text('API KEY', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2, fontSize: 12))), Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5), decoration: BoxDecoration(color: TmdbService.isConfigured ? Colors.green.withValues(alpha: .15) : Colors.orange.withValues(alpha: .13), borderRadius: BorderRadius.circular(20)), child: Text(TmdbService.isConfigured ? 'CONFIGURED' : 'NOT CONNECTED', style: TextStyle(color: TmdbService.isConfigured ? Colors.greenAccent : Colors.orangeAccent, fontSize: 9, fontWeight: FontWeight.w900)))]),
      const SizedBox(height: 14),
      TextField(controller: _apiController, obscureText: !_apiVisible, autocorrect: false, enableSuggestions: false, decoration: InputDecoration(hintText: 'Paste your TMDB API key', filled: true, fillColor: p.background, prefixIcon: const Icon(Icons.key_rounded), suffixIcon: IconButton(onPressed: () => setState(() => _apiVisible = !_apiVisible), icon: Icon(_apiVisible ? Icons.visibility_off : Icons.visibility)), border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: Colors.white.withValues(alpha: .1))), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: Colors.white.withValues(alpha: .1))))),
      const SizedBox(height: 12),
      Row(children: [Expanded(child: OutlinedButton.icon(onPressed: _testing ? null : _testApiKey, icon: _testing ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.wifi_tethering_rounded), label: const Text('TEST CONNECTION'), style: OutlinedButton.styleFrom(foregroundColor: p.primary, side: BorderSide(color: p.primary.withValues(alpha: .5)), padding: const EdgeInsets.symmetric(vertical: 14)))), const SizedBox(width: 9), Expanded(child: FilledButton.icon(onPressed: _saveApiKey, icon: const Icon(Icons.save_rounded), label: const Text('SAVE KEY'), style: FilledButton.styleFrom(backgroundColor: p.primary, foregroundColor: p.background, padding: const EdgeInsets.symmetric(vertical: 14))))]),
      const SizedBox(height: 14),
      Container(width: double.infinity, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: (_apiOk == true ? Colors.green : _apiOk == false ? Colors.red : p.background).withValues(alpha: .18), borderRadius: BorderRadius.circular(12)), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(_apiOk == true ? Icons.check_circle : _apiOk == false ? Icons.error_outline : Icons.info_outline, color: _apiOk == true ? Colors.greenAccent : _apiOk == false ? Colors.redAccent : p.primary, size: 18), const SizedBox(width: 8), Expanded(child: Text(_apiMessage, style: const TextStyle(fontSize: 11, color: Colors.white70)))])),
    ])),
    const SizedBox(height: 14),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: _infoCard(p, Icons.open_in_new_rounded, 'Get a free TMDB API key', 'Create an account at themoviedb.org, open your account settings, then choose API to request an API key.', action: TextButton(onPressed: () => _openTmdb(), child: Text('OPEN TMDB', style: TextStyle(color: p.primary, fontWeight: FontWeight.w900))))),
    const SizedBox(height: 12),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: _infoCard(p, Icons.shield_outlined, 'Security note', 'This starter stores the key locally on this device. For a public production release, route requests through a backend proxy; a key embedded in a client app can be extracted.')),
  ]);

  Future<void> _openTmdb() async {
    final uri = Uri.parse('https://www.themoviedb.org/settings/api');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Widget _infoCard(CineVaultPalette p, IconData icon, String title, String body, {Widget? action}) => Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: p.surface.withValues(alpha: .7), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white.withValues(alpha: .07))), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: p.primary, size: 20), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)), const SizedBox(height: 4), Text(body, style: const TextStyle(color: Colors.white60, fontSize: 10, height: 1.4)), if (action != null) action]))]));

  bool _isRtl(String code) => const {'ar', 'fa', 'he', 'ps', 'sd', 'ug', 'ur'}.contains(code);
}
