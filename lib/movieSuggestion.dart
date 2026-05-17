import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Movie {
  final String name;
  final String imageUrl;
  final String category;
  final String watchUrl;

  Movie({
    required this.name,
    required this.imageUrl,
    required this.category,
    required this.watchUrl,
  });
}

List<Movie> allMovies = [
  Movie(
    name: "Inception",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BMjAxMzY3NjcxNF5BMl5BanBnXkFtZTcwNTI5OTM0Mw@@._V1_.jpg",
    category: "Sci-Fi",
    watchUrl: "https://www.youtube.com/results?search_query=inception+trailer",
  ),
  Movie(
    name: "Interstellar",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BZjdkOTU3MDktN2IxOS00OGEyLWFmMjktY2FiMmZkNWIyODZiXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_.jpg",
    category: "Sci-Fi",
    watchUrl:
        "https://www.youtube.com/results?search_query=interstellar+trailer",
  ),
  Movie(
    name: "The Martian",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BMTc2MTQ3MDA1Nl5BMl5BanBnXkFtZTgwODA3OTI4NjE@._V1_.jpg",
    category: "Sci-Fi",
    watchUrl:
        "https://www.youtube.com/results?search_query=the+martian+trailer",
  ),
  Movie(
    name: "Tenet",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BMzU3YWYwNTQtZTdiMC00NjY5LTlmMTMtZDFlYTEyODBjMTk5XkEyXkFqcGdeQXVyMTkxNjUyNQ@@._V1_.jpg",
    category: "Sci-Fi",
    watchUrl: "https://www.youtube.com/results?search_query=tenet+trailer",
  ),


  Movie(
    name: "Avengers: Endgame",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BMTc5MDE2ODcwNV5BMl5BanBnXkFtZTgwMzI2NzQ2NzM@._V1_.jpg",
    category: "Avengers",
    watchUrl:
        "https://www.youtube.com/results?search_query=avengers+endgame+trailer",
  ),
  Movie(
    name: "Spider-Man: No Way Home",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BZWMyYzFjYTYtNTRjYi00OGExLWE2YzgtOGRmYjAxZTU3NzBiXkEyXkFqcGdeQXVyMzQ0MzA0NTM@._V1_.jpg",
    category: "Avengers",
    watchUrl:
        "https://www.youtube.com/results?search_query=spiderman+no+way+home+trailer",
  ),
  Movie(
    name: "Iron Man",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BMTczNTI2ODUwOF5BMl5BanBnXkFtZTcwMTU0NTIzMw@@._V1_.jpg",
    category: "Avengers",
    watchUrl: "https://www.youtube.com/results?search_query=iron+man+trailer",
  ),
  Movie(
    name: "Doctor Strange",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BNjgwNzAzNjk1Nl5BMl5BanBnXkFtZTgwMzQ2NjI1OTE@._V1_.jpg",
    category: "Avengers",
    watchUrl:
        "https://www.youtube.com/results?search_query=doctor+strange+trailer",
  ),

  
  Movie(
    name: "Attack on Titan",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BNDFjYTIxMjctYTQ2ZC00YzQ4LWE3ZmMtN2MzMWQ4NGU1YThjXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_.jpg",
    category: "Anime",
    watchUrl:
        "https://www.youtube.com/results?search_query=attack+on+titan+trailer",
  ),
  Movie(
    name: "One Punch Man",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BZjJlNzE5YzgtMGNlYy00N2UyLWEzMDgtODUxMWU5Y2VmYmMyXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_.jpg",
    category: "Anime",
    watchUrl:
        "https://www.youtube.com/results?search_query=one+punch+man+trailer",
  ),
  Movie(
    name: "Your Name",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BODRmZDVmNzYtZTk2Yi00ZDEzLThmZDMtMzliNjNiOTg2YjEBXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_.jpg",
    category: "Anime",
    watchUrl: "https://www.youtube.com/results?search_query=your+name+trailer",
  ),
  Movie(
    name: "Spirited Away",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BMjlmZmI5MDctZT2TNzAwOS00Zjk2LThmOTYtZGE5NzY5OTEwYzJiXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_.jpg",
    category: "Anime",
    watchUrl:
        "https://www.youtube.com/results?search_query=spirited+away+trailer",
  ),

  
  Movie(
    name: "3 Idiots",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BNTkyOGVjM2ItZGYxMy00MTI2LThhOTYtNmE3M2Y2YmRjZmYxXkEyXkFqcGdeQXVyNjU0OTQ0OTY@._V1_.jpg",
    category: "Comedy",
    watchUrl: "https://www.youtube.com/results?search_query=3+idiots+trailer",
  ),
  Movie(
    name: "Dangal",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BMTQ4MzQzMzM2Nl5BMl5BanBnXkFtZTgwMTQ1NzU3MDI@._V1_.jpg",
    category: "Comedy",
    watchUrl: "https://www.youtube.com/results?search_query=dangal+trailer",
  ),
  Movie(
    name: "PK",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BMTYzOTE2NjkxN15BMl5BanBnXkFtZTgwMDgzMTg0MzE@._V1_.jpg",
    category: "Comedy",
    watchUrl: "https://www.youtube.com/results?search_query=pk+trailer",
  ),

  
  Movie(
    name: "Drishyam",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BYmJhZmJlYTItZmZlNy00MGY0LWEzOTItYWVjMzUyZDFmNDU5XkEyXkFqcGdeQXVyMTExNDQ2MTI@._V1_.jpg",
    category: "Thriller",
    watchUrl: "https://www.youtube.com/results?search_query=drishyam+trailer",
  ),
  Movie(
    name: "Joker",
    imageUrl:
        "https://m.media-amazon.com/images/M/MV5BNGVjN3RkZGQtMjNkOC00ODNmLTllY2MtN2ZiMTczYmExZTI1XkEyXkFqcGdeQXVyMTkxNjUyNQ@@._V1_.jpg",
    category: "Thriller",
    watchUrl: "https://www.youtube.com/results?search_query=joker+trailer",
  ),
];

