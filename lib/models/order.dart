import 'package:equatable/equatable.dart';
import 'address.dart';

enum OrderStatus {
  pending('PENDING', 'Chờ xác nhận'),
  confirmed('CONFIRMED', 'Đã xác nhận'),
  processing('PROCESSING', 'Đang xử lý'),
  shipped('SHIPPED', 'Đang giao'),
  delivered('DELIVERED', 'Đã giao'),
  cancelled('CANCELLED', 'Đã hủy');

  final String value;
  final String label;
  const OrderStatus(this.value, this.label);

  static OrderStatus fromString(String? value) {
    return OrderStatus.values.firstWhere(
      (e) => e.value == value?.toUpperCase(),
      orElse: () => OrderStatus.pending,
    );
  }
}

enum PaymentStatus {
  pending('PENDING', 'Chờ thanh toán'),
  paid('PAID', 'Đã thanh toán'),
  failed('FAILED', 'Thất bại'),
  refunded('REFUNDED', 'Đã hoàn tiền');

  final String value;
  final String label;
  const PaymentStatus(this.value, this.label);

  static PaymentStatus fromString(String? value) {
    return PaymentStatus.values.firstWhere(
      (e) => e.value == value?.toUpperCase(),
      orElse: () => PaymentStatus.pending,
    );
  }
}

class OrderItem extends Equatable {
  final int id;
  final int orderId;
  final int productId;
  final String productName;
  final String? productImage;
  final int quantity;
  final double unitPrice;
  final double totalPrice;

  const OrderItem({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.productName,
    this.productImage,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] ?? 0,
      orderId: json['orderId'] ?? 0,
      productId: json['productId'] ?? 0,
      productName: json['productName'] ?? '',
      productImage: json['productImage'],
      quantity: json['quantity'] ?? 1,
      unitPrice: (json['unitPrice'] ?? 0).toDouble(),
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderId': orderId,
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'quantity': quantity,
      'unitPrice': unitPrice,
      'totalPrice': totalPrice,
    };
  }

  @override
  List<Object?> get props => [
    id, orderId, productId, productName, productImage, quantity, unitPrice, totalPrice
  ];
}

class Order extends Equatable {
  final int id;
  final String orderNumber;
  final int userId;
  final int? addressId;
  final Address? address;
  final double subtotal;
  final double shippingFee;
  final double discountAmount;
  final double totalAmount;
  final OrderStatus status;
  final PaymentStatus paymentStatus;
  final String? shippingMethod;
  final String? trackingNumber;
  final String? notes;
  final List<OrderItem> items;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Order({
    required this.id,
    required this.orderNumber,
    required this.userId,
    this.addressId,
    this.address,
    required this.subtotal,
    this.shippingFee = 0,
    this.discountAmount = 0,
    required this.totalAmount,
    this.status = OrderStatus.pending,
    this.paymentStatus = PaymentStatus.pending,
    this.shippingMethod,
    this.trackingNumber,
    this.notes,
    this.items = const [],
    this.createdAt,
    this.updatedAt,
  });

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? 0,
      orderNumber: json['orderNumber'] ?? '',
      userId: json['userId'] ?? 0,
      addressId: json['addressId'],
      address: json['address'] != null ? Address.fromJson(json['address']) : null,
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      shippingFee: (json['shippingFee'] ?? 0).toDouble(),
      discountAmount: (json['discountAmount'] ?? 0).toDouble(),
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      status: OrderStatus.fromString(json['status']),
      paymentStatus: PaymentStatus.fromString(json['paymentStatus']),
      shippingMethod: json['shippingMethod'],
      trackingNumber: json['trackingNumber'],
      notes: json['notes'],
      items: json['items'] != null
          ? (json['items'] as List).map((e) => OrderItem.fromJson(e)).toList()
          : [],
      createdAt: json['createdAt'] != null 
          ? DateTime.tryParse(json['createdAt']) 
          : null,
      updatedAt: json['updatedAt'] != null 
          ? DateTime.tryParse(json['updatedAt']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderNumber': orderNumber,
      'userId': userId,
      'addressId': addressId,
      'subtotal': subtotal,
      'shippingFee': shippingFee,
      'discountAmount': discountAmount,
      'totalAmount': totalAmount,
      'status': status.value,
      'paymentStatus': paymentStatus.value,
      'shippingMethod': shippingMethod,
      'trackingNumber': trackingNumber,
      'notes': notes,
      'items': items.map((e) => e.toJson()).toList(),
    };
  }

  Order copyWith({
    int? id,
    String? orderNumber,
    int? userId,
    int? addressId,
    Address? address,
    double? subtotal,
    double? shippingFee,
    double? discountAmount,
    double? totalAmount,
    OrderStatus? status,
    PaymentStatus? paymentStatus,
    String? shippingMethod,
    String? trackingNumber,
    String? notes,
    List<OrderItem>? items,
  }) {
    return Order(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      userId: userId ?? this.userId,
      addressId: addressId ?? this.addressId,
      address: address ?? this.address,
      subtotal: subtotal ?? this.subtotal,
      shippingFee: shippingFee ?? this.shippingFee,
      discountAmount: discountAmount ?? this.discountAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      shippingMethod: shippingMethod ?? this.shippingMethod,
      trackingNumber: trackingNumber ?? this.trackingNumber,
      notes: notes ?? this.notes,
      items: items ?? this.items,
    );
  }

  @override
  List<Object?> get props => [
    id, orderNumber, userId, addressId, address, subtotal, shippingFee,
    discountAmount, totalAmount, status, paymentStatus, shippingMethod,
    trackingNumber, notes, items
  ];
}
