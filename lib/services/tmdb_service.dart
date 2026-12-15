import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/media_item.dart';

class TmdbService {
  // Supply the key at build/run time:
  // flutter run --dart-define=TMDB_API_KEY=YOUR_KEY
  static String _apiKey = const String.fromEnvironment('TMDB_API_KEY');
  static final ValueNotifier<int> configRevision = ValueNotifier<int>(0);
  static String get apiKey => _apiKey;
  static bool get isConfigured => _apiKey.trim().isNotEmpty;

  static Future<void> loadSavedKey() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('tmdb_api_key');
    if (saved != null && saved.trim().isNotEmpty) _apiKey = saved.trim();
  }

  static Future<void> configure(String key) async {
    _apiKey = key.trim();
    final prefs = await SharedPreferences.getInstance();
    if (_apiKey.isEmpty) {
      await prefs.remove('tmdb_api_key');
    } else {
      await prefs.setString('tmdb_api_key', _apiKey);
    }
    configRevision.value++;
  }

  static Future<void> testKey(String key) async {
    final value = key.trim();
    if (value.isEmpty) throw Exception('Missing API key');
    final uri = Uri.parse('$_base/configuration').replace(queryParameters: {'api_key': value});
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) throw Exception('TMDB rejected the key (${response.statusCode})');
  }
  static const String _base = 'https://api.themoviedb.org/3';
  static const String imageBase = 'https://image.tmdb.org/t/p/';
  final http.Client _client;

  TmdbService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<MediaItem>> trending() => _list('/trending/all/week');
  Future<List<MediaItem>> popularMovies() => _list('/movie/popular');
  Future<List<MediaItem>> popularTv() => _list('/tv/popular');

  Future<List<MediaItem>> search(String query) async {
    if (query.trim().isEmpty) return [];
    final results = await _list('/search/multi', extra: {'query': query});
    return results.where((e) => e.mediaType != 'person').toList();
  }

  Future<List<MediaItem>> _list(
    String path, {
    Map<String, String> extra = const {},
  }) async {
    if (!TmdbService.isConfigured) {
      throw Exception('TMDB API key is missing. Run with --dart-define=TMDB_API_KEY=YOUR_KEY');
    }
    final uri = Uri.parse('$_base$path').replace(queryParameters: {
      'api_key': _apiKey,
      'language': 'en-US',
      'page': '1',
      ...extra,
    });
    final response = await _client.get(uri).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('TMDB error ${response.statusCode}: ${response.body}');
    }
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final list = decoded['results'] as List<dynamic>? ?? [];
    return list.map((e) => MediaItem.fromJson(e as Map<String, dynamic>)).toList();
  }

  void dispose() => _client.close();
}
