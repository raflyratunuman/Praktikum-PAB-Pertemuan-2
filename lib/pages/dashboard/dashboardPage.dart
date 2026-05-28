import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:praktikum_2/model/director_model.dart';
import 'package:praktikum_2/model/film_model.dart';
import 'package:praktikum_2/pages/home_page.dart';
import 'package:praktikum_2/pages/movie_page.dart';
import 'package:praktikum_2/pages/favourite_page.dart';
import 'package:praktikum_2/pages/profile_page.dart';

// 1462000096 Rafly Ratunuman
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  DirectorModel? selectedDirector;
  List<FilmModel> favouriteMovies = [];
  
  // Track night mode state
  bool isNightMode = false;

  void toggleFavourite(FilmModel movie) {
    setState(() {
      if (favouriteMovies.contains(movie)) {
        favouriteMovies.remove(movie);
      } else {
        favouriteMovies.add(movie);
      }
    });
  }

  Widget _getSelectedPage() {
    switch (_selectedIndex) {
      case 0:
        return HomePage(
          key: const ValueKey("home"),
          isNightMode: isNightMode, // Pass down to adjust text/card contrast
          onDirectorSelected: (director) {
            setState(() {
              selectedDirector = director;
              _selectedIndex = 1;
            });
          },
        );
      case 1:
        return MoviePage(
          key: const ValueKey("movies"),
          selectedDirector: selectedDirector,
          favouriteMovies: favouriteMovies,
          onToggleFavourite: toggleFavourite,
          onGoHome: () => setState(() => _selectedIndex = 0),
        );
      case 2:
        return FavouritePage(
          key: const ValueKey("favourite"),
          favouriteMovies: favouriteMovies,
          onToggleFavourite: toggleFavourite,
        );
      case 3:
        return ProfilePage(
          key: const ValueKey("profile"),
          isNightMode: isNightMode,
        );
      default:
        return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: isNightMode ? const Color(0xFF1F1F1F) : Colors.white,
        elevation: 0,
        leading: _selectedIndex != 0
            ? IconButton(
                icon: Icon(Icons.arrow_back_ios_new, color: isNightMode ? Colors.white : Colors.black),
                onPressed: () {
                  setState(() {
                    selectedDirector = null;
                    _selectedIndex = 0;
                  });
                },
              )
            : Builder(
                builder: (context) => IconButton(
                  icon: Icon(Icons.menu, color: isNightMode ? Colors.white : Colors.black),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
        // Placed exactly to the right of CINEFLEX text via Row or AppBar actions
        title: Text(
          'CINEFLEX',
          style: TextStyle(
            color: isNightMode ? Colors.white : Colors.black, 
            fontSize: 20, 
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              isNightMode ? Icons.light_mode : Icons.dark_mode,
              color: isNightMode ? Colors.amber : Colors.black,
            ),
            onPressed: () {
              setState(() {
                isNightMode = !isNightMode;
              });
            },
          ),
          const SizedBox(width: 8), // Padding from edge
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sign Out'),
              onTap: () => Navigator.pushReplacementNamed(context, '/'),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isNightMode 
                      ? [const Color(0xFF121212), const Color(0xFF1A1A1A), const Color(0xFF241B35)]
                      : [const Color(0xFFE3F2FD), const Color(0xFFF5F5F5), const Color(0xFFEDE7F6)],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(color: isNightMode ? Colors.black.withOpacity(0.3) : Colors.white.withOpacity(0.15)),
            ),
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              final blurAnimation = Tween<double>(begin: 12, end: 0).animate(animation);
              return AnimatedBuilder(
                animation: animation,
                child: child,
                builder: (context, child) {
                  return Opacity(
                    opacity: animation.value,
                    child: Transform.translate(
                      offset: Offset(18 * (1 - animation.value), 0),
                      child: ClipRect(
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: blurAnimation.value, sigmaY: blurAnimation.value),
                          child: child,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
            child: _getSelectedPage(),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: isNightMode ? const Color(0xFF1F1F1F) : Colors.white,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            if (index == 1 && selectedDirector == null) {
              _selectedIndex = 1;
              return;
            }
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Movies'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorite'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}