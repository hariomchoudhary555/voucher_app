// lib/logic/state/voucher_state.dart

import 'package:equatable/equatable.dart';
import '../../data/models/voucher_model.dart';

/// All possible states for the voucher screen
abstract class VoucherState extends Equatable {
  const VoucherState();

  @override
  List<Object?> get props => [];
}

/// Initial / loading state
class VoucherLoading extends VoucherState {
  const VoucherLoading();
}

/// Error state
class VoucherError extends VoucherState {
  final String message;
  const VoucherError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Loaded + interactive state — holds all UI data
class VoucherLoaded extends VoucherState {
  final VoucherModel voucher;
  final double amount;         // entered amount
  final int quantity;          // stepper value
  final String selectedMethod; // "UPI" or "CARD"

  const VoucherLoaded({
    required this.voucher,
    required this.amount,
    required this.quantity,
    required this.selectedMethod,
  });

  // ── Computed values ──────────────────────────────────────────────────────
  int get discountPercent {
    final match = voucher.discounts
        .where((d) => d.method == selectedMethod)
        .toList();
    return match.isEmpty ? 0 : match.first.percent;
  }

  double get discountAmount => amount * discountPercent / 100;
  double get youPay => (amount - discountAmount) * quantity;
  double get savings => discountAmount * quantity;

  bool get isAmountValid =>
      amount >= voucher.minAmount && amount <= voucher.maxAmount;

  /// Pay button is enabled only when:
  /// 1. disablePurchase flag is false
  /// 2. amount is within valid range
  bool get isPayEnabled => !voucher.disablePurchase && isAmountValid;

  VoucherLoaded copyWith({
    double? amount,
    int? quantity,
    String? selectedMethod,
  }) {
    return VoucherLoaded(
      voucher: voucher,
      amount: amount ?? this.amount,
      quantity: quantity ?? this.quantity,
      selectedMethod: selectedMethod ?? this.selectedMethod,
    );
  }

  @override
  List<Object?> get props => [voucher, amount, quantity, selectedMethod];
}
