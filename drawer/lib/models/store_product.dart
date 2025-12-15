class StoreProduct {
  final int id;
  final String title;
  final String description;
  final String image;
  final double price;

  StoreProduct({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.price,
  });

  factory StoreProduct.fromJson(Map<String, dynamic> json) {
    return StoreProduct(
      id: json["id"],
      title: json["title"],
      description: json["description"],
      image: json["image"],
      price: (json["price"] as num).toDouble(),
    );
  }
}