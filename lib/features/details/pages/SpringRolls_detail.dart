import 'package:bakeandcake/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class SpringRollsDetail extends StatelessWidget {
  const SpringRollsDetail({super.key});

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
                    'assets/images/savory6.jpg',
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
                      "Vegetable Spring Rolls",
                      style: TextStyle(
                        fontFamily: "NunitoSans",
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: theme.textTheme.titleLarge?.color,
                      ),
                    ),
                    const Text(
                      "\$4.8",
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
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 20),
                    const SizedBox(width: 5),
                    Text(
                      "4.5",
                      style: TextStyle(
                        fontFamily: "NunitoSans",
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      "(45)",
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
                Text(
                  "Crispy, thin pastry wrappers filled with a savory mixture of shredded vegetables and glass noodles. Deep-fried until golden and served with a side of sweet chili sauce for a perfect appetizer or snack.",
                  style: TextStyle(
                    fontFamily: "NunitoSans",
                    fontSize: 12,
                    color: theme.textTheme.bodyLarge?.color,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Contains: Gluten, Soy",
                  style: TextStyle(
                    fontFamily: "NunitoSans",
                    fontSize: 13,
                    color: theme.textTheme.bodyMedium?.color,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSizeButton(context, "Small (3pcs)", false),
                    _buildSizeButton(context, "Regular (5pcs)", true),
                    _buildSizeButton(context, "Large (10pcs)", false),
                  ],
                ),
                const SizedBox(height: 25),
                Row(
                  children: [
                    Icon(Icons.edit_outlined, color: theme.textTheme.bodyMedium?.color, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      "Special instructions (optional)",
                      style: TextStyle(
                        fontFamily: "NunitoSans",
                        fontSize: 14,
                        color: theme.textTheme.bodyMedium?.color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 100),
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
                  "\$4.8",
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
      width: 100,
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
          fontSize: 12, // Slightly smaller font to fit piece counts
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Colors.white : theme.textTheme.bodyLarge?.color,
        ),
      ),
    );
  }
}
