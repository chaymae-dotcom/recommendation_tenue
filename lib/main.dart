import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/styles_screen.dart';
import 'screens/recommend_screen.dart';
import 'screens/conseils_screen.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tenue App',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: SplashScreen(), //  Splash au démarrage
    );
  }
}

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Future.delayed(Duration(seconds: 5)), // durée du splash
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            backgroundColor: Colors.deepPurple,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.checkroom, size: 90, color: Colors.white),
                  SizedBox(height: 20),
                  Text(
                    "Tenue App",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return TenueApp(); //  Après 2 secondes → app principale
      },
    );
  }
}

class TenueApp extends StatefulWidget {
  @override
  State<TenueApp> createState() => _TenueAppState();
}

class _TenueAppState extends State<TenueApp> {
  int currentIndex = 0;

  //  On passe une fonction à HomeScreen pour "Commencer"
  late List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = [
      HomeScreen(
        onCommencer: () {
          setState(() {
            currentIndex = 2; //  Aller à l’onglet "Recommander"
          });
        },
      ),
      StylesScreen(),
      RecommendScreen(),
      ConseilsScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
          BottomNavigationBarItem(icon: Icon(Icons.style), label: "Styles"),
          BottomNavigationBarItem(
            icon: Icon(Icons.checkroom),
            label: "Recommander",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lightbulb),
            label: "Conseils",
          ),
        ],
      ),
    );
  }
}
