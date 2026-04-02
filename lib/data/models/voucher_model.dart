// lib/data/models/voucher_model.dart

class Discount {
  final String method;
  final int percent;

  Discount({required this.method, required this.percent});

  factory Discount.fromJson(Map<String, dynamic> json) {
    return Discount(
      method: json['method'] as String,
      percent: json['percent'] as int,
    );
  }
}

class VoucherModel {
  final String id;
  final String title;
  final int minAmount;
  final int maxAmount;
  final bool disablePurchase;
  final List<Discount> discounts;
  final List<String> redeemSteps;

  VoucherModel({
    required this.id,
    required this.title,
    required this.minAmount,
    required this.maxAmount,
    required this.disablePurchase,
    required this.discounts,
    required this.redeemSteps,
  });

  factory VoucherModel.fromJson(Map<String, dynamic> json) {
    return VoucherModel(
      id: json['id'] as String,
      title: json['title'] as String,
      minAmount: json['minAmount'] as int,
      maxAmount: json['maxAmount'] as int,
      disablePurchase: json['disablePurchase'] as bool,
      discounts: (json['discounts'] as List)
          .map((e) => Discount.fromJson(e as Map<String, dynamic>))
          .toList(),
      redeemSteps: (json['redeemSteps'] as List)
          .map((e) => e as String)
          .toList(),
    );
  }
}
