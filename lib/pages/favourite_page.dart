import 'package:flutter/material.dart';
import 'package:praktikum_2/model/film_model.dart';

class FavouritePage extends StatelessWidget {
  final List<FilmModel> favouriteMovies;
  final Function(FilmModel) onToggleFavourite;

  const FavouritePage({
    super.key,
    required this.favouriteMovies,
    required this.onToggleFavourite,
  });

  @override
  Widget build(BuildContext context) {
    if (favouriteMovies.isEmpty) {
      return const Center(
        child: Text("No Favourite Movies Yet", style: TextStyle(fontSize: 20)),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.65,
      ),
      itemCount: favouriteMovies.length,
      itemBuilder: (context, index) {
        final movie = favouriteMovies[index];
        return Card(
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
                padding: const EdgeInsets.all(10),
                child: Text(movie.title, textAlign: TextAlign.center),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: IconButton(
                  onPressed: () => onToggleFavourite(movie),
                  icon: const Icon(Icons.favorite, color: Colors.red),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}