import 'package:flutter/material.dart';
import 'package:praktikum_2/model/director_model.dart';
import 'package:praktikum_2/model/film_model.dart';
import 'package:praktikum_2/detailPage.dart';

class MoviePage extends StatefulWidget {
  final DirectorModel? selectedDirector;
  final List<FilmModel> favouriteMovies;
  final Function(FilmModel) onToggleFavourite;
  final VoidCallback onGoHome;

  const MoviePage({
    super.key,
    required this.selectedDirector,
    required this.favouriteMovies,
    required this.onToggleFavourite,
    required this.onGoHome,
  });

  @override
  State<MoviePage> createState() => _MoviePageState();
}

class _MoviePageState extends State<MoviePage> {
  String? hoveredMovie;

  @override
  Widget build(BuildContext context) {
    if (widget.selectedDirector == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person_off, size: 60, color: Colors.grey),
            const SizedBox(height: 12),
            const Text(
              "Please select a director first",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: widget.onGoHome,
              child: const Text("Go to Home"),
            ),
          ],
        ),
      );
    }

    Map<String, List<FilmModel>> groupedMovies = {};
    for (var movie in widget.selectedDirector!.movies) {
      if (!groupedMovies.containsKey(movie.genre)) {
        groupedMovies[movie.genre] = [];
      }
      groupedMovies[movie.genre]!.add(movie);
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          widget.selectedDirector!.name,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        ...groupedMovies.entries.map((entry) {
          String genre = entry.key;
          List<FilmModel> movies = entry.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(genre, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SizedBox(
                height: 280,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return MouseRegion(
                      onEnter: (_) => setState(() => hoveredMovie = movie.title),
                      onExit: (_) => setState(() => hoveredMovie = null),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                        transform: Matrix4.identity()..scale(hoveredMovie == movie.title ? 1.06 : 1.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(
                                  title: movie.title,
                                  image: movie.imageUrl,
                                  heroTag: movie.title,
                                  relatedFilms: movie.relatedFilms,
                                ),
                              ),
                            );
                          },
                          child: Hero(
                            tag: movie.imageUrl,
                            child: Material(
                              color: Colors.transparent,
                              child: Container(
                                width: 180,
                                margin: const EdgeInsets.only(right: 14),
                                child: Card(
                                  elevation: hoveredMovie == movie.title ? 12 : 5,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: ClipRRect(
                                          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                                          child: Image.network(movie.imageUrl, fit: BoxFit.cover, width: double.infinity),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(12),
                                        child: Column(
                                          children: [
                                            Text(
                                              movie.title,
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(fontWeight: FontWeight.bold),
                                            ),
                                            const SizedBox(height: 8),
                                            SizedBox(
                                              width: double.infinity,
                                              child: ElevatedButton.icon(
                                                onPressed: () => widget.onToggleFavourite(movie),
                                                icon: Icon(
                                                  widget.favouriteMovies.contains(movie) ? Icons.favorite : Icons.favorite_border,
                                                ),
                                                label: Text(
                                                  widget.favouriteMovies.contains(movie) ? "Saved" : "Favourite",
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          );
        }),
      ],
    );
  }
}