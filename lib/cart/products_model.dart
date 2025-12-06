import 'package:equatable/equatable.dart';

class ProductsModel extends Equatable {
  final String id;
  final String name;
  final double price;
  final int quantity;

  ProductsModel({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
  });

  factory ProductsModel.fromJson(Map<String, dynamic> json) {
    return ProductsModel(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'quantity': quantity,
    };
  }

  @override
  // TODO: implement props
  List<Object?> get props =>[id, name, price, quantity];
}
