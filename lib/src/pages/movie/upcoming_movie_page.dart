import 'package:firstapp/src/models/movie.dart';
import 'package:firstapp/src/services/movie_service.dart';
import 'package:flutter/material.dart';

class UpcomingMoviePage extends StatefulWidget {
  const UpcomingMoviePage({super.key, this.service = const MovieService()});

  final MovieService service;

  @override
  State<UpcomingMoviePage> createState() => _UpcomingMoviePageState();
}

class _UpcomingMoviePageState extends State<UpcomingMoviePage> {
  late Future<List<Movie>> _movies;

  @override
  void initState() {
    super.initState();
    _movies = widget.service.loadUpcoming();
  }

  void _reload() {
    setState(() => _movies = widget.service.loadUpcoming());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upcoming Movies')),
      body: FutureBuilder<List<Movie>>(
        future: _movies,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Could not load movies.'),
                  const SizedBox(height: 12),
                  FilledButton(onPressed: _reload, child: const Text('Retry')),
                ],
              ),
            );
          }
          final movies = snapshot.data ?? const <Movie>[];
          if (movies.isEmpty) {
            return const Center(child: Text('No upcoming movies.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: movies.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, i) => MovieCard(movie: movies[i]),
          );
        },
      ),
    );
  }
}

class MovieCard extends StatelessWidget {
  const MovieCard({super.key, required this.movie});

  final Movie movie;

  String get _date {
    final d = movie.releaseDate;
    return '${d.day.toString().padLeft(2, '0')}/'
        '${d.month.toString().padLeft(2, '0')}/${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(movie.title, style: text.titleMedium)),
                const Icon(Icons.star, color: Colors.amber, size: 18),
                const SizedBox(width: 4),
                Text(movie.rating.toStringAsFixed(1)),
              ],
            ),
            const SizedBox(height: 4),
            Text('${movie.genre} · Release $_date', style: text.bodySmall),
            const SizedBox(height: 8),
            Text(movie.overview),
          ],
        ),
      ),
    );
  }
}
