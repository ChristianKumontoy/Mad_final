// lib/models/movie_model.dart

class Movie {
  final String id;
  final String title;
  final String posterUrl;
  final String synopsis;
  final double rating;
  final List<String> genres;
  final int durationMinutes;

  Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.synopsis,
    required this.rating,
    required this.genres,
    required this.durationMinutes,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      posterUrl: json['poster_url'] ?? json['posterUrl'] ?? '',
      synopsis: json['synopsis'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      genres: List<String>.from(json['genres'] ?? []),
      durationMinutes: json['duration_minutes'] ?? json['durationMinutes'] ?? 0,
    );
  }
}

// dummyMovies removed