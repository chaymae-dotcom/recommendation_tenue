import 'package:flutter/material.dart';
import '../main.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback? onCommencer;

  const HomeScreen({Key? key, this.onCommencer}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Recommandation de Tenue'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.checkroom, size: 100, color: Colors.deepPurple),
            SizedBox(height: 20),
            Text(
              "Bienvenue dans votre assistant de tenue",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Choisissez votre style et la météo,\n"
              "et nous vous recommandons une tenue adaptée.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: onCommencer,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text("Commencer", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
