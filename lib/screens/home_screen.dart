import 'package:flutter/material.dart';

import '../controllers/product_controller.dart';
import '../models/product_model.dart';
import '../widgets/category_button.dart';
import '../widgets/product_card.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  final ProductController controller;
  final VoidCallback onProductChanged;

  const HomeScreen({
    super.key,
    required this.controller,
    required this.onProductChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchText = '';
  String selectedCategory = 'All';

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
    final products = widget.controller.filterProducts(
      selectedCategory: selectedCategory,
      searchText: searchText,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Basil Gaming')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _HomeHeader(),

          const SizedBox(height: 16),

          TextField(
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: 'Search products',
              hintStyle: TextStyle(color: Colors.white70),
              prefixIcon: Icon(Icons.search),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Categories',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            height: 45,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.controller.categories.length,
              itemBuilder: (context, index) {
                final category = widget.controller.categories[index];

                return CategoryButton(
                  category: category,
                  isSelected: selectedCategory == category.name,
                  onTap: () {
                    setState(() {
                      selectedCategory = category.name;
                    });
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Products',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${products.length} items',
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),

          const SizedBox(height: 12),

          if (products.isEmpty)
            const _EmptyProducts()
          else
            ListView.builder(
              itemCount: products.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final product = products[index];

                return ProductCard(
                  product: product,
                  onTap: () => openDetails(product),
                  onFavoriteTap: () => toggleFavorite(product),
                  onAddToCart: () => addToCart(product),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFF334155),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.sports_esports,
                color: Color(0xFF60A5FA),
                size: 32,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Basil Gaming',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Gaming hardware and accessories',
                    style: TextStyle(color: Colors.white70),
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

class _EmptyProducts extends StatelessWidget {
  const _EmptyProducts();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.search_off, size: 40, color: Colors.white70),
            SizedBox(height: 10),
            Text('No products found', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
