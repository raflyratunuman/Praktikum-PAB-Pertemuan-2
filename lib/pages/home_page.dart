import 'package:flutter/material.dart';
import 'package:praktikum_2/model/director_model.dart';
import 'package:praktikum_2/data/director_data.dart';

class HomePage extends StatefulWidget {
  final bool isNightMode;
  final Function(DirectorModel) onDirectorSelected;

  const HomePage({super.key, required this.isNightMode, required this.onDirectorSelected});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isFeaturedHovered = false;
  String? hoveredGridDirector;

  @override
  Widget build(BuildContext context) {
    final textColor = widget.isNightMode ? Colors.white : Colors.black;
    final subTextColor = widget.isNightMode ? Colors.grey.shade400 : Colors.grey.shade600;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Discover Directors",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: textColor),
            ),
            const SizedBox(height: 8),
            Text(
              "Explore legendary filmmakers and their masterpieces",
              style: TextStyle(color: subTextColor, fontSize: 16),
            ),
            const SizedBox(height: 25),

            /// FEATURED DIRECTOR
            MouseRegion(
              onEnter: (_) => setState(() => isFeaturedHovered = true),
              onExit: (_) => setState(() => isFeaturedHovered = false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 280,
                transform: Matrix4.identity()..translate(0.0, isFeaturedHovered ? -8 : 0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: AnimatedScale(
                          duration: const Duration(milliseconds: 300),
                          scale: isFeaturedHovered ? 1.03 : 1.0,
                          child: Image.network(directorList[0].profileImage, fit: BoxFit.cover),
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.black.withOpacity(0.15), Colors.black.withOpacity(0.85)],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 20,
                        right: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "${directorList[0].movies.length} Movies",
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 24,
                        right: 24,
                        bottom: 24,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "FEATURED DIRECTOR",
                              style: TextStyle(color: Colors.white70, letterSpacing: 1.5, fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              directorList[0].name,
                              style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Explore iconic masterpieces from one of cinema’s greatest filmmakers.",
                              style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 15),
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              height: 50,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                ),
                                onPressed: () => widget.onDirectorSelected(directorList[0]),
                                icon: const Icon(Icons.play_arrow),
                                label: const Text("Explore Movies"),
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
            const SizedBox(height: 30),
            Text(
              "Popular Directors",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor),
            ),
            const SizedBox(height: 15),

            /// DIRECTOR GRID
            GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: directorList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (context, index) {
                final director = directorList[index];
                return MouseRegion(
                  onEnter: (_) => setState(() => hoveredGridDirector = director.name),
                  onExit: (_) => setState(() => hoveredGridDirector = null),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    transform: Matrix4.identity()..scale(hoveredGridDirector == director.name ? 1.02 : 1.0),
                    child: GestureDetector(
                      onTap: () => widget.onDirectorSelected(director),
                      child: Card(
                        color: widget.isNightMode ? const Color(0xFF2C2C2C) : Colors.white,
                        elevation: hoveredGridDirector == director.name ? 15 : 5,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: AnimatedScale(
                                duration: const Duration(milliseconds: 300),
                                scale: hoveredGridDirector == director.name ? 1.1 : 1.0,
                                child: Image.network(director.profileImage, fit: BoxFit.cover),
                              ),
                            ),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    hoveredGridDirector == director.name ? Colors.black.withOpacity(0.85) : Colors.black.withOpacity(0.55),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: 16,
                              right: 16,
                              bottom: 16,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    director.name,
                                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 10),
                                  AnimatedOpacity(
                                    duration: const Duration(milliseconds: 250),
                                    opacity: hoveredGridDirector == director.name ? 1 : 0,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        foregroundColor: Colors.white,
                                      ),
                                      onPressed: () => widget.onDirectorSelected(director),
                                      child: const Text("View Movies"),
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
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}