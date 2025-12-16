import 'package:flutter/material.dart';

class ConseilsScreen extends StatelessWidget {
  final List<Map<String, String>> conseils = [
    {
      "titre": "Selon la météo",
      "texte":
          "☀️ Ensoleillé : privilégiez les couleurs claires et les tissus légers.\n"
          "🌧️ Pluvieux : optez pour des matières imperméables et des chaussures fermées.\n"
          "❄️ Froid : superposez plusieurs couches et choisissez des matières chaudes.",
    },
    {
      "titre": "Selon les couleurs",
      "texte":
          "🎨 Associez des couleurs complémentaires (bleu/orange, rouge/vert).\n"
          "⚫ Noir et blanc : combinaison élégante et intemporelle.\n"
          "🌈 Évitez de mélanger plus de 3 couleurs fortes.",
    },
    {
      "titre": "Selon votre style",
      "texte":
          "👟 Casual : restez simple et confortable.\n"
          "👗 Élégant : misez sur des pièces structurées et des accessoires raffinés.\n"
          "🧢 Streetwear : jouez avec les volumes et les couleurs.",
    },
    {
      "titre": "Astuces générales",
      "texte":
          " Choisissez des vêtements adaptés à votre morphologie.\n"
          " Accessoirisez pour donner du caractère à votre tenue.\n"
          " Portez des vêtements dans lesquels vous vous sentez bien.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Conseils Mode"), centerTitle: true),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: conseils.length,
        itemBuilder: (context, index) {
          final item = conseils[index];
          return Card(
            elevation: 4,
            margin: EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["titre"]!,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    item["texte"]!,
                    style: TextStyle(fontSize: 16, height: 1.4),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
