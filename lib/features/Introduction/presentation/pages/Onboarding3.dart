// 1. IMPORTS
import 'package:bakeandcake/core/theme/app_theme.dart';
import 'package:bakeandcake/features/auth/presentation/pages/login_page.dart';
import 'package:bakeandcake/features/Introduction/presentation/widgets/OnboardingContent.dart';
import 'package:flutter/material.dart';

import '../widgets/BottomBar.dart';
import '../widgets/Button.dart';

// 2. ONBOARDING SCREEN 3
// This is the final screen in the "Introduction" sequence.
class Onboarding3 extends StatelessWidget {
  const Onboarding3({super.key});

  @override
  Widget build(BuildContext context) {
    // We wrap everything in a 'Theme' widget to make sure it looks consistent.
    return Theme(
      data: AppTheme.lightTheme,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // The upper part shows the image and text (Macarons image here).
            const Expanded(
              child: OnboardingContent(
                image: 'assets/images/macrons.png',
                title: 'Hassle-Free Ordering',
                description:
                    "Enjoy a seamless and convenient ordering experience with our online platform that lets you get your cake delivered to your doorstep. ",
              ),
            ),
            
            // 3. THE "START SHOPPING" BUTTON
            // This is the most important part of this page!
            Button(
              isActive: true,
              buttonText: 'Start Shopping',
              onTap: () {
                // When clicked, we "Replace" this screen with the Login Page.
                // 'pushReplacement' means the user cannot click "Back" to see onboarding again.
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
            ),
            
            const SizedBox(height: 70),
            
            // 4. THE DOTS AT THE BOTTOM
            // These show the user that they are on the 3rd (last) page.
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(child: Padding(padding: EdgeInsets.symmetric(horizontal: 2), child: BottomBar(isActive: false))),
                  Expanded(child: Padding(padding: EdgeInsets.symmetric(horizontal: 2), child: BottomBar(isActive: false))),
                  Expanded(child: Padding(padding: EdgeInsets.symmetric(horizontal: 2), child: BottomBar(isActive: true))),
                ],
              ),
            ),
            const SizedBox(height: 10)
          ],
        ),
      ),
    );
  }
}
