import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/cart_item.dart';
import '../../services/cart_service.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartService _cartService = CartService();
  List<CartItem> _items = [];

  CartCubit() : super(CartInitial());

  List<CartItem> get items => _items;
  int get itemCount => _items.length;
  int get totalQuantity => _items.fold(0, (sum, item) => sum + item.quantity);
  double get subtotal => _items.fold(0, (sum, item) => sum + item.totalPrice);

  /// Load cart items for user
  Future<void> loadCart(int userId) async {
    emit(CartLoading());
    try {
      _items = await _cartService.getCartByUser(userId);
      emit(CartLoaded(items: _items));
    } catch (e) {
      emit(CartError(_getErrorMessage(e)));
    }
  }

  /// Add item to cart
  Future<void> addToCart({
    required int userId,
    required int productId,
    int quantity = 1,
  }) async {
    try {
      await _cartService.addToCart(
        userId: userId,
        productId: productId,
        quantity: quantity,
      );
      
      // Reload cart to get updated data
      _items = await _cartService.getCartByUser(userId);
      emit(CartOperationSuccess(
        message: 'Đã thêm vào giỏ hàng',
        items: _items,
      ));
    } catch (e) {
      emit(CartError(_getErrorMessage(e)));
      // Restore previous state
      emit(CartLoaded(items: _items));
    }
  }

  /// Update item quantity
  Future<void> updateQuantity({
    required int userId,
    required int cartItemId,
    required int quantity,
  }) async {
    if (quantity <= 0) {
      await removeItem(userId: userId, cartItemId: cartItemId);
      return;
    }
    
    try {
      await _cartService.updateQuantity(
        cartItemId: cartItemId,
        quantity: quantity,
      );
      
      // Reload cart
      _items = await _cartService.getCartByUser(userId);
      emit(CartLoaded(items: _items));
    } catch (e) {
      emit(CartError(_getErrorMessage(e)));
      emit(CartLoaded(items: _items));
    }
  }

  /// Increment item quantity
  Future<void> incrementQuantity(int userId, CartItem item) async {
    await updateQuantity(
      userId: userId,
      cartItemId: item.id,
      quantity: item.quantity + 1,
    );
  }

  /// Decrement item quantity
  Future<void> decrementQuantity(int userId, CartItem item) async {
    await updateQuantity(
      userId: userId,
      cartItemId: item.id,
      quantity: item.quantity - 1,
    );
  }

  /// Remove item from cart
  Future<void> removeItem({
    required int userId,
    required int cartItemId,
  }) async {
    try {
      await _cartService.deleteCartItem(cartItemId);
      
      // Reload cart
      _items = await _cartService.getCartByUser(userId);
      emit(CartOperationSuccess(
        message: 'Đã xóa khỏi giỏ hàng',
        items: _items,
      ));
    } catch (e) {
      emit(CartError(_getErrorMessage(e)));
      emit(CartLoaded(items: _items));
    }
  }

  /// Clear all items from cart
  Future<void> clearCart(int userId) async {
    try {
      await _cartService.clearCart(userId);
      _items = [];
      emit(CartOperationSuccess(
        message: 'Đã xóa toàn bộ giỏ hàng',
        items: _items,
      ));
    } catch (e) {
      emit(CartError(_getErrorMessage(e)));
      emit(CartLoaded(items: _items));
    }
  }

  String _getErrorMessage(dynamic error) {
    if (error.toString().contains('SocketException') ||
        error.toString().contains('Connection')) {
      return 'Không thể kết nối đến server';
    }
    return 'Đã có lỗi xảy ra. Vui lòng thử lại.';
  }
}
