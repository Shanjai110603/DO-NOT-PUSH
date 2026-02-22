import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../core/controllers/game_manager.dart';
import '../../core/models/game_state.dart';
import '../../distractions/distraction_manager.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameManager = Provider.of<GameManager>(context);

    // Show countdown overlay
    if (gameManager.state == GameState.countdown) {
      return _buildCountdownScreen(gameManager);
    }

    // Show game screen
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.background,
                  AppColors.backgroundDark,
                  AppColors.background,
                ],
              ),
            ),
          ),

          // Timer display (if visible)
          if (gameManager.mode.showTimer)
            Positioned(
              top: 60,
              left: 0,
              right: 0,
              child: Center(
                child: Pulse(
                  animate:
                      gameManager.secondsSurvived % 5 == 0 &&
                      gameManager.secondsSurvived > 0,
                  child: Text(
                    '${gameManager.secondsSurvived}s',
                    style: AppTextStyles.timer.copyWith(
                      shadows: [
                        Shadow(
                          color: AppColors.accent.withOpacity(0.8),
                          blurRadius: 30,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

          // Difficulty indicator
          Positioned(
            top: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.overlay,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.warning, width: 2),
              ),
              child: Text(
                'DIFFICULTY: ${gameManager.difficulty}',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.warning,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          // Warning message
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Flash(
              infinite: true,
              duration: const Duration(seconds: 2),
              child: Center(
                child: Text(
                  'DON\'T TOUCH!',
                  style: AppTextStyles.h1.copyWith(color: AppColors.primary),
                ),
              ),
            ),
          ),

          // Distraction layer
          DistractionManager(gameManager: gameManager),
        ],
      ),
    );
  }

  Widget _buildCountdownScreen(GameManager gameManager) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Center(
        child: ZoomIn(
          duration: const Duration(milliseconds: 500),
          child: Text(
            gameManager.countdownSeconds > 0
                ? '${gameManager.countdownSeconds}'
                : 'GO!',
            style: AppTextStyles.display.copyWith(
              fontSize: 120,
              color: AppColors.accent,
              shadows: [
                Shadow(
                  color: AppColors.accent.withOpacity(0.8),
                  blurRadius: 40,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
