import 'package:bakeandcake/core/theme/app_theme.dart';
import 'package:bakeandcake/features/Introduction/presentation/pages/Onboarding3.dart';
import 'package:bakeandcake/features/Introduction/presentation/widgets/OnboardingContent.dart';
import 'package:flutter/material.dart';
import '../widgets/BottomBar.dart';

class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: AppTheme.lightTheme,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Onboarding3()),
            );
          },
          child: const Column(
            children: [
              Expanded(
                child: OnboardingContent(
                  image: 'assets/images/cake.png',
                  title: 'Create Your Dream Cake',
                  description:
                      "Our flexible custom cake options let you personalize every aspect of your cake to make it truely unique.",
                ),
              ),
              SizedBox(height: 115),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(child: Padding(padding: EdgeInsets.symmetric(horizontal: 2), child: BottomBar(isActive: false))),
                    Expanded(child: Padding(padding: EdgeInsets.symmetric(horizontal: 2), child: BottomBar(isActive: true))),
                    Expanded(child: Padding(padding: EdgeInsets.symmetric(horizontal: 2), child: BottomBar(isActive: false))),
                  ],
                ),
              ),
              SizedBox(height: 10)
            ],
          ),
        ),
      ),
    );
  }
}
