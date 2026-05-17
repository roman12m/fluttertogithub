import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Game {
  final String name;
  final String imageUrl;
  final String genre;
  final String downloadUrl;

  Game({
    required this.name,
    required this.imageUrl,
    required this.genre,
    required this.downloadUrl,
  });
}

List<Game> myGames = [
  Game(
    name: "Chess",
    imageUrl:
        "https://images.pexels.com/photos/1040157/pexels-photo-1040157.jpeg?auto=compress&cs=tinysrgb&w=800",
    genre: "Strategy & Mind Game",
    downloadUrl: "https://play.google.com/store/apps/details?id=com.chess",
  ),
  Game(
    name: "Ludo King",
    imageUrl:
        "https://images.unsplash.com/photo-1611891487122-207579d67d98?q=80&w=600&auto=format&fit=crop",
    genre: "Board Game",
    downloadUrl: "https://play.google.com/store/apps/details?id=com.ludo.king",
  ),
  Game(
    name: "Solitaire (Card Game)",
    imageUrl:
        "https://images.pexels.com/photos/279009/pexels-photo-279009.jpeg?auto=compress&cs=tinysrgb&w=800",
    genre: "Card Game",
    downloadUrl:
        "https://play.google.com/store/apps/details?id=com.solitaire.card",
  ),
  
  Game(
    name: "PUBG Mobile",
    imageUrl:
        "https://images.unsplash.com/photo-1552820728-8b83bb6b773f?q=80&w=600&auto=format&fit=crop",
    genre: "Battle Royale",
    downloadUrl: "https://play.google.com/store/apps/details?id=com.tencent.ig",
  ),
  
  Game(
    name: "Free Fire",
    imageUrl:
        "https://images.unsplash.com/photo-1542751371-adc38448a05e?q=80&w=600&auto=format&fit=crop",
    genre: "Battle Royale",
    downloadUrl:
        "https://play.google.com/store/apps/details?id=com.dts.freefireth",
  ),
  Game(
    name: "Asphalt 9",
    imageUrl:
        "https://images.unsplash.com/photo-1511512578047-dfb367046420?q=80&w=600&auto=format&fit=crop",
    genre: "Racing",
    downloadUrl:
        "https://play.google.com/store/apps/details?id=com.gameloft.android.ANMP.GloftA9HM",
  ),
];

class GameSuggestionPage extends StatelessWidget {
  const GameSuggestionPage({super.key});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Suggested Games"),
        backgroundColor: Colors.orange.shade600,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 20),
        itemCount: myGames.length,
        itemBuilder: (context, index) {
          final game = myGames[index];
          return Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 550),
              width: MediaQuery.of(context).size.width * 0.9,
              margin: const EdgeInsets.only(bottom: 25),
              child: Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      game.imageUrl,
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  game.name,
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  game.genre,
                                  style: TextStyle(
                                      color: Colors.grey[600], fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () => _launchURL(game.downloadUrl),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 12),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            child: const Text("Install"),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
