import 'dart:async';
import 'package:bakeandcake/features/Introduction/presentation/pages/Onboarding1.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 3),
          () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const Onboarding1(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Transform.translate(
          offset: const Offset(0, -40), // Move everything slightly up
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/Logo.png",
                width: 110,
                height: 110,
              ),

              const SizedBox(height: 20),

              Text(
                "BOLO",
                style: GoogleFonts.playfairDisplay(
                  fontSize: 38,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 3,
                  color: const Color(0xFFF98B73),
                ),
              ),

              const SizedBox(height: 8),

              Text(
                "BAKE & CAKE",
                style: GoogleFonts.sen(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 2,
                  color: const Color(0xFFF98B73),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
