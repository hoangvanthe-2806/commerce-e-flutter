import 'package:equatable/equatable.dart';
import '../../models/product.dart';

abstract class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object?> get props => [];
}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<Product> products;
  final bool hasReachedMax;

  const ProductLoaded({
    required this.products,
    this.hasReachedMax = false,
  });

  ProductLoaded copyWith({
    List<Product>? products,
    bool? hasReachedMax,
  }) {
    return ProductLoaded(
      products: products ?? this.products,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [products, hasReachedMax];
}

class ProductDetailLoaded extends ProductState {
  final Product product;
  final List<ProductImage> images;

  const ProductDetailLoaded({
    required this.product,
    this.images = const [],
  });

  @override
  List<Object?> get props => [product, images];
}

class ProductSearchResult extends ProductState {
  final List<Product> products;
  final String query;

  const ProductSearchResult({
    required this.products,
    required this.query,
  });

  @override
  List<Object?> get props => [products, query];
}

class ProductError extends ProductState {
  final String message;

  const ProductError(this.message);

  @override
  List<Object?> get props => [message];
}
