import 'dart:math';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';

/// Visual distractions - fake buttons, flashing colors
class VisualDistraction extends StatelessWidget {
  final String message;

  const VisualDistraction({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final random = Random();
    final size = MediaQuery.of(context).size;

    // Random position
    final left = random.nextDouble() * (size.width - 250);
    final top = random.nextDouble() * (size.height - 100);

    return Positioned(
      left: left,
      top: top,
      child: Bounce(
        duration: const Duration(milliseconds: 800),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.secondary, AppColors.secondaryDark],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.secondary.withOpacity(0.6),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.star, color: AppColors.textPrimary, size: 24),
              const SizedBox(width: 12),
              Text(
                message,
                style: AppTextStyles.button.copyWith(
                  color: AppColors.backgroundDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
