// lib/data/repositories/voucher_repository.dart

import '../models/voucher_model.dart';

class VoucherRepository {
  /// Simulates fetching voucher data (mock JSON as if from API)
  Future<VoucherModel> fetchVoucher() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));

    // Mock JSON data
    final Map<String, dynamic> mockJson = {
      "id": "zepto-100",
      "title": "Zepto Instant Voucher",
      "minAmount": 50,
      "maxAmount": 10000,
      "disablePurchase": false,
      "discounts": [
        {"method": "UPI", "percent": 4},
        {"method": "CARD", "percent": 4}
      ],
      "redeemSteps": [
        "Login to Zepto Platform",
        "Click on My profile / Settings",
        "Go to Zepto Cash & Gift Card",
        "Click on Add Card option"
      ]
    };

    return VoucherModel.fromJson(mockJson);
  }
}
