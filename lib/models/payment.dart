import 'package:equatable/equatable.dart';

enum PaymentMethod {
  cash('CASH', 'Tiền mặt'),
  bankTransfer('BANK_TRANSFER', 'Chuyển khoản'),
  creditCard('CREDIT_CARD', 'Thẻ tín dụng'),
  eWallet('E_WALLET', 'Ví điện tử');

  final String value;
  final String label;
  const PaymentMethod(this.value, this.label);

  static PaymentMethod fromString(String? value) {
    return PaymentMethod.values.firstWhere(
      (e) => e.value == value?.toUpperCase(),
      orElse: () => PaymentMethod.cash,
    );
  }
}

enum PaymentGateway {
  vnpay('VNPAY', 'VNPay'),
  momo('MOMO', 'MoMo'),
  zalopay('ZALOPAY', 'ZaloPay'),
  paypal('PAYPAL', 'PayPal');

  final String value;
  final String label;
  const PaymentGateway(this.value, this.label);

  static PaymentGateway? fromString(String? value) {
    if (value == null) return null;
    return PaymentGateway.values.firstWhere(
      (e) => e.value == value.toUpperCase(),
      orElse: () => PaymentGateway.vnpay,
    );
  }
}

enum TransactionStatus {
  pending('PENDING', 'Đang chờ'),
  processing('PROCESSING', 'Đang xử lý'),
  completed('COMPLETED', 'Hoàn thành'),
  failed('FAILED', 'Thất bại'),
  refunded('REFUNDED', 'Đã hoàn tiền');

  final String value;
  final String label;
  const TransactionStatus(this.value, this.label);

  static TransactionStatus fromString(String? value) {
    return TransactionStatus.values.firstWhere(
      (e) => e.value == value?.toUpperCase(),
      orElse: () => TransactionStatus.pending,
    );
  }
}

class Payment extends Equatable {
  final int id;
  final int orderId;
  final int userId;
  final String? transactionId;
  final PaymentMethod paymentMethod;
  final PaymentGateway? paymentGateway;
  final double amount;
  final TransactionStatus status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Payment({
    required this.id,
    required this.orderId,
    required this.userId,
    this.transactionId,
    required this.paymentMethod,
    this.paymentGateway,
    required this.amount,
    this.status = TransactionStatus.pending,
    this.createdAt,
    this.updatedAt,
  });

  bool get isCompleted => status == TransactionStatus.completed;
  bool get isFailed => status == TransactionStatus.failed;

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'] ?? 0,
      orderId: json['orderId'] ?? 0,
      userId: json['userId'] ?? 0,
      transactionId: json['transactionId'],
      paymentMethod: PaymentMethod.fromString(json['paymentMethod']),
      paymentGateway: PaymentGateway.fromString(json['paymentGateway']),
      amount: (json['amount'] ?? 0).toDouble(),
      status: TransactionStatus.fromString(json['status']),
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
      'orderId': orderId,
      'userId': userId,
      'transactionId': transactionId,
      'paymentMethod': paymentMethod.value,
      'paymentGateway': paymentGateway?.value,
      'amount': amount,
      'status': status.value,
    };
  }

  Payment copyWith({
    int? id,
    int? orderId,
    int? userId,
    String? transactionId,
    PaymentMethod? paymentMethod,
    PaymentGateway? paymentGateway,
    double? amount,
    TransactionStatus? status,
  }) {
    return Payment(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      userId: userId ?? this.userId,
      transactionId: transactionId ?? this.transactionId,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentGateway: paymentGateway ?? this.paymentGateway,
      amount: amount ?? this.amount,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    id, orderId, userId, transactionId, paymentMethod, 
    paymentGateway, amount, status
  ];
}
