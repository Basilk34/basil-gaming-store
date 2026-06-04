import 'package:flutter/material.dart';

import '../controllers/product_controller.dart';
import '../models/product_model.dart';

class DetailsScreen extends StatefulWidget {
  final ProductModel product;
  final ProductController controller;
  final VoidCallback onProductChanged;

  const DetailsScreen({
    super.key,
    required this.product,
    required this.controller,
    required this.onProductChanged,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  void toggleFavorite() {
    setState(() {
      widget.controller.toggleFavorite(widget.product);
    });

    widget.onProductChanged();
  }

  void addToCart() {
    setState(() {
      widget.controller.addToCart(widget.product);
    });

    widget.onProductChanged();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${widget.product.name} added to cart')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),

        actions: [
          IconButton(
            onPressed: toggleFavorite,

            icon: Icon(
              product.isFavorite ? Icons.favorite : Icons.favorite_border,

              color: product.isFavorite ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Image.asset(
                product.image,
                height: 220,
                fit: BoxFit.contain,

                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.image_not_supported, size: 80);
                },
              ),
            ),
          ),

          const SizedBox(height: 16),

          Text(
            product.category,

            style: const TextStyle(
              color: Color(0xFF3B82F6),
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            product.name,

            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          Text(
            '\$${product.price.toStringAsFixed(0)}',

            style: const TextStyle(
              color: Color(0xFF3B82F6),
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Description',

            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          Text(product.description, style: const TextStyle(fontSize: 16)),

          const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: addToCart,

            icon: const Icon(Icons.shopping_cart),

            label: const Text('Add To Cart'),
          ),
        ],
      ),
    );
  }
}
