import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CineVaultPalette {
  final String id;
  final String name;
  final String subtitle;
  final Color background;
  final Color surface;
  final Color primary;
  final Color secondary;
  final Color accent;
  final String layout;
  const CineVaultPalette({
    required this.id, required this.name, required this.subtitle,
    required this.background, required this.surface, required this.primary,
    required this.secondary, required this.accent, required this.layout,
  });

  ThemeData toTheme() {
    final scheme = ColorScheme.dark(
      primary: primary,
      secondary: secondary,
      surface: surface,
      onPrimary: const Color(0xFF090910),
      onSecondary: Colors.white,
      onSurface: Colors.white,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: scheme,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: primary.withValues(alpha: .22),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surface,
        contentTextStyle: const TextStyle(color: Colors.white),
      ),
      dividerColor: Colors.white.withValues(alpha: .09),
    );
  }
}

const List<CineVaultPalette> cineVaultPalettes = [
  CineVaultPalette(id:'midnight_gold', name:'Midnight Gold', subtitle:'Classic cinematic luxury',
    background:Color(0xFF080812), surface:Color(0xFF171426), primary:Color(0xFFFFC94A), secondary:Color(0xFF9B5CFF), accent:Color(0xFFFF8A3D), layout:'cinematic'),
  CineVaultPalette(id:'neon_purple', name:'Neon Galaxy', subtitle:'Electric purple and ultraviolet',
    background:Color(0xFF090516), surface:Color(0xFF1B1030), primary:Color(0xFFC56BFF), secondary:Color(0xFF6D5BFF), accent:Color(0xFFFF4FD8), layout:'neon_grid'),
  CineVaultPalette(id:'arctic_blue', name:'Arctic Blue', subtitle:'Cold, clean and futuristic',
    background:Color(0xFF06111D), surface:Color(0xFF102438), primary:Color(0xFF58D7FF), secondary:Color(0xFF397BFF), accent:Color(0xFFB5F1FF), layout:'clean_grid'),
  CineVaultPalette(id:'crimson', name:'Crimson Cinema', subtitle:'Deep red movie-theatre mood',
    background:Color(0xFF15070C), surface:Color(0xFF2A101A), primary:Color(0xFFFF526B), secondary:Color(0xFFB51E45), accent:Color(0xFFFFB15C), layout:'spotlight'),
  CineVaultPalette(id:'emerald', name:'Emerald Noir', subtitle:'Elegant dark green atmosphere',
    background:Color(0xFF06120F), surface:Color(0xFF10251E), primary:Color(0xFF55D6A0), secondary:Color(0xFF168B72), accent:Color(0xFFC7F36B), layout:'compact_list'),
  CineVaultPalette(id:'rose_gold', name:'Rose Gold', subtitle:'Soft rose with warm metallic tones',
    background:Color(0xFF160D13), surface:Color(0xFF2A1924), primary:Color(0xFFFFA6B8), secondary:Color(0xFFC77A9C), accent:Color(0xFFFFD1A8), layout:'editorial'),
  CineVaultPalette(id:'cyberpunk', name:'Cyberpunk', subtitle:'High-energy neon contrast',
    background:Color(0xFF090914), surface:Color(0xFF19172A), primary:Color(0xFFFF4FCB), secondary:Color(0xFF00E5FF), accent:Color(0xFFE7FF4F), layout:'cyber_grid'),
  CineVaultPalette(id:'ocean', name:'Ocean Teal', subtitle:'Calm deep-sea tones',
    background:Color(0xFF061315), surface:Color(0xFF102629), primary:Color(0xFF4DE0D0), secondary:Color(0xFF258FA5), accent:Color(0xFFB4FFF4), layout:'wide_cards'),
  CineVaultPalette(id:'silver', name:'Silver Screen', subtitle:'Minimal monochrome cinema',
    background:Color(0xFF0B0D11), surface:Color(0xFF1B2028), primary:Color(0xFFE3E9F2), secondary:Color(0xFF8D9AAF), accent:Color(0xFFB9C8D9), layout:'minimal_list'),
  CineVaultPalette(id:'sunset', name:'Sunset Ember', subtitle:'Warm amber and burning orange',
    background:Color(0xFF170B08), surface:Color(0xFF2A1711), primary:Color(0xFFFFA044), secondary:Color(0xFFE85D35), accent:Color(0xFFFFD36E), layout:'ticket'),
];

class CineVaultThemeController extends ChangeNotifier {
  CineVaultThemeController._();
  static final CineVaultThemeController instance = CineVaultThemeController._();
  String _selectedId = 'midnight_gold';
  String get selectedId => _selectedId;
  CineVaultPalette get selected => cineVaultPalettes.firstWhere(
    (p) => p.id == _selectedId, orElse: () => cineVaultPalettes.first);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _selectedId = prefs.getString('cinevault_theme_id') ?? 'midnight_gold';
    notifyListeners();
  }

  Future<void> select(String id) async {
    if (!cineVaultPalettes.any((p) => p.id == id)) return;
    _selectedId = id;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('cinevault_theme_id', id);
  }
}
