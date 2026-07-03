import 'category.dart';

class Item {
  final int id;
  final int categoryId;
  final String name;
  final int quantity;
  final double price;
  final Category? category;

  Item({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.quantity,
    required this.price,
    this.category,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      categoryId: json['category_id'],
      name: json['name'],
      quantity: json['quantity'],
      price: double.parse(json['price'].toString()),
      category: json['category'] != null ? Category.fromJson(json['category']) : null,
    );
  }
}