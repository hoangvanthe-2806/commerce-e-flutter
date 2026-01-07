import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/product.dart';

class ProductService {
  final ApiClient _apiClient = ApiClient.instance;

  /// Get all products
  Future<List<Product>> getAllProducts() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.products);
      final List<dynamic> data = response.data;
      return data.map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get product by ID
  Future<Product> getProductById(int id) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.productById(id));
      return Product.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get products by category
  Future<List<Product>> getProductsByCategory(int categoryId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.productsByCategory(categoryId),
      );
      final List<dynamic> data = response.data;
      return data.map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get product images
  Future<List<ProductImage>> getProductImages(int productId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.productImages(productId),
      );
      final List<dynamic> data = response.data;
      return data.map((e) => ProductImage.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Search products (client-side filtering for now)
  Future<List<Product>> searchProducts(String query) async {
    try {
      final products = await getAllProducts();
      final lowerQuery = query.toLowerCase();
      return products.where((p) => 
        p.name.toLowerCase().contains(lowerQuery) ||
        (p.description?.toLowerCase().contains(lowerQuery) ?? false)
      ).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Create product (Admin)
  Future<Product> createProduct(Product product) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.products,
        data: product.toJson(),
      );
      return Product.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Update product (Admin)
  Future<Product> updateProduct(int id, Product product) async {
    try {
      final response = await _apiClient.put(
        ApiEndpoints.productById(id),
        data: product.toJson(),
      );
      return Product.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Delete product (Admin)
  Future<void> deleteProduct(int id) async {
    try {
      await _apiClient.delete(ApiEndpoints.productById(id));
    } catch (e) {
      rethrow;
    }
  }
}
