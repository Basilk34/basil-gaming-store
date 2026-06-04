import '../models/category_model.dart';
import '../models/product_model.dart';

class ProductController {
  final List<CategoryModel> categories = const [
    CategoryModel(name: 'All'),
    CategoryModel(name: 'PC Parts'),
    CategoryModel(name: 'Storage'),
    CategoryModel(name: 'Cooling'),
    CategoryModel(name: 'Accessories'),
    CategoryModel(name: 'Cases'),
  ];

  final List<ProductModel> products = [
    ProductModel(
      name: 'MSI RTX 5080 GPU',
      image: 'assets/images/gpu.png',
      price: 1499,
      description:
          'Powerful gaming graphics card with high FPS performance and advanced cooling.',
      category: 'PC Parts',
    ),

    ProductModel(
      name: 'Gigabyte B850M Motherboard',
      image: 'assets/images/motherboard.png',
      price: 220,
      description:
          'Gaming motherboard with modern connectivity and strong performance.',
      category: 'PC Parts',
    ),

    ProductModel(
      name: 'RGB Gaming Mouse',
      image: 'assets/images/mouse.png',
      price: 65,
      description: 'Gaming mouse with RGB lighting and accurate tracking.',
      category: 'Accessories',
    ),

    ProductModel(
      name: 'ROG Thor Power Supply',
      image: 'assets/images/power_supply.png',
      price: 180,
      description: '850W power supply with stable performance.',
      category: 'PC Parts',
    ),

    ProductModel(
      name: 'RGB Mechanical Keyboard',
      image: 'assets/images/keyboard.png',
      price: 120,
      description: 'Mechanical keyboard with RGB lighting.',
      category: 'Accessories',
    ),

    ProductModel(
      name: 'ASUS Liquid Cooler',
      image: 'assets/images/liquid_cooler.png',
      price: 160,
      description: 'Liquid cooling system for gaming PCs.',
      category: 'Cooling',
    ),

    ProductModel(
      name: 'RGB CPU Cooler',
      image: 'assets/images/cpu_cooler.png',
      price: 95,
      description: 'CPU cooler with RGB fan lighting.',
      category: 'Cooling',
    ),

    ProductModel(
      name: 'White RGB RAM',
      image: 'assets/images/ram_white.png',
      price: 110,
      description: 'High-speed RGB gaming RAM.',
      category: 'PC Parts',
    ),

    ProductModel(
      name: 'RGB DDR4 RAM',
      image: 'assets/images/ram_rgb.png',
      price: 130,
      description: 'DDR4 gaming RAM with RGB effects.',
      category: 'PC Parts',
    ),

    ProductModel(
      name: '2TB NVMe SSD',
      image: 'assets/images/ssd.png',
      price: 150,
      description: 'Fast NVMe SSD for games and applications.',
      category: 'Storage',
    ),

    ProductModel(
      name: 'Samsung 990 PRO SSD',
      image: 'assets/images/samsung_ssd.png',
      price: 200,
      description: 'Premium Samsung SSD with high speed.',
      category: 'Storage',
    ),

    ProductModel(
      name: '5TB External Storage',
      image: 'assets/images/external_storage.png',
      price: 175,
      description: 'Portable storage device with large capacity.',
      category: 'Storage',
    ),

    ProductModel(
      name: 'Black Gaming PC Case',
      image: 'assets/images/pc_case_black.png',
      price: 140,
      description: 'Gaming case with RGB fans and tempered glass.',
      category: 'Cases',
    ),

    ProductModel(
      name: 'White Gaming PC Case',
      image: 'assets/images/pc_case_white.png',
      price: 155,
      description: 'White gaming case with modern design.',
      category: 'Cases',
    ),

    ProductModel(
      name: 'Basil Gaming PC',
      image: 'assets/images/gaming_pc_blue.png',
      price: 2200,
      description: 'Complete gaming PC with powerful hardware.',
      category: 'Cases',
    ),
  ];

  final List<ProductModel> cartProducts = [];

  List<ProductModel> get favoriteProducts {
    return products.where((product) => product.isFavorite).toList();
  }

  int get totalProducts {
    return products.length;
  }

  double get cartTotalPrice {
    double total = 0;

    for (final product in cartProducts) {
      total += product.price;
    }

    return total;
  }

  String get favoriteCategory {
    if (favoriteProducts.isEmpty) {
      return 'Accessories';
    }

    return favoriteProducts.first.category;
  }

  void toggleFavorite(ProductModel product) {
    product.isFavorite = !product.isFavorite;
  }

  void addToCart(ProductModel product) {
    cartProducts.add(product);
  }

  void removeFromCart(ProductModel product) {
    cartProducts.remove(product);
  }

  List<ProductModel> filterProducts({
    required String selectedCategory,
    required String searchText,
  }) {
    final query = searchText.toLowerCase();

    return products.where((product) {
      final matchesCategory =
          selectedCategory == 'All' || product.category == selectedCategory;

      final matchesSearch =
          product.name.toLowerCase().contains(query) ||
          product.description.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();
  }
}
