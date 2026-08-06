class Product {
  final String id;
  final String image;
  final String title;
  final String price;

  Product({
    required this.id,
    required this.image,
    required this.title,
    required this.price,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Product && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
