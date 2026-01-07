import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/category.dart';

class CategoryService {
  final ApiClient _apiClient = ApiClient.instance;

  /// Get all categories (flat list)
  Future<List<Category>> getAllCategories() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.categories);
      final List<dynamic> data = response.data;
      return data.map((e) => Category.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get category tree (nested structure)
  Future<List<Category>> getCategoryTree() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.categoryTree);
      final List<dynamic> data = response.data;
      return data.map((e) => Category.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get category by ID
  Future<Category> getCategoryById(int id) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.categoryById(id));
      return Category.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get child categories by parent ID
  Future<List<Category>> getChildCategories(int parentId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.childCategories(parentId),
      );
      final List<dynamic> data = response.data;
      return data.map((e) => Category.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Create category (Admin)
  Future<Category> createCategory(Category category) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.categories,
        data: category.toJson(),
      );
      return Category.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Update category (Admin)
  Future<Category> updateCategory(int id, Category category) async {
    try {
      final response = await _apiClient.put(
        ApiEndpoints.categoryById(id),
        data: category.toJson(),
      );
      return Category.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Delete category (Admin)
  Future<void> deleteCategory(int id) async {
    try {
      await _apiClient.delete(ApiEndpoints.categoryById(id));
    } catch (e) {
      rethrow;
    }
  }
}
