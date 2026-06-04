import 'package:flutter/material.dart';

import '../controllers/product_controller.dart';

class ProfileScreen extends StatelessWidget {
  final ProductController controller;

  const ProfileScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Basil Gaming')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _ProfileHeader(),

          const SizedBox(height: 16),

          const _ProfileSection(
            icon: Icons.store,
            title: 'About Store',
            text:
                'Basil Gaming is a gaming store for PC parts, accessories, storage devices, cooling systems and gaming cases.',
          ),

          const SizedBox(height: 12),

          _ProfileSection(
            icon: Icons.inventory_2,
            title: 'Products',
            text:
                'The store currently contains ${controller.totalProducts} gaming products.',
          ),

          const SizedBox(height: 12),

          _ProfileSection(
            icon: Icons.favorite,
            title: 'Wishlist',
            text:
                'You have ${controller.favoriteProducts.length} products saved in your wishlist.',
          ),

          const SizedBox(height: 12),

          const _ProfileSection(
            icon: Icons.support_agent,
            title: 'Support',
            text:
                'Contact us for gaming hardware recommendations and product support.',
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 42,
              backgroundColor: const Color(0xFF334155),
              child: const Icon(
                Icons.sports_esports,
                size: 40,
                color: Color(0xFF60A5FA),
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Basil Gaming',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Gaming Hardware Store',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;

  const _ProfileSection({
    required this.icon,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xFF60A5FA), size: 28),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(text, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
