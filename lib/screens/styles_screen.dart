import 'package:flutter/material.dart';

class StylesScreen extends StatelessWidget {
  final List<Map<String, String>> styles = [
    {
      "name": "Casual",
      "image": "assets/images/casual.png",
      "desc": "Style simple et confortable pour tous les jours.",
    },
    {
      "name": "Sport",
      "image": "assets/images/sport.png",
      "desc": "Idéal pour l’activité physique et le confort.",
    },
    {
      "name": "Élégant",
      "image": "assets/images/elegant.png",
      "desc": "Tenues chic pour occasions spéciales.",
    },
    {
      "name": "Streetwear",
      "image": "assets/images/streetwear.png",
      "desc": "Mode urbaine moderne et tendance.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Collection de Styles"), centerTitle: true),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: styles.length,
        itemBuilder: (context, index) {
          final style = styles[index];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    style["image"]!,
                    height: 120,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  style["name"]!,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    style["desc"]!,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
