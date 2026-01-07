import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/order.dart';
import '../../services/order_service.dart';
import 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  final OrderService _orderService = OrderService();
  List<Order> _orders = [];

  OrderCubit() : super(OrderInitial());

  List<Order> get orders => _orders;

  /// Load orders for user
  Future<void> loadOrders(int userId) async {
    emit(OrderLoading());
    try {
      _orders = await _orderService.getOrdersByUser(userId);
      // Sort by date, newest first
      _orders.sort((a, b) => (b.createdAt ?? DateTime.now())
          .compareTo(a.createdAt ?? DateTime.now()));
      emit(OrdersLoaded(orders: _orders));
    } catch (e) {
      emit(OrderError(_getErrorMessage(e)));
    }
  }

  /// Load orders by status
  Future<void> loadOrdersByStatus(int userId, OrderStatus status) async {
    emit(OrderLoading());
    try {
      final orders = await _orderService.getOrdersByUserAndStatus(
        userId, 
        status.value,
      );
      emit(OrdersLoaded(orders: orders, filterStatus: status));
    } catch (e) {
      emit(OrderError(_getErrorMessage(e)));
    }
  }

  /// Load order detail
  Future<void> loadOrderDetail(int orderId) async {
    emit(OrderLoading());
    try {
      final order = await _orderService.getOrderById(orderId);
      emit(OrderDetailLoaded(order));
    } catch (e) {
      emit(OrderError(_getErrorMessage(e)));
    }
  }

  /// Checkout from cart
  Future<void> checkout({
    required int userId,
    required int addressId,
    String? shippingMethod,
    String? paymentMethod,
    String? notes,
  }) async {
    emit(OrderLoading());
    try {
      final order = await _orderService.checkout(
        userId: userId,
        addressId: addressId,
        shippingMethod: shippingMethod,
        paymentMethod: paymentMethod,
        notes: notes,
      );
      emit(OrderCheckoutSuccess(order));
    } catch (e) {
      emit(OrderError(_getErrorMessage(e)));
    }
  }

  /// Cancel order
  Future<void> cancelOrder(int orderId, int userId) async {
    try {
      await _orderService.cancelOrder(orderId);
      // Reload orders
      await loadOrders(userId);
    } catch (e) {
      emit(OrderError(_getErrorMessage(e)));
    }
  }

  /// Get orders by status from cached list
  List<Order> getOrdersByStatus(OrderStatus status) {
    return _orders.where((o) => o.status == status).toList();
  }

  String _getErrorMessage(dynamic error) {
    if (error.toString().contains('SocketException') ||
        error.toString().contains('Connection')) {
      return 'Không thể kết nối đến server';
    }
    return 'Đã có lỗi xảy ra. Vui lòng thử lại.';
  }
}
