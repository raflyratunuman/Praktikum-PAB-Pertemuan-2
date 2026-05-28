import 'package:flutter/material.dart';
import '../model/director_model.dart';

class FeaturedDirector extends StatelessWidget {
  final DirectorModel director;
  final VoidCallback onPressed;
  final bool isHovered;

  const FeaturedDirector({
    super.key,
    required this.director,
    required this.onPressed,
    required this.isHovered,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      transform: Matrix4.identity()
        ..translate(0.0, isHovered ? -8 : 0),
      height: 280,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                director.profileImage,
                fit: BoxFit.cover,
              ),
            ),

            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.8),
                    ],
                  ),
                ),
              ),
            ),

            Positioned(
              left: 20,
              bottom: 20,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    director.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  ElevatedButton.icon(
                    onPressed: onPressed,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text("Explore Movies"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}