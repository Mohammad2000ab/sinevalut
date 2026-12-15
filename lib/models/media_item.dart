class MediaItem {
  final int id;
  final String title;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final String mediaType;
  final double rating;
  final String releaseDate;

  const MediaItem({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.mediaType,
    required this.rating,
    required this.releaseDate,
  });

  factory MediaItem.fromJson(Map<String, dynamic> json, {String? forcedType}) {
    return MediaItem(
      id: json['id'] as int? ?? 0,
      title: (json['title'] ?? json['name'] ?? 'Untitled').toString(),
      overview: (json['overview'] ?? '').toString(),
      posterPath: (json['poster_path'] ?? '').toString(),
      backdropPath: (json['backdrop_path'] ?? '').toString(),
      mediaType: forcedType ?? (json['media_type'] ?? 'movie').toString(),
      rating: (json['vote_average'] as num?)?.toDouble() ?? 0,
      releaseDate: (json['release_date'] ?? json['first_air_date'] ?? '').toString(),
    );
  }
}
