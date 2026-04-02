// lib/ui/screens/voucher_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/cubit/voucher_cubit.dart';
import '../../logic/state/voucher_state.dart';
import '../widgets/app_colors.dart';
import '../widgets/header_widget.dart';
import '../widgets/amount_input_widget.dart';
import '../widgets/summary_card_widget.dart';
import '../widgets/payment_method_widget.dart';
import '../widgets/quantity_stepper_widget.dart';
import '../widgets/redeem_steps_widget.dart';
import '../widgets/pay_button_widget.dart';

class VoucherScreen extends StatelessWidget {
  const VoucherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: BlocBuilder<VoucherCubit, VoucherState>(
        builder: (context, state) {
          if (state is VoucherLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (state is VoucherError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.message, style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<VoucherCubit>().loadVoucher(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // ── Loaded state ──────────────────────────────────────────────────
          final s = state as VoucherLoaded;
          final cubit = context.read<VoucherCubit>();

          return Column(
            children: [
              // Scrollable content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 52, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Header ─────────────────────────────────────────
                      HeaderWidget(
                        onClose: () => Navigator.of(context).maybePop(),
                      ),
                      const SizedBox(height: 16),

                      // ── Voucher banner card ────────────────────────────
                      Container(
                        width: double.infinity,
                        height: 140,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Center(
                          child: _VoucherBanner(),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // ── Voucher title ──────────────────────────────────
                      Text(
                        s.voucher.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // ── Amount input ───────────────────────────────────
                      AmountInputWidget(
                        initialAmount: s.amount,
                        maxAmount: s.voucher.maxAmount,
                        onChanged: cubit.onAmountChanged,
                      ),

                      // Show validation error if amount is out of range
                      if (!s.isAmountValid && s.amount > 0)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            'Amount must be between ₹${s.voucher.minAmount} and ₹${s.voucher.maxAmount}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      const SizedBox(height: 14),

                      // ── YOU PAY + SAVINGS summary ──────────────────────
                      SummaryCardWidget(
                        youPay: s.youPay,
                        savings: s.savings,
                      ),
                      const SizedBox(height: 14),

                      // ── Payment method + Quantity row ──────────────────
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Payment methods
                          Expanded(
                            child: PaymentMethodWidget(
                              discounts: s.voucher.discounts,
                              selectedMethod: s.selectedMethod,
                              onSelected: cubit.onMethodSelected,
                            ),
                          ),

                          const SizedBox(width: 10),

                          // Quantity stepper
                          QuantityStepperWidget(
                            quantity: s.quantity,
                            onIncrement: cubit.incrementQuantity,
                            onDecrement: cubit.decrementQuantity,
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // ── How to Redeem ──────────────────────────────────
                      RedeemStepsWidget(steps: s.voucher.redeemSteps),
                      const SizedBox(height: 80), // space for sticky button
                    ],
                  ),
                ),
              ),

              // ── Sticky Pay button ──────────────────────────────────────
              PayButtonWidget(
                amount: s.youPay,
                isEnabled: s.isPayEnabled,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Paying ₹${s.youPay.toStringAsFixed(2)} via ${s.selectedMethod}',
                      ),
                      backgroundColor: AppColors.primary,
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Simple placeholder banner (replace with actual image asset)
class _VoucherBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      height: 100,
      decoration: BoxDecoration(
        color: const Color(0xFFCC0000),
        borderRadius: BorderRadius.circular(8),
      ),
      child: CustomPaint(
        painter: _WPatternPainter(),
      ),
    );
  }
}

class _WPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFCC00)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final path = Path();
    final w = size.width;
    final h = size.height;

    // Draw a simple W-like pattern
    path.moveTo(w * 0.1, h * 0.2);
    path.lineTo(w * 0.25, h * 0.75);
    path.lineTo(w * 0.4, h * 0.35);
    path.lineTo(w * 0.5, h * 0.75);
    path.lineTo(w * 0.65, h * 0.35);
    path.lineTo(w * 0.75, h * 0.75);
    path.lineTo(w * 0.9, h * 0.2);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
