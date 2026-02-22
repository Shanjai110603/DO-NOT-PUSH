import 'dart:math';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/constants/colors.dart';

/// Motion distractions - screen shake, moving elements
class MotionDistraction extends StatelessWidget {
  const MotionDistraction({super.key});

  @override
  Widget build(BuildContext context) {
    final random = Random();
    final size = MediaQuery.of(context).size;

    // Random position and color
    final left = random.nextDouble() * (size.width - 100);
    final top = random.nextDouble() * (size.height - 100);
    final colors = [AppColors.primary, AppColors.secondary, AppColors.accent];
    final color = colors[random.nextInt(colors.length)];

    return Positioned(
      left: left,
      top: top,
      child: Spin(
        duration: const Duration(milliseconds: 1000),
        infinite: false,
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [color, color.withOpacity(0.3), Colors.transparent],
            ),
          ),
        ),
      ),
    );
  }
}
