import 'package:flutter/material.dart';

import '../controllers/product_controller.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final ProductController controller = ProductController();

  void refreshProducts() {
    setState(() {});
  }

  Widget getCurrentScreen() {
    switch (currentIndex) {
      case 0:
        return HomeScreen(
          controller: controller,
          onProductChanged: refreshProducts,
        );

      case 1:
        return CartScreen(
          controller: controller,
          onProductChanged: refreshProducts,
        );

      case 2:
        return FavoritesScreen(
          controller: controller,
          onProductChanged: refreshProducts,
        );

      default:
        return ProfileScreen(controller: controller);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: getCurrentScreen(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        selectedItemColor: const Color(0xFF3B82F6),
        unselectedItemColor: Colors.grey,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Wishlist',
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
