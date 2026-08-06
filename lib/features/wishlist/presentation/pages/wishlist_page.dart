import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/common_widgets/Box.dart';
import '../../data/provider/wishlist_provider.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // 1. Get the wishlist items from our Provider
    final wishlist = Provider.of<WishlistProvider>(context);
    final items = wishlist.items;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          "My Wishlist",
          style: TextStyle(fontWeight: FontWeight.bold, fontFamily: "NunitoSans"),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: theme.textTheme.titleLarge?.color,
      ),
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey.withValues(alpha: 0.3)),
                  const SizedBox(height: 20),
                  const Text(
                    "Your wishlist is empty",
                    style: TextStyle(fontSize: 18, color: Colors.grey, fontFamily: "NunitoSans"),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final product = items[index];
                return Box(
                  image: product.image,
                  title: product.title,
                  price: product.price,
                  onTap: () {
                    // Navigate to details if needed
                  },
                );
              },
            ),
    );
  }
}
