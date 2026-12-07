import 'dart:io';

import 'package:firstapp/src/app.dart';
import 'package:firstapp/src/models/movie.dart';
import 'package:firstapp/src/pages/movie/upcoming_movie_page.dart';
import 'package:firstapp/src/services/movie_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Returns sample movies without touching the asset bundle.
class _FakeMovieService extends MovieService {
  const _FakeMovieService(this.result);

  final Future<List<Movie>> Function() result;

  @override
  Future<List<Movie>> loadUpcoming() => result();
}

/// Serves asset paths straight from the project folder.
class _DiskBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    final bytes = await File(key).readAsBytes();
    return ByteData.sublistView(bytes);
  }
}

final _sample = [
  Movie(
    title: 'Test Movie',
    genre: 'Drama',
    releaseDate: DateTime(2026, 3, 6),
    rating: 7.5,
    overview: 'An overview.',
  ),
];

void main() {
  testWidgets('home page shows its title and bottom bar', (tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('ThisApp Home'), findsOneWidget);
    expect(find.text('MY FLUTTER DEV'), findsOneWidget);
    expect(find.text('INFO'), findsOneWidget);
    expect(find.text('MOVIE'), findsOneWidget);
  });

  testWidgets('bottom bar INFO opens the profile page', (tester) async {
    await tester.pumpWidget(const App());

    await tester.tap(find.text('INFO'));
    await tester.pumpAndSettle();

    expect(find.text('My Info'), findsOneWidget);
    expect(find.text('Major : Computer Science'), findsOneWidget);
  });

  testWidgets('no email address is shown anywhere', (tester) async {
    await tester.pumpWidget(const App());
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    expect(find.textContaining('@'), findsNothing);

    await tester.tap(find.text('My Info'));
    await tester.pumpAndSettle();
    expect(find.textContaining('@'), findsNothing);
  });

  testWidgets('pages do not stack up when switching', (tester) async {
    await tester.pumpWidget(const App());
    final nav = tester.state<NavigatorState>(find.byType(Navigator));

    await tester.tap(find.text('INFO'));
    await tester.pumpAndSettle();
    nav.pop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('MOVIE'));
    await tester.pumpAndSettle();

    // One back press returns straight to home.
    nav.pop();
    await tester.pumpAndSettle();
    expect(find.text('MY FLUTTER DEV'), findsOneWidget);
    expect(nav.canPop(), isFalse);
  });

  testWidgets('movie page lists movies from the service', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: UpcomingMoviePage(
          service: _FakeMovieService(() async => _sample),
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('Test Movie'), findsOneWidget);
    expect(find.text('Drama · Release 06/03/2026'), findsOneWidget);
    expect(find.text('7.5'), findsOneWidget);
  });

  testWidgets('movie page shows an error with a retry button', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: UpcomingMoviePage(
          service: _FakeMovieService(() => Future.error(Exception('offline'))),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Could not load movies.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  test('bundled movie data parses and is sorted by date', () async {
    // Reads the real assets/data/movies.json from disk.
    final movies = await MovieService(bundle: _DiskBundle()).loadUpcoming();

    expect(movies, isNotEmpty);
    for (var i = 1; i < movies.length; i++) {
      expect(
        movies[i].releaseDate.isBefore(movies[i - 1].releaseDate),
        isFalse,
      );
    }
  });

  test('Movie.fromJson reads every field', () {
    final m = Movie.fromJson({
      'title': 'A',
      'genre': 'Comedy',
      'releaseDate': '2026-05-15',
      'rating': 7,
      'overview': 'B',
    });

    expect(m.title, 'A');
    expect(m.genre, 'Comedy');
    expect(m.releaseDate, DateTime(2026, 5, 15));
    expect(m.rating, 7.0);
    expect(m.overview, 'B');
  });
}
