import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/order.dart';

class OrderService {
  final ApiClient _apiClient = ApiClient.instance;

  /// Checkout - create order from cart
  Future<Order> checkout({
    required int userId,
    required int addressId,
    String? shippingMethod,
    String? paymentMethod,
    String? notes,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.checkout,
        data: {
          'userId': userId,
          'addressId': addressId,
          'shippingMethod': shippingMethod,
          'paymentMethod': paymentMethod,
          'notes': notes,
        },
      );
      return Order.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get all orders (Admin)
  Future<List<Order>> getAllOrders() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.orders);
      final List<dynamic> data = response.data;
      return data.map((e) => Order.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get order by ID
  Future<Order> getOrderById(int id) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.orderById(id));
      return Order.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get order by order number
  Future<Order> getOrderByNumber(String orderNumber) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.orderByNumber(orderNumber),
      );
      return Order.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get orders by user
  Future<List<Order>> getOrdersByUser(int userId) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.ordersByUser(userId));
      final List<dynamic> data = response.data;
      return data.map((e) => Order.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get orders by user and status
  Future<List<Order>> getOrdersByUserAndStatus(int userId, String status) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.ordersByUserAndStatus(userId, status),
      );
      final List<dynamic> data = response.data;
      return data.map((e) => Order.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get orders by status (Admin)
  Future<List<Order>> getOrdersByStatus(String status) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.ordersByStatus(status),
      );
      final List<dynamic> data = response.data;
      return data.map((e) => Order.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Update order status
  Future<Order> updateOrderStatus(int id, String status) async {
    try {
      final response = await _apiClient.put(
        ApiEndpoints.orderStatus(id),
        queryParameters: {'status': status},
      );
      return Order.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Update payment status
  Future<Order> updatePaymentStatus(int id, String paymentStatus) async {
    try {
      final response = await _apiClient.put(
        ApiEndpoints.orderPaymentStatus(id),
        queryParameters: {'paymentStatus': paymentStatus},
      );
      return Order.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Cancel order
  Future<Order> cancelOrder(int id) async {
    return updateOrderStatus(id, 'CANCELLED');
  }

  /// Get order items
  Future<List<OrderItem>> getOrderItems(int orderId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.orderItemsByOrder(orderId),
      );
      final List<dynamic> data = response.data;
      return data.map((e) => OrderItem.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
