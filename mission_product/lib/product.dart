class Product {
  int id;
  String title;
  double price;
  String description;
  String imgUrl;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.imgUrl,
  });
  factory Product.fromJSON(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] as num).toInt(),
      title: json['title'] ?? "",
      price: (json['price'] as num).toDouble(),
      description: json['description'] ?? "",
      imgUrl: json['imgUrl'] ?? "",
    );
  }
}
