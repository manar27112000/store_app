class ProductModel {
  final int id;
  final String title;
  final String description;
  final String category;
  final List<String> images;  final double rating;
  final double price;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.images,
    required this.rating,
    required this.price,
  });
  String get image => images.isNotEmpty ? images.first : '';
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(

      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      rating: (json['rating'] ?? 0).toDouble(),      price: (json['price'] ?? 0).toDouble(),
    );
  }
}