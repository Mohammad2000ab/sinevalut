import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/cinevault_theme.dart';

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


class _ThemePicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: CineVaultThemeController.instance,
      builder: (context, _) {
        final controller = CineVaultThemeController.instance;
        final current = controller.selected;
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: current.primary.withOpacity(.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Icon(Icons.palette_rounded, color: current.primary),
                const SizedBox(width: 9),
                const Expanded(child: Text('Appearance & Themes',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900))),
                Text('10 THEMES', style: TextStyle(
                  color: current.primary, fontSize: 10, fontWeight: FontWeight.w900)),
              ]),
              const SizedBox(height: 5),
              Text('Current: ${current.name} · ${current.subtitle}',
                style: const TextStyle(color: Colors.white60, fontSize: 11)),
              const SizedBox(height: 12),
              SizedBox(
                height: 108,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: cineVaultPalettes.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final p = cineVaultPalettes[index];
                    final selected = p.id == controller.selectedId;
                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => controller.select(p.id),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        width: 112,
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: p.background,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: selected ? p.primary : Colors.white.withOpacity(.12),
                            width: selected ? 2 : 1,
                          ),
                          boxShadow: selected ? [
                            BoxShadow(color: p.primary.withOpacity(.18), blurRadius: 12)
                          ] : [],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(children: [
                              _dot(p.primary), const SizedBox(width: 4),
                              _dot(p.secondary), const SizedBox(width: 4),
                              _dot(p.accent),
                              const Spacer(),
                              if (selected) Icon(Icons.check_circle, color: p.primary, size: 16),
                            ]),
                            const Spacer(),
                            Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white,
                                fontWeight: FontWeight.w800, fontSize: 11)),
                            const SizedBox(height: 3),
                            Text(p.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white60, fontSize: 9)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _dot(Color color) => Container(
    width: 12, height: 12,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _search = TextEditingController();
  String _selectedCode = 'en';
  String _query = '';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadLanguage();
    _search.addListener(() => setState(() => _query = _search.text.trim().toLowerCase()));
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _selectedCode = prefs.getString('app_language_code') ?? 'en';
      _loading = false;
    });
  }

  Future<void> _selectLanguage(AppLanguage language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_language_code', language.code);
    if (!mounted) return;
    setState(() => _selectedCode = language.code);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${language.nativeName} selected')),
    );
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = worldLanguages.where((language) {
      final q = _query;
      return q.isEmpty ||
          language.englishName.toLowerCase().contains(q) ||
          language.nativeName.toLowerCase().contains(q) ||
          language.code.toLowerCase() == q;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xFF2A1C45), Color(0xFF151020)],
                ),
                border: Border.all(color: CineVaultThemeController.instance.selected.primary.withOpacity(.35)),
              ),
              child: Row(children: [
                const Icon(Icons.translate_rounded, color: Color(0xFFFFC94A), size: 32),
                const SizedBox(width: 13),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('App Language', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 4),
                    Text(
                      _loading ? 'Loading preference...' : 'Selected: ${_languageByCode(_selectedCode).nativeName}',
                      style: const TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                )),
                const Icon(Icons.public_rounded, color: Colors.white38, size: 26),
              ]),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
            child: _ThemePicker(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: TextField(
              controller: _search,
              decoration: InputDecoration(
                hintText: 'Search by language name or native script',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: const Color(0xFF171426),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 15, 20, 8),
            child: Text(
              '${filtered.length} languages · ISO language catalogue',
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 20),
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const Divider(height: 1, color: Colors.white10),
              itemBuilder: (context, index) {
                final language = filtered[index];
                final selected = language.code == _selectedCode;
                return ListTile(
                  onTap: () => _selectLanguage(language),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  leading: Container(
                    width: 42, height: 42,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0x33FFC94A)
                          : const Color(0xFF211735),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Text(language.code.toUpperCase(),
                      style: const TextStyle(
                        color: Color(0xFFFFC94A),
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                      )),
                  ),
                  title: Text(language.nativeName,
                    textDirection: _isRtl(language.code) ? TextDirection.rtl : TextDirection.ltr,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  subtitle: Text('${language.englishName} · ${language.code}',
                    style: const TextStyle(color: Colors.white54, fontSize: 11)),
                  trailing: selected
                      ? const Icon(Icons.check_circle_rounded, color: Color(0xFFFFC94A))
                      : const Icon(Icons.circle_outlined, color: Colors.white24),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  AppLanguage _languageByCode(String code) =>
      worldLanguages.firstWhere((e) => e.code == code, orElse: () => worldLanguages.first);

  bool _isRtl(String code) => const {'ar', 'fa', 'he', 'ps', 'sd', 'ug', 'ur'}.contains(code);
}
