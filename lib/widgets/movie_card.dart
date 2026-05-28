import 'package:flutter/material.dart';
import '../model/film_model.dart';

class MovieCard extends StatelessWidget {
  final FilmModel movie;
  final String? hovered;
  final Function(String?) onHover;
  final VoidCallback onTap;
  final Function(FilmModel) toggleFavourite;
  final bool isFav;

  const MovieCard({
    super.key,
    required this.movie,
    required this.hovered,
    required this.onHover,
    required this.onTap,
    required this.toggleFavourite,
    required this.isFav,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => onHover(movie.title),
      onExit: (_) => onHover(null),
      child: GestureDetector(
        onTap: onTap,
        child: Card(
          child: Column(
            children: [
              Expanded(
                child: Hero(
                  tag: movie.title,
                  child: Image.network(movie.imageUrl),
                ),
              ),
              Text(movie.title),
              ElevatedButton(
                onPressed: () => toggleFavourite(movie),
                child: Text(isFav ? "Saved" : "Favourite"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}