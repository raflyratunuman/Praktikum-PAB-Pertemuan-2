class FilmModel {
  final String title;
  final String imageUrl;
  final String genre;
  final List<String> relatedFilms;

  FilmModel({
    required this.title,
    required this.imageUrl,
    required this.genre, 
    required this.relatedFilms,
  });
}