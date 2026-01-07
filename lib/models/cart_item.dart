import 'package:equatable/equatable.dart';
import 'product.dart';

class CartItem extends Equatable {
  final int id;
  final int userId;
  final int productId;
  final Product? product;
  final int quantity;
  final double unitPrice;

  const CartItem({
    required this.id,
    required this.userId,
    required this.productId,
    this.product,
    required this.quantity,
    required this.unitPrice,
  });

  double get totalPrice => unitPrice * quantity;

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? 0,
      productId: json['productId'] ?? (json['product']?['id'] ?? 0),
      product: json['product'] != null ? Product.fromJson(json['product']) : null,
      quantity: json['quantity'] ?? 1,
      unitPrice: (json['unitPrice'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'productId': productId,
      'quantity': quantity,
      'unitPrice': unitPrice,
    };
  }

  CartItem copyWith({
    int? id,
    int? userId,
    int? productId,
    Product? product,
    int? quantity,
    double? unitPrice,
  }) {
    return CartItem(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      productId: productId ?? this.productId,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }

  @override
  List<Object?> get props => [id, userId, productId, product, quantity, unitPrice];
}
