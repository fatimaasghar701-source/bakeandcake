import 'package:bakeandcake/features/Categories/Bread_categories.dart';
import 'package:bakeandcake/features/details/pages/Cosmopolitan_detail.dart';
import 'package:bakeandcake/features/details/pages/IcedCoffee_detail.dart';
import 'package:bakeandcake/features/details/pages/IcedLatte_detail.dart';
import 'package:bakeandcake/features/details/pages/LongIsland_detail.dart';
import 'package:bakeandcake/features/details/pages/Sangria_detail.dart';
import 'package:bakeandcake/features/details/pages/Sunset_detail.dart';
import 'package:flutter/material.dart';
import '../../core/common_widgets/Box.dart';
import '../../core/theme/app_theme.dart';
import 'Cake_Categories.dart';
import 'Cookies_categories.dart';
import 'Pastries_categories.dart';
import 'Savory_categories.dart';

class BeveragesCategories extends StatelessWidget {
  const BeveragesCategories({super.key});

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
                    _buildCategoryTab(context, "Beverages", true, size.width),
                    _buildCategoryTab(context, "Bread", false, size.width),
                    _buildCategoryTab(context, "Cakes", false, size.width),
                    _buildCategoryTab(context, "Cookies", false, size.width),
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
                    image: 'assets/images/beverage1.jpg',
                    title: 'Cosmopolitan',
                    price: '\$5',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CosmopolitanDetail())),
                    margin: EdgeInsets.zero,
                  ),
                  Box(
                    image: 'assets/images/beverage2.jpg',
                    title: 'Sangria',
                    price: '\$4',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SangriaDetail())),
                    margin: EdgeInsets.zero,
                  ),
                  Box(
                    image: 'assets/images/beverage3.jpg',
                    title: 'Sunset',
                    price: '\$3.3',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SunsetDetail())),
                    margin: EdgeInsets.zero,
                  ),
                  Box(
                    image: 'assets/images/beverage4.jpg',
                    title: 'Iced Coffee',
                    price: '\$4',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const IcedCoffeeDetail())),
                    margin: EdgeInsets.zero,
                  ),
                  Box(
                    image: 'assets/images/beverage5.jpg',
                    title: 'Long Island',
                    price: '\$12',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LongIslandDetail())),
                    margin: EdgeInsets.zero,
                  ),
                  Box(
                    image: 'assets/images/beverage6.jpg',
                    title: 'Iced Latte',
                    price: '\$3',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const IcedLatteDetail())),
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
