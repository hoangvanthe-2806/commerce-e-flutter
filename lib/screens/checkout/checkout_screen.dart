import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../cubits/auth/auth_cubit.dart';
import '../../cubits/cart/cart_cubit.dart';
import '../../cubits/cart/cart_state.dart';
import '../../cubits/order/order_cubit.dart';
import '../../cubits/order/order_state.dart';
import '../../models/address.dart';
import '../order/order_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int? _selectedAddressId;
  String _paymentMethod = 'CASH';
  String _shippingMethod = 'STANDARD';
  final TextEditingController _notesController = TextEditingController();

  // Mock address for demo
  final Address _mockAddress = const Address(
    id: 1,
    userId: 1,
    fullName: 'Nguyễn Văn A',
    phoneNumber: '0901234567',
    address: '123 Đường ABC',
    ward: 'Phường 1',
    district: 'Quận 1',
    city: 'TP. Hồ Chí Minh',
    isDefault: true,
  );

  String _formatPrice(double price) {
    final formatter = NumberFormat.currency(
      locale: 'vi_VN',
      symbol: '₫',
      decimalDigits: 0,
    );
    return formatter.format(price);
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Thanh toán'),
        backgroundColor: AppColors.surface,
        elevation: 0,
      ),
      body: BlocConsumer<OrderCubit, OrderState>(
        listener: (context, state) {
          if (state is OrderCheckoutSuccess) {
            // Clear cart and navigate to success
            final userId = context.read<AuthCubit>().currentUserId;
            if (userId != null) {
              context.read<CartCubit>().clearCart(userId);
            }
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => OrderSuccessScreen(order: state.order),
              ),
            );
          } else if (state is OrderError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, orderState) {
          return BlocBuilder<CartCubit, CartState>(
            builder: (context, cartState) {
              final items = cartState is CartLoaded ? cartState.items : [];
              final subtotal = cartState is CartLoaded ? cartState.subtotal : 0.0;
              final shippingFee = _shippingMethod == 'EXPRESS' ? 50000.0 : 25000.0;
              final total = subtotal + shippingFee;

              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          // Delivery Address
                          _buildSection(
                            title: 'Địa chỉ giao hàng',
                            child: _buildAddressCard(),
                          ),

                          // Shipping Method
                          _buildSection(
                            title: 'Phương thức vận chuyển',
                            child: _buildShippingOptions(),
                          ),

                          // Payment Method
                          _buildSection(
                            title: 'Phương thức thanh toán',
                            child: _buildPaymentOptions(),
                          ),

                          // Order Items
                          _buildSection(
                            title: 'Sản phẩm (${items.length})',
                            child: Column(
                              children: items.map((item) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 6),
                                  child: Row(
                                    children: [
                                      Text(
                                        '${item.quantity}x',
                                        style: const TextStyle(
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          item.product?.name ?? 'Sản phẩm',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Text(
                                        _formatPrice(item.totalPrice),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),

                          // Notes
                          _buildSection(
                            title: 'Ghi chú',
                            child: TextField(
                              controller: _notesController,
                              maxLines: 2,
                              decoration: const InputDecoration(
                                hintText: 'Ghi chú cho đơn hàng (tùy chọn)',
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),

                  // Bottom Summary
                  _buildBottomSummary(
                    subtotal: subtotal,
                    shippingFee: shippingFee,
                    total: total,
                    isLoading: orderState is OrderLoading,
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      color: AppColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildAddressCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _mockAddress.fullName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _mockAddress.phoneNumber,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _mockAddress.fullAddress,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.textHint),
        ],
      ),
    );
  }

  Widget _buildShippingOptions() {
    return Column(
      children: [
        _buildRadioOption(
          value: 'STANDARD',
          groupValue: _shippingMethod,
          title: 'Giao hàng tiêu chuẩn',
          subtitle: '25.000₫ • 3-5 ngày',
          onChanged: (value) => setState(() => _shippingMethod = value!),
        ),
        _buildRadioOption(
          value: 'EXPRESS',
          groupValue: _shippingMethod,
          title: 'Giao hàng nhanh',
          subtitle: '50.000₫ • 1-2 ngày',
          onChanged: (value) => setState(() => _shippingMethod = value!),
        ),
      ],
    );
  }

  Widget _buildPaymentOptions() {
    return Column(
      children: [
        _buildRadioOption(
          value: 'CASH',
          groupValue: _paymentMethod,
          title: 'Thanh toán khi nhận hàng',
          subtitle: 'COD',
          icon: Icons.money,
          onChanged: (value) => setState(() => _paymentMethod = value!),
        ),
        _buildRadioOption(
          value: 'BANK_TRANSFER',
          groupValue: _paymentMethod,
          title: 'Chuyển khoản ngân hàng',
          subtitle: 'ATM/Internet Banking',
          icon: Icons.account_balance,
          onChanged: (value) => setState(() => _paymentMethod = value!),
        ),
        _buildRadioOption(
          value: 'E_WALLET',
          groupValue: _paymentMethod,
          title: 'Ví điện tử',
          subtitle: 'MoMo, ZaloPay, VNPay',
          icon: Icons.account_balance_wallet,
          onChanged: (value) => setState(() => _paymentMethod = value!),
        ),
      ],
    );
  }

  Widget _buildRadioOption({
    required String value,
    required String groupValue,
    required String title,
    required String subtitle,
    IconData? icon,
    required ValueChanged<String?> onChanged,
  }) {
    final isSelected = value == groupValue;
    return GestureDetector(
      onTap: () => onChanged(value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.05) : AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: isSelected ? AppColors.primary : AppColors.textSecondary),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: isSelected ? AppColors.primary : AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Radio<String>(
              value: value,
              groupValue: groupValue,
              onChanged: onChanged,
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomSummary({
    required double subtotal,
    required double shippingFee,
    required double total,
    required bool isLoading,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildPriceRow('Tạm tính', _formatPrice(subtotal)),
            const SizedBox(height: 6),
            _buildPriceRow('Phí vận chuyển', _formatPrice(shippingFee)),
            const Divider(height: 16),
            _buildPriceRow(
              'Tổng cộng',
              _formatPrice(total),
              isTotal: true,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : _placeOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Đặt hàng',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 20 : 14,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
            color: isTotal ? AppColors.primary : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  void _placeOrder() {
    final userId = context.read<AuthCubit>().currentUserId;
    if (userId == null) return;

    context.read<OrderCubit>().checkout(
      userId: userId,
      addressId: _mockAddress.id,
      shippingMethod: _shippingMethod,
      paymentMethod: _paymentMethod,
      notes: _notesController.text.isNotEmpty ? _notesController.text : null,
    );
  }
}
