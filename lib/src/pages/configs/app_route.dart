import 'package:firstapp/src/pages/info/info_page.dart';
import 'package:firstapp/src/pages/movie/upcoming_movie_page.dart';
import 'package:flutter/material.dart';

/// Named routes of the app. The home page is `MaterialApp.home`, so it is
/// not listed here: going "home" means popping back to the first route.
class AppRoute {
  const AppRoute._();

  static const infoRoute = 'info';
  static const upcomingMovieRoute = 'movie';

  static final Map<String, WidgetBuilder> all = {
    infoRoute: (context) => const InfoPage(),
    upcomingMovieRoute: (context) => const UpcomingMoviePage(),
  };

  /// Opens [route] on top of the home page. Any page already open above home
  /// is replaced, so the back stack never grows past one page.
  static void open(BuildContext context, String route) {
    Navigator.of(context).pushNamedAndRemoveUntil(route, (r) => r.isFirst);
  }

  /// Returns to the home page.
  static void home(BuildContext context) {
    Navigator.of(context).popUntil((r) => r.isFirst);
  }
}
