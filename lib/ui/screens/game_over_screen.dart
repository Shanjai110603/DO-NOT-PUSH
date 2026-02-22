import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../core/controllers/game_manager.dart';

class GameOverScreen extends StatelessWidget {
  const GameOverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameManager = Provider.of<GameManager>(context);
    final isNewHighScore =
        gameManager.secondsSurvived == gameManager.highScore &&
        gameManager.highScore > 0;

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Game Over text
              ZoomIn(
                duration: const Duration(milliseconds: 800),
                child: Text(
                  'YOU FAILED',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.gameOver.copyWith(
                    shadows: [
                      Shadow(
                        color: AppColors.error.withOpacity(0.8),
                        blurRadius: 40,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // You touched the screen message
              FadeIn(
                delay: const Duration(milliseconds: 500),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.error, width: 2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    '💀 You touched the screen! 💀',
                    style: AppTextStyles.h2.copyWith(color: AppColors.error),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Score display
              FadeInUp(
                delay: const Duration(milliseconds: 700),
                child: Column(
                  children: [
                    Text(
                      'YOU SURVIVED',
                      style: AppTextStyles.h2.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${gameManager.secondsSurvived}',
                      style: AppTextStyles.timer.copyWith(
                        fontSize: 96,
                        color: AppColors.accent,
                      ),
                    ),
                    Text(
                      'SECONDS',
                      style: AppTextStyles.h2.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // New high score indicator
              if (isNewHighScore)
                Bounce(
                  infinite: true,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accent.withOpacity(0.5),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Text(
                      '🏆 NEW HIGH SCORE! 🏆',
                      style: AppTextStyles.button.copyWith(
                        color: AppColors.backgroundDark,
                      ),
                    ),
                  ),
                )
              else if (gameManager.highScore > 0)
                FadeIn(
                  delay: const Duration(milliseconds: 900),
                  child: Text(
                    'High Score: ${gameManager.highScore}s',
                    style: AppTextStyles.h3.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),

              const SizedBox(height: 60),

              // Buttons
              FadeInUp(
                delay: const Duration(milliseconds: 1100),
                child: Column(
                  children: [
                    // Retry button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          gameManager.reset();
                          gameManager.startGame();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.textPrimary,
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 10,
                          shadowColor: AppColors.primary,
                        ),
                        child: Text(
                          'TRY AGAIN',
                          style: AppTextStyles.button.copyWith(fontSize: 20),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Main menu button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => gameManager.reset(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textPrimary,
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          side: const BorderSide(
                            color: AppColors.textMuted,
                            width: 2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          'MAIN MENU',
                          style: AppTextStyles.button.copyWith(fontSize: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
