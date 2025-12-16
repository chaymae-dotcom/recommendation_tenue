import 'package:flutter/material.dart';

class RecommendScreen extends StatefulWidget {
  @override
  State<RecommendScreen> createState() => _RecommendScreenState();
}

class _RecommendScreenState extends State<RecommendScreen> {
  String? selectedStyle;
  String? selectedWeather;
  String recommendation = "";

  final List<String> styles = ["Casual", "Sport", "Élégant", "Streetwear"];

  final List<String> weathers = ["Ensoleillé", "Froid", "Pluvieux", "Tempéré"];

  String genererRecommendation(String? style, String? meteo) {
    if (style == null || meteo == null) {
      return "Veuillez choisir un style et une météo.";
    }

    // Logique simple de recommandation
    if (style == "Casual" && meteo == "Ensoleillé") {
      return "T-shirt clair + Jean + Sneakers blanches + Lunettes de soleil.";
    } else if (style == "Casual" && meteo == "Froid") {
      return "Pull en laine + Jean + Manteau léger + Bottines.";
    } else if (style == "Sport" && meteo == "Ensoleillé") {
      return "Short de sport + T-shirt respirant + Chaussures de running.";
    } else if (style == "Sport" && meteo == "Pluvieux") {
      return "Jogging + Sweat à capuche + Coupe-vent + Chaussures imperméables.";
    } else if (style == "Élégant" && meteo == "Froid") {
      return "Manteau long + Robe chic ou chemise + pantalon habillé + Chaussures en cuir.";
    } else if (style == "Élégant" && meteo == "Ensoleillé") {
      return "Robe légère ou chemise blanche + pantalon beige + Mocassins.";
    } else if (style == "Streetwear" && meteo == "Tempéré") {
      return "Sweat oversize + Pantalon cargo + Baskets stylées + Casquette.";
    } else if (style == "Streetwear" && meteo == "Pluvieux") {
      return "Veste coupe-vent + Hoodie + Jean + Baskets montantes.";
    }

    // Par défaut
    return "Jean + haut confortable adapté à la météo + chaussures assorties.";
  }

  void onRecommend() {
    setState(() {
      recommendation = genererRecommendation(selectedStyle, selectedWeather);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Choisir une tenue")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "1. Choisissez votre style",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: selectedStyle,
              hint: Text("Sélectionner un style"),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
              ),
              items: styles.map((style) {
                return DropdownMenuItem(value: style, child: Text(style));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedStyle = value;
                });
              },
            ),

            SizedBox(height: 30),

            Text(
              "2. Choisissez la météo",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: selectedWeather,
              hint: Text("Sélectionner la météo"),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
              ),
              items: weathers.map((meteo) {
                return DropdownMenuItem(value: meteo, child: Text(meteo));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedWeather = value;
                });
              },
            ),

            SizedBox(height: 30),

            Center(
              child: ElevatedButton.icon(
                onPressed: onRecommend,
                icon: Icon(Icons.search),
                label: Text("Recommander une tenue"),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ),

            SizedBox(height: 30),

            if (recommendation.isNotEmpty)
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.checkroom, color: Colors.deepPurple, size: 40),
                      SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Tenue recommandée",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              recommendation,
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
