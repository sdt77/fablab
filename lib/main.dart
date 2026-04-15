import 'package:fablab/pages/Acquired.dart';
import 'package:fablab/pages/Composants.dart';
import 'package:fablab/pages/blogs.dart';
import 'package:fablab/pages/madeinicam.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const Fablab());
}

class Fablab extends StatefulWidget {
  const Fablab({super.key});

  @override
  State<Fablab> createState() => _FablabState();
}

class _FablabState extends State<Fablab> {
  int _currentIndex = 0; // Index pour la navigation

  // Méthode pour mettre à jour l'index de navigation
  void setCurrentIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  final List<Widget> _screens = [
    BlogsPage(),
    Composants(),
    Madeinicam(),
    Acquired(),
  ];

  final List<BottomNavigationBarItem> _bottomNavItems = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined),
      label: 'Blogs',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.library_books_rounded),
      label: 'Composants',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.inventory_outlined),
      label: 'MadeinIcam',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.shopping_bag_outlined),
      label: 'Acquired',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fablab Gestionnaire',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF2596BE),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          color: Colors.white,
        ),
      ),
      home: Scaffold(
        body: _screens[_currentIndex],
        // Barre de navigation inférieure
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: setCurrentIndex, // Changement d'onglet
          selectedItemColor: Color(0xFF2596BE),
          unselectedItemColor: Colors.black,
          iconSize: 30,
          backgroundColor: Colors.white, // Couleur de fond de la barre de navigation
          type: BottomNavigationBarType.fixed, // Fixe le type pour éviter les problèmes d'affichage
          items: _bottomNavItems,
        ),
      ),
    );
  }
}