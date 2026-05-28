import 'package:flutter/material.dart';
import 'package:praktikum_2/splashScreen.dart';

// 1462000096 Rafly Ratunuman

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Welcome to',
                style: TextStyle(fontWeight: FontWeight.bold,
                    fontSize: 50)),
            Text('PRAKTIKUM PAB 2025',
              style: TextStyle(fontWeight: FontWeight.normal,
                  fontSize: 40),),
            SizedBox(height: 50),
            Text('1462000096',
              style: TextStyle(fontWeight: FontWeight.bold,
                  fontSize: 25),),
            Image.asset('assets/gambar/presentation_landingPage.jpg',
                height: 300,
                width: 300),
            Text('Rafly Ratunuman',
              style: TextStyle(fontWeight: FontWeight.bold,
                  fontSize: 25),),
            SizedBox(height: 40),

            SizedBox(
              width: 300.0,
              height: 50.0,
              child: ElevatedButton(
                onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const SplashScreen(),
                  ),
                );
              },
                style: const ButtonStyle(
      backgroundColor:
          WidgetStatePropertyAll<Color>(
        Colors.green,
      ),
    ),

    child: const Text(
      'Masuk',
      style: TextStyle(
        color: Colors.white,
        fontSize: 35,
      ),
    ),
              ),
            )

          ],
        ),
      ),
    );
  }
}