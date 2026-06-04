import 'package:flutter/material.dart';

import '../models/category_model.dart';

class CategoryButton extends StatelessWidget {
  final CategoryModel category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryButton({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  IconData get categoryIcon {
    if (category.name == 'PC Parts') return Icons.memory;
    if (category.name == 'Storage') return Icons.storage;
    if (category.name == 'Cooling') return Icons.ac_unit;
    if (category.name == 'Accessories') return Icons.keyboard;
    if (category.name == 'Cases') return Icons.computer;

    return Icons.grid_view;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF3B82F6)
                : const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF60A5FA)
                  : const Color(0xFF334155),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(categoryIcon, size: 18, color: Colors.white),

              const SizedBox(width: 6),

              Text(
                category.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
