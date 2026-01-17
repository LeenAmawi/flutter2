import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'home.dart';
import 'ceramicCups.dart';
import 'disneyCups.dart';
import 'stanleyCups.dart';

// ✅ (مش ضروري هنا، بس جاهزين للخطوات الجاية)
// import 'package:untitled3/app_state.dart';

class CupsPage extends StatelessWidget {
  const CupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: buildAppBar(context),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(top: 20, left: 85, right: 16),
        child: Column(
          children: [
            Text(
              'Cups',
              style: GoogleFonts.dancingScript(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.lime[900],
              ),
            ),
            const SizedBox(height: 20),

            CupCard(
              title: 'Ceramic Cups',
              imagePath: 'assets/cer2.jpg',
              width: screenWidth,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ceramicCups()),
                );
              },
            ),

            const SizedBox(height: 30),

            CupCard(
              title: 'Disney Cups',
              imagePath: 'assets/des.jpg',
              width: screenWidth,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => disneyCups()),
                );
              },
            ),

            const SizedBox(height: 30),

            CupCard(
              title: 'Stanley Cups',
              imagePath: 'assets/stan2.jpg',
              width: screenWidth,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => stanleyCups()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CupCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final double width;
  final VoidCallback? onTap;

  const CupCard({
    super.key,
    required this.title,
    required this.imagePath,
    required this.width,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width * 0.6,
        height: 190,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.lime[900]!, width: 1.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: GoogleFonts.eduSaBeginner(
                fontSize: 18,
                color: Colors.lime[900],
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Image.asset(
              imagePath,
              width: 130,
              height: 130,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}
