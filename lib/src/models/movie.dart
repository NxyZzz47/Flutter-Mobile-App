/// One upcoming movie shown on the Movie page.
class Movie {
  const Movie({
    required this.title,
    required this.genre,
    required this.releaseDate,
    required this.rating,
    required this.overview,
  });

  factory Movie.fromJson(Map<String, dynamic> json) => Movie(
    title: json['title'] as String,
    genre: json['genre'] as String,
    releaseDate: DateTime.parse(json['releaseDate'] as String),
    rating: (json['rating'] as num).toDouble(),
    overview: json['overview'] as String,
  );

  final String title;
  final String genre;
  final DateTime releaseDate;
  final double rating;
  final String overview;
}
