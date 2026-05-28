import 'package:flutter/material.dart';
import '../model/director_model.dart';

class DirectorCard extends StatelessWidget {
  final DirectorModel director;
  final VoidCallback onTap;

  const DirectorCard({
    super.key,
    required this.director,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                director.profileImage,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              bottom: 12,
              left: 12,
              child: Text(
                director.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}