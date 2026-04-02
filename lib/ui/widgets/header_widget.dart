// lib/ui/widgets/header_widget.dart

import 'package:flutter/material.dart';
import 'app_colors.dart';

class HeaderWidget extends StatelessWidget {
  final VoidCallback onClose;

  const HeaderWidget({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Refer & Earn pill
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const Icon(Icons.share_outlined, size: 16, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(
                'REFER & EARN ₹500',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ),

        // Close button
        GestureDetector(
          onTap: onClose,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(Icons.close, size: 18, color: AppColors.textDark),
          ),
        ),
      ],
    );
  }
}
