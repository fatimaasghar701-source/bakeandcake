import 'package:bakeandcake/core/common_widgets/Box.dart';
import 'package:bakeandcake/core/theme/app_theme.dart';
import 'package:bakeandcake/features/Categories/Beverages_categories.dart';
import 'package:bakeandcake/features/Categories/Bread_categories.dart';
import 'package:bakeandcake/features/Categories/Cake_Categories.dart';
import 'package:bakeandcake/features/Categories/Cookies_categories.dart';
import 'package:bakeandcake/features/Categories/Pastries_categories.dart';
import 'package:bakeandcake/features/Categories/Savory_categories.dart';
import 'package:bakeandcake/features/details/pages/Cheesecake_detail.dart';
import 'package:bakeandcake/features/details/pages/Chocolate_detail.dart';
import 'package:bakeandcake/features/details/pages/Tiramisu_detail.dart';
import 'package:bakeandcake/features/wishlist/presentation/pages/wishlist_page.dart';
import 'package:bakeandcake/features/cart/presentation/pages/cart_page.dart';
import 'package:bakeandcake/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../widgets/CategoryCard.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  // List of screens for the Bottom Navigation Bar
  final List<Widget> _pages = [
    const HomeScreenContent(), 
    const WishlistPage(),      
    const ProfilePage(), 
    const CartPage(),    
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Safely get colors from theme or use defaults to prevent null errors
    final selectedColor = theme.bottomNavigationBarTheme.selectedItemColor ?? AppTheme.primaryColor;
    final unselectedColor = theme.bottomNavigationBarTheme.unselectedItemColor ?? Colors.grey;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: selectedColor,
        unselectedItemColor: unselectedColor,
        backgroundColor: theme.bottomNavigationBarTheme.backgroundColor,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/icons/Home.svg", width: 24, height: 24, colorFilter: ColorFilter.mode(unselectedColor, BlendMode.srcIn)),
            activeIcon: SvgPicture.asset("assets/icons/Home.svg", width: 24, height: 24, colorFilter: ColorFilter.mode(selectedColor, BlendMode.srcIn)),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/icons/Heart.svg", width: 24, height: 24, colorFilter: ColorFilter.mode(unselectedColor, BlendMode.srcIn)),
            activeIcon: SvgPicture.asset("assets/icons/Heart.svg", width: 24, height: 24, colorFilter: ColorFilter.mode(selectedColor, BlendMode.srcIn)),
            label: "Wishlist",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/icons/Profile.svg", width: 24, height: 24, colorFilter: ColorFilter.mode(unselectedColor, BlendMode.srcIn)),
            activeIcon: SvgPicture.asset("assets/icons/Profile.svg", width: 24, height: 24, colorFilter: ColorFilter.mode(selectedColor, BlendMode.srcIn)),
            label: "Profile",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/icons/Buy.svg", width: 24, height: 24, colorFilter: ColorFilter.mode(unselectedColor, BlendMode.srcIn)),
            activeIcon: SvgPicture.asset("assets/icons/Buy.svg", width: 24, height: 24, colorFilter: ColorFilter.mode(selectedColor, BlendMode.srcIn)),
            label: "Cart",
          ),
        ],
      ),
      body: _pages[_currentIndex],
    );
  }
}

class HomeScreenContent extends StatelessWidget {
  const HomeScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double horizontalPadding = size.width * 0.05;
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: size.height * 0.02),
                  const Text(
                    "Hi there!",
                    style: TextStyle(
                      fontFamily: "NunitoSans",
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                  Text(
                    "What are you looking for today?",
                    style: TextStyle(
                      fontFamily: "NunitoSans",
                      fontSize: 14,
                      color: theme.textTheme.bodyMedium?.color ?? Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: double.infinity,
                    height: 50,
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
                        Icon(Icons.search_outlined, color: theme.hintColor),
                        const SizedBox(width: 10),
                        Text(
                          "Search cake, cookies, anything...",
                          style: TextStyle(
                              color: theme.hintColor,
                              fontFamily: "NunitoSans",
                              fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    height: size.height * 0.15,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      const Text(
                        "Our Best Selling",
                        style: TextStyle(
                          fontFamily: "NunitoSans",
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        "This week",
                        style: TextStyle(
                          fontFamily: "NunitoSans",
                          fontSize: 12,
                          color: theme.textTheme.bodyMedium?.color ?? Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    height: size.height * 0.25,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      clipBehavior: Clip.none,
                      children: [
                        Box(
                          image: 'assets/images/cookies.png',
                          title: 'Choco cookies',
                          price: '\$33',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const ChocolateDetail()),
                            );
                          },
                        ),
                        Box(
                          image: 'assets/images/cheesecake.png',
                          title: 'Cheesecake',
                          price: '\$41',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const CheesecakeDetail()),
                            );
                          },
                        ),
                        Box(
                          image: 'assets/images/mangotart.png',
                          title: 'Mango tart',
                          price: '\$29',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const TiramisuDetail()),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Explore Categories",
                    style: TextStyle(
                      fontFamily: "NunitoSans",
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: CategoryCard(
                          image: "assets/images/beverageCard.png",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const BeveragesCategories()),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: CategoryCard(
                          image: "assets/images/breadCard.png",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const BreadCategories()),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: CategoryCard(
                          image: "assets/images/CakesCard.png",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const CakeCategories()),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: CategoryCard(
                          image: "assets/images/cookiesCard.png",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const CookiesCategories()),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: CategoryCard(
                          image: "assets/images/pastriesCard.png",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const PastriesCategories()),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: CategoryCard(
                          image: "assets/images/SavoryCard.png",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const SavoryCategories()),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          Positioned(
            left: size.width * 0.037,
            top: size.height * 0.211,
            child: Image.asset('assets/images/Ellipse1.png', width: size.width * 0.2),
          ),
          Positioned(
            right: size.width * 0.09,
            top: size.height * 0.339,
            child: Image.asset('assets/images/Ellipse2.png', width: size.width * 0.15),
          ),
          Positioned(
            left: size.width * 0.1,
            top: size.height * 0.24,
            child: Image.asset(
              'assets/images/donut.png',
              height: size.height * 0.1,
            ),
          ),
          Positioned(
            left: size.width * 0.38,
            top: size.height * 0.25,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Cake Tart",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    fontFamily: "NunitoSans",
                  ),
                ),
                const Text(
                  "Strawberries",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    fontFamily: "NunitoSans",
                  ),
                ),
                Row(
                  children: [
                    const Text(
                      "up to ",
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: "NunitoSans",
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const Text(
                      "50% OFF!",
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: "NunitoSans",
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
