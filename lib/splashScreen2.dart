import 'dart:async';
import 'package:flutter/material.dart';
import 'package:praktikum_2/homepage.dart';

// 1462000096 Rafly Ratunuman
class SplashScreen2 extends StatefulWidget {
  const SplashScreen2({super.key});

  @override
  State<SplashScreen2> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen2> {

  @override
  void initState() {
    super.initState();

    /// GO TO HOMEPAGE AFTER 3 SECONDS
    Timer(
      const Duration(seconds: 2),
      () {
       if (mounted) {
          Navigator.of(context)
              .pushReplacement(
            MaterialPageRoute(
              builder: (context) =>
                  HomePage(),
            ),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [

            /// APP IMAGE
            Image.asset(
              'assets/gambar/presentation_landingPage.jpg',
              height: 250,
              width: 250,
            ),

            const SizedBox(height: 30),

            /// TITLE
            const Text(
              'PRAKTIKUM PAB 2025',
              style: TextStyle(
                fontSize: 30,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              '1462000096 - Rafly Ratunuman',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 40),

            /// LOADING
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}