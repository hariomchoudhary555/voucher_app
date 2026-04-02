// lib/ui/widgets/payment_method_widget.dart

import 'package:flutter/material.dart';
import '../../data/models/voucher_model.dart';
import 'app_colors.dart';

class PaymentMethodWidget extends StatelessWidget {
  final List<Discount> discounts;
  final String selectedMethod;
  final ValueChanged<String> onSelected;

  const PaymentMethodWidget({
    super.key,
    required this.discounts,
    required this.selectedMethod,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: discounts.map((discount) {
        final isSelected = discount.method == selectedMethod;
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: _MethodChip(
            discount: discount,
            isSelected: isSelected,
            onTap: () => onSelected(discount.method),
          ),
        );
      }).toList(),
    );
  }
}

class _MethodChip extends StatelessWidget {
  final Discount discount;
  final bool isSelected;
  final VoidCallback onTap;

  const _MethodChip({
    required this.discount,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryLight : AppColors.white,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Row(
              children: [
                // Method icon
                _buildIcon(discount.method),
                const SizedBox(width: 6),
                Text(
                  discount.method,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: isSelected ? AppColors.primary : AppColors.textDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${discount.percent}% OFF',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 12,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon(String method) {
    if (method == 'UPI') {
      return Container(
        width: 22,
        height: 22,
        decoration: const BoxDecoration(
          color: Colors.deepPurple,
          shape: BoxShape.circle,
        ),
        child: const Center(
          child: Text('↗', style: TextStyle(color: Colors.white, fontSize: 12)),
        ),
      );
    }
    // CARD icon
    return Container(
      width: 28,
      height: 18,
      decoration: BoxDecoration(
        color: Colors.blue.shade700,
        borderRadius: BorderRadius.circular(3),
      ),
      child: const Center(
        child: Text(
          'VISA',
          style: TextStyle(
            color: Colors.white,
            fontSize: 7,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
