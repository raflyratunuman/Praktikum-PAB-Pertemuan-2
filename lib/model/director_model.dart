import 'film_model.dart';

class DirectorModel {
  final String name;
  final String profileImage;
  final List<FilmModel> movies;

  DirectorModel({
    required this.name,
    required this.profileImage,
    required this.movies,
  });
}