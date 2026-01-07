import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/cart_item.dart';

class CartService {
  final ApiClient _apiClient = ApiClient.instance;

  /// Get all cart items by user
  Future<List<CartItem>> getCartByUser(int userId) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.cartByUser(userId));
      final List<dynamic> data = response.data;
      return data.map((e) => CartItem.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Add item to cart
  Future<CartItem> addToCart({
    required int userId,
    required int productId,
    required int quantity,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.cartAdd,
        queryParameters: {
          'userId': userId,
          'productId': productId,
          'quantity': quantity,
        },
      );
      return CartItem.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Update cart item quantity
  Future<CartItem> updateQuantity({
    required int cartItemId,
    required int quantity,
  }) async {
    try {
      final response = await _apiClient.put(
        ApiEndpoints.cartUpdateQuantity(cartItemId),
        queryParameters: {'quantity': quantity},
      );
      return CartItem.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Remove product from cart
  Future<void> removeFromCart({
    required int userId,
    required int productId,
  }) async {
    try {
      await _apiClient.delete(
        ApiEndpoints.cartRemoveProduct(userId, productId),
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Clear all items from cart
  Future<void> clearCart(int userId) async {
    try {
      await _apiClient.delete(ApiEndpoints.cartClear(userId));
    } catch (e) {
      rethrow;
    }
  }

  /// Get cart item by ID
  Future<CartItem> getCartItemById(int id) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.cartById(id));
      return CartItem.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Delete cart item by ID
  Future<void> deleteCartItem(int id) async {
    try {
      await _apiClient.delete(ApiEndpoints.cartById(id));
    } catch (e) {
      rethrow;
    }
  }
}
