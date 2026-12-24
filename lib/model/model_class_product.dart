class ProductModelClass {
  final int id;
  final String image;
  final String title;
  final double price;
  final String description;
  final int quantity;

  ProductModelClass({
    required this.id,
    required this.image,
    required this.title,
    required this.price,
    required this.description,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'title': title,
      'price': price,
      'description': description,
      'quantity': quantity,
    };
  }

  factory ProductModelClass.fromJson(Map<String, dynamic> json) {
    return ProductModelClass(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
      title: json['title'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? '',
      quantity: json['quantity'] ?? 0,
    );
  }
}