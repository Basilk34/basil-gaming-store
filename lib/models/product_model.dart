class ProductModel {
  final String name;
  final String image;
  final double price;
  final String description;
  final String category;

  bool isFavorite;

  ProductModel({
    required this.name,
    required this.image,
    required this.price,
    required this.description,
    required this.category,
    this.isFavorite = false,
  });
}
