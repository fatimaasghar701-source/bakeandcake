import 'package:bakeandcake/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class CarrotDetail extends StatelessWidget {
  const CarrotDetail ({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                // Header
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.arrow_back, color: theme.iconTheme.color),
                    ),
                    const Spacer(),
                    Icon(Icons.favorite_border, color: theme.iconTheme.color),
                    const SizedBox(width: 20),
                    Icon(Icons.shopping_cart_outlined, color: theme.iconTheme.color),
                  ],
                ),
                const SizedBox(height: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Image.asset(
                    'assets/images/cake3.png',
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Carrot Cake",
                      style: TextStyle(
                        fontFamily: "NunitoSans",
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: theme.textTheme.titleLarge?.color,
                      ),
                    ),
                    const Text(
                      "\$18",
                      style: TextStyle(
                        fontFamily: "NunitoSans",
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Rating
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 20),
                    const SizedBox(width: 5),
                    Text(
                      "4.1",
                      style: TextStyle(
                        fontFamily: "NunitoSans",
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      "(99)",
                      style: TextStyle(
                        fontFamily: "NunitoSans",
                        color: theme.textTheme.bodyMedium?.color,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "See reviews",
                      style: TextStyle(
                        fontFamily: "NunitoSans",
                        color: AppTheme.primaryColor,
                        fontSize: 14,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Description
                Text(
                  "Enjoy the comforting goodness of our delicious Carrot Cake! Moist, spiced carrot sponge made with freshly grated carrots and layered with smooth, creamy cream cheese frosting for a perfectly balanced flavor. A wholesome classic that's perfect for every celebration or a cozy treat.",
                  style: TextStyle(
                    fontFamily: "NunitoSans",
                    fontSize: 12,
                    color: theme.textTheme.bodyLarge?.color,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 10),
                // Allergen
                Text(
                  "Allergen: Gluten, egg, dairy, nuts",
                  style: TextStyle(
                    fontFamily: "NunitoSans",
                    fontSize: 13,
                    color: theme.textTheme.bodyMedium?.color,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 20),
                // Size selection
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSizeButton(context, "16 cm", false),
                    _buildSizeButton(context, "20 cm", true),
                    _buildSizeButton(context, "22 cm", false),
                    _buildSizeButton(context, "24 cm", false),
                  ],
                ),
                const SizedBox(height: 25),
                // Wording option
                Row(
                  children: [
                    Icon(Icons.edit_outlined, color: theme.textTheme.bodyMedium?.color, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      "Add wording on your cake (optional)",
                      style: TextStyle(
                        fontFamily: "NunitoSans",
                        fontSize: 14,
                        color: theme.textTheme.bodyMedium?.color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 100), // Space for bottom bar
              ],
            ),
          ),
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        decoration: BoxDecoration(
          color: theme.cardColor,
          boxShadow: [
            BoxShadow(
              color: theme.brightness == Brightness.light 
                  ? Colors.black.withValues(alpha: 0.05)
                  : Colors.black.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total price",
                  style: TextStyle(
                    fontFamily: "NunitoSans",
                    color: theme.textTheme.bodyMedium?.color,
                    fontSize: 14,
                  ),
                ),
                const Text(
                  "\$20",
                  style: TextStyle(
                    fontFamily: "NunitoSans",
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 30),
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "Add to cart",
                  style: TextStyle(
                    fontFamily: "NunitoSans",
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSizeButton(BuildContext context, String text, bool isSelected) {
    final theme = Theme.of(context);
    return Container(
      width: 70,
      height: 35,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryColor : theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? AppTheme.primaryColor : theme.dividerColor,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: "NunitoSans",
          fontSize: 14,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Colors.white : theme.textTheme.bodyLarge?.color,
        ),
      ),
    );
  }
}
