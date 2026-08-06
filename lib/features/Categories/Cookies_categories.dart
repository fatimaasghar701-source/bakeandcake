import 'package:bakeandcake/core/theme/app_theme.dart';
import 'package:bakeandcake/features/details/pages/ChocoChip_detail.dart';
import 'package:bakeandcake/features/details/pages/DoubleChocolateCookie_detail.dart';
import 'package:bakeandcake/features/details/pages/LotusCookie_detail.dart';
import 'package:bakeandcake/features/details/pages/PistachioChocolateCookie_detail.dart';
import 'package:bakeandcake/features/details/pages/QueenPistachioCookie_detail.dart';
import 'package:bakeandcake/features/details/pages/RedVelvetCookie_detail.dart';
import 'package:flutter/material.dart';
import '../../core/common_widgets/Box.dart';
import 'Cake_Categories.dart';
import 'Bread_categories.dart';
import 'Beverages_categories.dart';
import 'Pastries_categories.dart';
import 'Savory_categories.dart';

class CookiesCategories extends StatelessWidget {
  const CookiesCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double horizontalPadding = size.width * 0.05;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: size.height * 0.02),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back, color: theme.iconTheme.color, size: 24),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(27),
                        border: Border.all(
                          color: theme.brightness == Brightness.light ? Colors.black12 : Colors.white12,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 15),
                          Icon(Icons.search_rounded, color: theme.hintColor, size: 20),
                          const SizedBox(width: 10),
                          Text(
                            "Search cake, cookies, anything...",
                            style: TextStyle(color: theme.hintColor, fontFamily: "NunitoSans", fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: size.height * 0.03),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Text(
                "Explore Categories",
                style: TextStyle(
                  fontFamily: "NunitoSans",
                  fontWeight: FontWeight.bold,
                  fontSize: size.width * 0.055,
                  color: theme.textTheme.titleLarge?.color,
                ),
              ),
            ),
            SizedBox(height: size.height * 0.02),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryTab(context, "Beverages", false, size.width),
                    _buildCategoryTab(context, "Bread", false, size.width),
                    _buildCategoryTab(context, "Cakes", false, size.width),
                    _buildCategoryTab(context, "Cookies", true, size.width),
                    _buildCategoryTab(context, "Pastries", false, size.width),
                    _buildCategoryTab(context, "Savory", false, size.width),
                  ],
                ),
              ),
            ),
            SizedBox(height: size.height * 0.01),
            Expanded(
              child: GridView.count(
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.025, vertical: 10),
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 10,
                childAspectRatio: 0.75,
                children: [
                  Box(
                    image: 'assets/images/cookie1.jpg',
                    title: 'Choco Chip',
                    price: '\$3',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ChocoChipDetail())),
                    margin: EdgeInsets.zero,
                  ),
                  Box(
                    image: 'assets/images/cookie2.jpg',
                    title: 'Double Chocolate',
                    price: '\$3',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DoubleChocolateCookieDetail())),
                    margin: EdgeInsets.zero,
                  ),
                  Box(
                    image: 'assets/images/cookie3.jpg',
                    title: 'Queen Pistachio',
                    price: '\$5',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const QueenPistachioCookieDetail())),
                    margin: EdgeInsets.zero,
                  ),
                  Box(
                    image: 'assets/images/cookie4.jpg',
                    title: 'Red Velvet',
                    price: '\$4.3',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const RedVelvetCookieDetail())),
                    margin: EdgeInsets.zero,
                  ),
                  Box(
                    image: 'assets/images/cookie5.jpg',
                    title: 'Lotus Biscoff',
                    price: '\$3',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LotusCookieDetail())),
                    margin: EdgeInsets.zero,
                  ),
                  Box(
                    image: 'assets/images/cookie6.jpg',
                    title: 'Pistachio Choc',
                    price: '\$4',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PistachioChocolateCookieDetail())),
                    margin: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryTab(BuildContext context, String title, bool isActive, double screenWidth) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () {
        if (!isActive) {
          Widget page;
          switch (title) {
            case "Beverages": page = const BeveragesCategories(); break;
            case "Bread": page = const BreadCategories(); break;
            case "Cakes": page = const CakeCategories(); break;
            case "Cookies": page = const CookiesCategories(); break;
            case "Pastries": page = const PastriesCategories(); break;
            case "Savory": page = const SavoryCategories(); break;
            default: return;
          }
          Navigator.pushReplacement(context, PageRouteBuilder(pageBuilder: (context, a1, a2) => page, transitionDuration: Duration.zero));
        }
      },
      child: Padding(
        padding: EdgeInsets.only(right: screenWidth * 0.08),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontFamily: "NunitoSans",
                fontSize: 16,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                color: isActive ? AppTheme.primaryColor : theme.textTheme.bodyMedium?.color,
              ),
            ),
            if (isActive) Container(margin: const EdgeInsets.only(top: 5), height: 2, width: 40, color: AppTheme.primaryColor),
          ],
        ),
      ),
    );
  }
}
