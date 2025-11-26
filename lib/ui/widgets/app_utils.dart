import 'package:flutter/material.dart';
import 'package:maozinhas_app/ui/theme/app_colors.dart';

class AppUtils {
  // Simple Mascote "Mãozinha" as a colored circle with a hand icon
  static Widget mascote(Color color, {double size = 80.0}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Icon(
        Icons.back_hand,
        color: AppColors.white,
        size: size * 0.6,
      ),
    );
  }
}
