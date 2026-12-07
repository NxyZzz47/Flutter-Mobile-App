import 'package:firstapp/src/pages/configs/app_route.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 1:
        AppRoute.open(context, AppRoute.infoRoute);
      case 2:
        AppRoute.open(context, AppRoute.upcomingMovieRoute);
      default:
        // Already on the home page.
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black54,
        title: const Text(
          'ThisApp Home',
          style: TextStyle(color: Colors.white),
        ),
      ),
      drawer: const CommonDrawer(),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            FlutterLogo(size: 150),
            SizedBox(height: 16),
            Text(
              'MY FLUTTER DEV',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'A small Flutter app built while learning mobile development. '
              'Use the menu or the bar at the bottom to open the profile page '
              'and the list of upcoming movies.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.blue, fontSize: 18),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'INFO'),
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'MOVIE'),
        ],
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.black,
        currentIndex: 0,
        onTap: (i) => _onItemTapped(context, i),
      ),
    );
  }
}

class CommonDrawer extends StatelessWidget {
  const CommonDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const UserAccountsDrawerHeader(
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage('assets/images/isme.jpeg'),
            ),
            decoration: BoxDecoration(color: Colors.black),
            accountName: Text(
              'Thanesuan Phetnused',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text('Computer Science · SKRU'),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.black),
            title: const Text('Homepage'),
            onTap: () {
              Navigator.of(context).pop(); // close the drawer
              AppRoute.home(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Colors.black),
            title: const Text('My Info'),
            onTap: () {
              Navigator.of(context).pop();
              AppRoute.open(context, AppRoute.infoRoute);
            },
          ),
          ListTile(
            leading: const Icon(Icons.movie, color: Colors.black),
            title: const Text('Movie'),
            onTap: () {
              Navigator.of(context).pop();
              AppRoute.open(context, AppRoute.upcomingMovieRoute);
            },
          ),
        ],
      ),
    );
  }
}