class MovieSuggestionPage extends StatelessWidget {
  const MovieSuggestionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {
        "name": "Science Fiction",
        "icon": Icons.rocket_launch,
        "color": Colors.blue,
        "id": "Sci-Fi"
      },
      {
        "name": "Avengers Universe",
        "icon": Icons.shield,
        "color": Colors.red,
        "id": "Avengers"
      },
      {
        "name": "Anime",
        "icon": Icons.animation,
        "color": Colors.pink,
        "id": "Anime"
      },
      {
        "name": "Comedy & Drama",
        "icon": Icons.emoji_emotions,
        "color": Colors.orange,
        "id": "Comedy"
      },
      {
        "name": "Thriller",
        "icon": Icons.theater_comedy,
        "color": Colors.deepPurple,
        "id": "Thriller"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Movie Categories"),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        color: Colors.grey[100],
        child: ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            var cat = categories[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 20),
              elevation: 4,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: cat['color'].withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(cat['icon'], color: cat['color'], size: 30),
                ),
                title: Text(
                  cat['name'],
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                trailing: const Icon(Icons.arrow_forward_ios,
                    size: 18, color: Colors.grey),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MovieListPage(
                        categoryName: cat['name'],
                        categoryID: cat['id'],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class MovieListPage extends StatelessWidget {
  final String categoryName;
  final String categoryID;

  const MovieListPage(
      {super.key, required this.categoryName, required this.categoryID});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredMovies =
        allMovies.where((m) => m.category == categoryID).toList();

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(categoryName),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 20),
        itemCount: filteredMovies.length,
        itemBuilder: (context, index) {
          final movie = filteredMovies[index];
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
                  children: [
                    Image.network(
                      movie.imageUrl,
                      height: 300,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 300,
                        color: Colors.grey[300],
                        child: const Icon(Icons.broken_image, size: 50),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              movie.name,
                              style: const TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () => _launchURL(movie.watchUrl),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red.shade700,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                            ),
                            child: const Text("Watch"),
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
