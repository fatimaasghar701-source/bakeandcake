import 'package:bakeandcake/core/models/product.dart';
import 'package:bakeandcake/core/theme/app_theme.dart';
import 'package:bakeandcake/features/wishlist/data/provider/wishlist_provider.dart';
import 'package:bakeandcake/features/cart/data/provider/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../presentation/widgets/reviews_bottom_sheet.dart';

class TiramisuDetail extends StatelessWidget {
  const TiramisuDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cart = Provider.of<CartProvider>(context, listen: false);
    
    // Create product object for this page
    final product = Product(
      id: "Classic Tiramisu",
      image: 'assets/images/cake2.png',
      title: "Classic Tiramisu",
      price: "\$18",
    );
    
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
                    // LIKE BUTTON (Functional)
                    Consumer<WishlistProvider>(
                      builder: (context, wishlist, child) {
                        final isLiked = wishlist.isFavorite(product);
                        return GestureDetector(
                          onTap: () => wishlist.toggleWishlist(product),
                          child: SvgPicture.asset(
                            "assets/icons/Heart.svg",
                            width: 24,
                            height: 24,
                            colorFilter: ColorFilter.mode(
                              isLiked ? Colors.red : (theme.iconTheme.color ?? Colors.grey),
                              BlendMode.srcIn,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 20),
                    Icon(Icons.shopping_cart_outlined, color: theme.iconTheme.color),
                  ],
                ),
                const SizedBox(height: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Image.asset(
                    'assets/images/cake2.png',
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
                      "Classic Tiramisu",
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
                      "5.0",
                      style: TextStyle(
                        fontFamily: "NunitoSans",
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      "(85)",
                      style: TextStyle(
                        fontFamily: "NunitoSans",
                        color: theme.textTheme.bodyMedium?.color,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (context) => const ReviewsBottomSheet(skip: 10),
                        );
                      },
                      child: const Text(
                        "See reviews",
                        style: TextStyle(
                          fontFamily: "NunitoSans",
                          color: AppTheme.primaryColor,
                          fontSize: 14,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Description
                Text(
                  "Indulge in the authentic taste of Italy with our delicate Tiramisu. Layers of espresso-soaked ladyfingers and smooth mascarpone cream, lightly dusted with premium cocoa powder for a heavenly finish.",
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
                  "Allergen: Egg, dairy, coffee, wheat",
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
                    _buildSizeButton(context, "Small", false),
                    _buildSizeButton(context, "Medium", true),
                    _buildSizeButton(context, "Large", false),
                    _buildSizeButton(context, "Family", false),
                  ],
                ),
                const SizedBox(height: 25),
                // Wording option
                Row(
                  children: [
                    Icon(Icons.edit_outlined, color: theme.textTheme.bodyMedium?.color, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      "Add a message (optional)",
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
                  "\$21",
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
                onPressed: () {
                  cart.addToCart(product);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Added to cart!"), duration: Duration(seconds: 1)),
                  );
                },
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
