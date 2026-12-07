import 'dart:convert';

import 'package:firstapp/src/models/movie.dart';
import 'package:flutter/services.dart';

/// Loads the upcoming-movie list from a bundled JSON file.
///
/// The list is sample data. To use a real API later, replace [loadUpcoming]
/// with an HTTP call; the page does not need to change.
class MovieService {
  const MovieService({AssetBundle? bundle}) : _bundle = bundle;

  static const assetPath = 'assets/data/movies.json';

  final AssetBundle? _bundle;

  Future<List<Movie>> loadUpcoming() async {
    final raw = await (_bundle ?? rootBundle).loadString(assetPath);
    final list = jsonDecode(raw) as List<dynamic>;
    final movies = list
        .map((e) => Movie.fromJson(e as Map<String, dynamic>))
        .toList();
    movies.sort((a, b) => a.releaseDate.compareTo(b.releaseDate));
    return movies;
  }
}
