import 'package:flutter/material.dart';
import '../../model/director_model.dart';
import '../../model/film_model.dart';

class DashboardController extends ChangeNotifier {
  int selectedIndex = 0;

  String? hoveredMovie;
  String? hoveredDirector;
  bool featuredHover = false;

  DirectorModel? selectedDirector;

  List<FilmModel> favourites = [];

  void changeTab(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  void setDirector(DirectorModel director) {
    selectedDirector = director;
    selectedIndex = 1;
    notifyListeners();
  }

  void toggleFavourite(FilmModel movie) {
    if (favourites.contains(movie)) {
      favourites.remove(movie);
    } else {
      favourites.add(movie);
    }
    notifyListeners();
  }
}