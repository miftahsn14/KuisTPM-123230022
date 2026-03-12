import 'package:flutter/material.dart';
import '../models/game_data.dart';

class gameDetailPage extends StatelessWidget {
  final GameStore game;
  const gameDetailPage({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("game Details"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // gambarnyah
            Image.network(
              game.imageUrls,
              width: double.infinity,
              height: 400,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // nama n rilis
                  Text(
                    "${game.name} (${game.releaseDate})",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Tag: ${game.tags}",
                    style: TextStyle(fontSize: 16, color: Colors.grey, fontStyle: FontStyle.italic),
                  ),
                  Divider(height: 30),
                  
                  // about game
                  Text("About", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text(game.about, textAlign: TextAlign.justify),
                  SizedBox(height: 20),

                  // review
                  _buildInfoRow("Rata-rata Review", game.reviewAverage),
                  _buildInfoRow("Jumlah review", game.reviewCount), 
                  SizedBox(height: 25), 

                  // harga
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center, 
                    children: [
                      Icon(Icons.price_change, color: Colors.orange, size: 32),
                      SizedBox(width: 8),
                      Text(
                        "Price ${game.price}",
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.0),
      child: RichText(
        text: TextSpan(
          style: TextStyle(color: Colors.black, fontSize: 14),
          children: [
            TextSpan(text: "$label: ", style: TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}