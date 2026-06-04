import 'package:flutter/material.dart';

import '../controllers/product_controller.dart';
import '../models/product_model.dart';

class CartScreen extends StatefulWidget {
  final ProductController controller;
  final VoidCallback onProductChanged;

  const CartScreen({
    super.key,
    required this.controller,
    required this.onProductChanged,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void removeFromCart(ProductModel product) {
    setState(() {
      widget.controller.removeFromCart(product);
    });

    widget.onProductChanged();
  }

  @override
  Widget build(BuildContext context) {
    final cartProducts = widget.controller.cartProducts;

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),

      body: cartProducts.isEmpty
          ? const _EmptyCart()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cartProducts.length,

              itemBuilder: (context, index) {
                final product = cartProducts[index];

                return _CartItemCard(
                  product: product,
                  onRemove: () => removeFromCart(product),
                );
              },
            ),

      bottomNavigationBar: cartProducts.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(16),

              child: SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      '\$${widget.controller.cartTotalPrice.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Color(0xFF3B82F6),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onRemove;

  const _CartItemCard({required this.product, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),

      child: ListTile(
        leading: Image.asset(
          product.image,
          width: 60,
          height: 60,
          fit: BoxFit.contain,
        ),

        title: Text(product.name),

        subtitle: Text('\$${product.price.toStringAsFixed(0)}'),

        trailing: IconButton(
          onPressed: onRemove,
          icon: const Icon(Icons.delete, color: Colors.red),
        ),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(Icons.shopping_cart_outlined, size: 60, color: Colors.grey),

          SizedBox(height: 12),

          Text(
            'Your cart is empty',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 6),

          Text('Add products to your shopping cart.'),
        ],
      ),
    );
  }
}
