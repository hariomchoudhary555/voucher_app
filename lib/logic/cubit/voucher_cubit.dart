// lib/logic/cubit/voucher_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/voucher_repository.dart';
import '../state/voucher_state.dart';

class VoucherCubit extends Cubit<VoucherState> {
  final VoucherRepository _repository;

  VoucherCubit(this._repository) : super(const VoucherLoading()) {
    loadVoucher();
  }

  /// Step 1 — fetch from repository, emit loaded state
  Future<void> loadVoucher() async {
    emit(const VoucherLoading());
    try {
      final voucher = await _repository.fetchVoucher();
      emit(VoucherLoaded(
        voucher: voucher,
        amount: voucher.minAmount.toDouble(),
        quantity: 1,
        selectedMethod: voucher.discounts.first.method,
      ));
    } catch (e) {
      emit(VoucherError(e.toString()));
    }
  }

  /// Called whenever the user changes the amount input
  void onAmountChanged(String value) {
    final current = state;
    if (current is! VoucherLoaded) return;

    final parsed = double.tryParse(value) ?? 0;
    emit(current.copyWith(amount: parsed));
  }

  /// Called when the user taps UPI or CARD
  void onMethodSelected(String method) {
    final current = state;
    if (current is! VoucherLoaded) return;
    emit(current.copyWith(selectedMethod: method));
  }

  /// Increment quantity (+)
  void incrementQuantity() {
    final current = state;
    if (current is! VoucherLoaded) return;
    emit(current.copyWith(quantity: current.quantity + 1));
  }

  /// Decrement quantity (-)
  void decrementQuantity() {
    final current = state;
    if (current is! VoucherLoaded) return;
    if (current.quantity <= 1) return; // minimum 1
    emit(current.copyWith(quantity: current.quantity - 1));
  }
}
