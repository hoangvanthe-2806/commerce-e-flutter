import 'package:equatable/equatable.dart';

class ProductImage extends Equatable {
  final int id;
  final int productId;
  final String url;
  final String? altText;
  final bool isPrimary;
  final int sortOrder;

  const ProductImage({
    required this.id,
    required this.productId,
    required this.url,
    this.altText,
    this.isPrimary = false,
    this.sortOrder = 0,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      id: json['id'] ?? 0,
      productId: json['productId'] ?? 0,
      url: json['url'] ?? '',
      altText: json['altText'],
      isPrimary: json['isPrimary'] ?? json['primary'] ?? false,
      sortOrder: json['sortOrder'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'url': url,
      'altText': altText,
      'isPrimary': isPrimary,
      'sortOrder': sortOrder,
    };
  }

  @override
  List<Object?> get props => [id, productId, url, altText, isPrimary, sortOrder];
}

class Product extends Equatable {
  final int id;
  final String name;
  final String slug;
  final String? description;
  final int? categoryId;
  final double price;
  final int stock;
  final int status; // 0: inactive, 1: active
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<ProductImage> images;

  const Product({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.categoryId,
    required this.price,
    required this.stock,
    this.status = 1,
    this.createdAt,
    this.updatedAt,
    this.images = const [],
  });

  bool get isActive => status == 1;
  bool get isInStock => stock > 0;
  
  String? get primaryImageUrl {
    final primary = images.where((img) => img.isPrimary).firstOrNull;
    return primary?.url ?? images.firstOrNull?.url;
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      description: json['description'],
      categoryId: json['categoryId'],
      price: (json['price'] ?? 0).toDouble(),
      stock: json['stock'] ?? 0,
      status: json['status'] ?? 1,
      createdAt: json['createdAt'] != null 
          ? DateTime.tryParse(json['createdAt']) 
          : null,
      updatedAt: json['updatedAt'] != null 
          ? DateTime.tryParse(json['updatedAt']) 
          : null,
      images: json['images'] != null
          ? (json['images'] as List).map((e) => ProductImage.fromJson(e)).toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'categoryId': categoryId,
      'price': price,
      'stock': stock,
      'status': status,
      'images': images.map((e) => e.toJson()).toList(),
    };
  }

  Product copyWith({
    int? id,
    String? name,
    String? slug,
    String? description,
    int? categoryId,
    double? price,
    int? stock,
    int? status,
    List<ProductImage>? images,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      status: status ?? this.status,
      images: images ?? this.images,
    );
  }

  @override
  List<Object?> get props => [
    id, name, slug, description, categoryId, price, stock, status, images
  ];
}
