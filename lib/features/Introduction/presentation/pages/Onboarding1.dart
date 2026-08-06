import 'package:bakeandcake/core/theme/app_theme.dart';
import 'package:bakeandcake/features/Introduction/presentation/pages/Onboarding2.dart';
import 'package:bakeandcake/features/Introduction/presentation/widgets/BottomBar.dart';
import 'package:bakeandcake/features/Introduction/presentation/widgets/OnboardingContent.dart';
import 'package:flutter/material.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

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
              MaterialPageRoute(builder: (context) => const Onboarding2()),
            );
          },
          child: const Column(
            children: [
              Expanded(
                child: OnboardingContent(
                  image: 'assets/images/cupcake.png',
                  title: 'Endless Sweet Delights',
                  description:
                      "Indulge in a world of delicious desserts that will satisfy your sweet tooth with our wide selection of cakes, cupcakes and cookies.",
                ),
              ),
              SizedBox(height: 105),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(child: Padding(padding: EdgeInsets.symmetric(horizontal: 2), child: BottomBar(isActive: true))),
                    Expanded(child: Padding(padding: EdgeInsets.symmetric(horizontal: 2), child: BottomBar(isActive: false))),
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
