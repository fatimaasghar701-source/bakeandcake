import 'package:bakeandcake/core/models/product.dart';
import 'package:bakeandcake/features/wishlist/data/provider/wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../theme/app_theme.dart';

class Box extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final VoidCallback onTap;
  final EdgeInsetsGeometry? margin;

  const Box({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.onTap,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    // Create a product object for this box
    final product = Product(
      id: title, // Using title as ID for now
      image: image,
      title: title,
      price: price,
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size.height * 0.3,
        width: size.width * 0.4,
        margin: margin ?? const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: theme.brightness == Brightness.light 
                  ? Colors.black.withValues(alpha: 0.05)
                  : Colors.black.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image part
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.asset(
                      image,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  // LIKE BUTTON (Heart icon)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Consumer<WishlistProvider>(
                      builder: (context, wishlist, child) {
                        final isLiked = wishlist.isFavorite(product);
                        return GestureDetector(
                          onTap: () => wishlist.toggleWishlist(product),
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(
                              "assets/icons/Heart.svg",
                              width: 18,
                              height: 18,
                              colorFilter: ColorFilter.mode(
                                isLiked ? Colors.red : Colors.grey,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: size.width * 0.035,
                      fontFamily: "NunitoSans",
                      color: theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        price,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: size.width * 0.035,
                          color: AppTheme.primaryColor,
                          fontFamily: "NunitoSans",
                        ),
                      ),
                      // Add button
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppTheme.primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.add,
                          color: Colors.white,
                          size: size.width * 0.04,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
