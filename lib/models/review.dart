import 'package:equatable/equatable.dart';

enum ReviewStatus {
  pending('PENDING', 'Chờ duyệt'),
  approved('APPROVED', 'Đã duyệt'),
  rejected('REJECTED', 'Từ chối');

  final String value;
  final String label;
  const ReviewStatus(this.value, this.label);

  static ReviewStatus fromString(String? value) {
    return ReviewStatus.values.firstWhere(
      (e) => e.value == value?.toUpperCase(),
      orElse: () => ReviewStatus.pending,
    );
  }
}

class Review extends Equatable {
  final int id;
  final int userId;
  final int productId;
  final int? orderId;
  final String? userName;
  final String? userAvatar;
  final int rating; // 1-5
  final String? comment;
  final String? reply;
  final String? replyBy;
  final ReviewStatus status;
  final bool isVerifiedPurchase;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Review({
    required this.id,
    required this.userId,
    required this.productId,
    this.orderId,
    this.userName,
    this.userAvatar,
    required this.rating,
    this.comment,
    this.reply,
    this.replyBy,
    this.status = ReviewStatus.pending,
    this.isVerifiedPurchase = false,
    this.createdAt,
    this.updatedAt,
  });

  bool get hasReply => reply != null && reply!.isNotEmpty;
  bool get isApproved => status == ReviewStatus.approved;

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? 0,
      productId: json['productId'] ?? 0,
      orderId: json['orderId'],
      userName: json['userName'],
      userAvatar: json['userAvatar'],
      rating: json['rating'] ?? 5,
      comment: json['comment'],
      reply: json['reply'],
      replyBy: json['replyBy'],
      status: ReviewStatus.fromString(json['status']),
      isVerifiedPurchase: json['isVerifiedPurchase'] ?? json['verifiedPurchase'] ?? false,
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
      'userId': userId,
      'productId': productId,
      'orderId': orderId,
      'rating': rating,
      'comment': comment,
      'reply': reply,
      'replyBy': replyBy,
      'status': status.value,
      'isVerifiedPurchase': isVerifiedPurchase,
    };
  }

  Review copyWith({
    int? id,
    int? userId,
    int? productId,
    int? orderId,
    String? userName,
    String? userAvatar,
    int? rating,
    String? comment,
    String? reply,
    String? replyBy,
    ReviewStatus? status,
    bool? isVerifiedPurchase,
  }) {
    return Review(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      productId: productId ?? this.productId,
      orderId: orderId ?? this.orderId,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      reply: reply ?? this.reply,
      replyBy: replyBy ?? this.replyBy,
      status: status ?? this.status,
      isVerifiedPurchase: isVerifiedPurchase ?? this.isVerifiedPurchase,
    );
  }

  @override
  List<Object?> get props => [
    id, userId, productId, orderId, userName, userAvatar, 
    rating, comment, reply, replyBy, status, isVerifiedPurchase
  ];
}

class ProductRatingSummary {
  final int productId;
  final double averageRating;
  final int totalReviews;
  final Map<int, int> ratingDistribution; // rating -> count

  const ProductRatingSummary({
    required this.productId,
    required this.averageRating,
    required this.totalReviews,
    this.ratingDistribution = const {},
  });

  factory ProductRatingSummary.fromJson(Map<String, dynamic> json) {
    return ProductRatingSummary(
      productId: json['productId'] ?? 0,
      averageRating: (json['averageRating'] ?? 0).toDouble(),
      totalReviews: json['totalReviews'] ?? json['count'] ?? 0,
      ratingDistribution: json['ratingDistribution'] != null
          ? Map<int, int>.from(json['ratingDistribution'])
          : {},
    );
  }
}
