import 'package:flutter/material.dart';

import '../controllers/product_controller.dart';
import '../models/product_model.dart';
import '../widgets/product_card.dart';
import 'details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final ProductController controller;
  final VoidCallback onProductChanged;

  const FavoritesScreen({
    super.key,
    required this.controller,
    required this.onProductChanged,
  });

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  void openDetails(ProductModel product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailsScreen(
          product: product,
          controller: widget.controller,
          onProductChanged: widget.onProductChanged,
        ),
      ),
    );
  }

  void toggleFavorite(ProductModel product) {
    setState(() {
      widget.controller.toggleFavorite(product);
    });

    widget.onProductChanged();
  }

  void addToCart(ProductModel product) {
    setState(() {
      widget.controller.addToCart(product);
    });

    widget.onProductChanged();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('${product.name} added to cart')));
  }

  @override
  Widget build(BuildContext context) {
    final favorites = widget.controller.favoriteProducts;

    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),

      body: favorites.isEmpty
          ? const _EmptyWishlist()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,

              itemBuilder: (context, index) {
                final product = favorites[index];

                return ProductCard(
                  product: product,
                  onTap: () => openDetails(product),
                  onFavoriteTap: () => toggleFavorite(product),
                  onAddToCart: () => addToCart(product),
                );
              },
            ),
    );
  }
}

class _EmptyWishlist extends StatelessWidget {
  const _EmptyWishlist();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.favorite_border, size: 60, color: Colors.grey),

          SizedBox(height: 12),

          Text(
            'No wishlist products',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 6),

          Text('Save products to view them later.'),
        ],
      ),
    );
  }
}
