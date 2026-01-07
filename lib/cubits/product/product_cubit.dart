import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/product.dart';
import '../../services/product_service.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductService _productService = ProductService();
  List<Product> _allProducts = [];

  ProductCubit() : super(ProductInitial());

  List<Product> get allProducts => _allProducts;

  /// Load all products
  Future<void> loadProducts() async {
    emit(ProductLoading());
    try {
      final products = await _productService.getAllProducts();
      _allProducts = products;
      emit(ProductLoaded(products: products));
    } catch (e) {
      emit(ProductError(_getErrorMessage(e)));
    }
  }

  /// Load products by category
  Future<void> loadProductsByCategory(int categoryId) async {
    emit(ProductLoading());
    try {
      final products = await _productService.getProductsByCategory(categoryId);
      emit(ProductLoaded(products: products));
    } catch (e) {
      emit(ProductError(_getErrorMessage(e)));
    }
  }

  /// Load product detail
  Future<void> loadProductDetail(int productId) async {
    emit(ProductLoading());
    try {
      final product = await _productService.getProductById(productId);
      final images = await _productService.getProductImages(productId);
      emit(ProductDetailLoaded(product: product, images: images));
    } catch (e) {
      emit(ProductError(_getErrorMessage(e)));
    }
  }

  /// Search products
  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      emit(ProductLoaded(products: _allProducts));
      return;
    }
    
    emit(ProductLoading());
    try {
      final products = await _productService.searchProducts(query);
      emit(ProductSearchResult(products: products, query: query));
    } catch (e) {
      emit(ProductError(_getErrorMessage(e)));
    }
  }

  /// Get featured products (first 8 products)
  List<Product> get featuredProducts {
    return _allProducts.take(8).toList();
  }

  /// Get products sorted by price (low to high)
  List<Product> getProductsSortedByPrice({bool ascending = true}) {
    final sorted = List<Product>.from(_allProducts);
    sorted.sort((a, b) => ascending 
        ? a.price.compareTo(b.price) 
        : b.price.compareTo(a.price));
    return sorted;
  }

  /// Filter products by price range
  List<Product> filterByPriceRange(double minPrice, double maxPrice) {
    return _allProducts
        .where((p) => p.price >= minPrice && p.price <= maxPrice)
        .toList();
  }

  String _getErrorMessage(dynamic error) {
    if (error.toString().contains('SocketException') ||
        error.toString().contains('Connection')) {
      return 'Không thể kết nối đến server';
    }
    return 'Không thể tải sản phẩm. Vui lòng thử lại.';
  }
}
