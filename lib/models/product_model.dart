class ProductModel {
  final String title;
  final String image;
  final String description;
  final double price;
  final double discounnt;
  final bool isDiscount;

  ProductModel({
    required this.title,
    required this.image,
    required this.description,
    required this.price,
    required this.discounnt,
    required this.isDiscount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    title: json['title'],
    image: json['image'],
    description: json['description'],
    price: (json['price'] as num).toDouble(),
    discounnt: (json['discount'] as num).toDouble(),
    isDiscount: json['isDiscount'] as bool,
  );
}
