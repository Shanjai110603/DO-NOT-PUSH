import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../core/controllers/game_manager.dart';
import '../../core/models/game_mode.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gameManager = Provider.of<GameManager>(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Title
              FadeInDown(
                duration: const Duration(milliseconds: 800),
                child: Text(
                  "DON'T TOUCH\nTHE SCREEN",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.display.copyWith(
                    color: AppColors.primary,
                    shadows: [
                      Shadow(
                        color: AppColors.primary.withOpacity(0.5),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Instructions
              FadeInUp(
                duration: const Duration(milliseconds: 800),
                delay: const Duration(milliseconds: 200),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.accent, width: 2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'THE RULES:',
                        style: AppTextStyles.h2.copyWith(
                          color: AppColors.accent,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '1. The game starts immediately\n'
                        '2. Do NOT touch the screen\n'
                        '3. Survive as long as possible\n'
                        '4. Any touch = GAME OVER',
                        textAlign: TextAlign.left,
                        style: AppTextStyles.body,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Mode selector
              FadeIn(
                delay: const Duration(milliseconds: 400),
                child: Column(
                  children: [
                    Text('SELECT MODE:', style: AppTextStyles.h3),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: GameMode.values.map((mode) {
                        final isSelected = gameManager.mode == mode;
                        return GestureDetector(
                          onTap: () => gameManager.setMode(mode),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.backgroundDark,
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.textMuted,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  mode.displayName,
                                  style: AppTextStyles.button.copyWith(
                                    color: isSelected
                                        ? AppColors.textPrimary
                                        : AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  mode.description,
                                  style: AppTextStyles.body.copyWith(
                                    fontSize: 12,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 60),

              // Start button
              Pulse(
                infinite: true,
                duration: const Duration(milliseconds: 1500),
                child: ElevatedButton(
                  onPressed: () => gameManager.startGame(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.textPrimary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 60,
                      vertical: 20,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 10,
                    shadowColor: AppColors.primary,
                  ),
                  child: Text(
                    'START GAME',
                    style: AppTextStyles.button.copyWith(fontSize: 24),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // High score
              if (gameManager.highScore > 0)
                FadeIn(
                  delay: const Duration(milliseconds: 600),
                  child: Text(
                    'HIGH SCORE: ${gameManager.highScore}s',
                    style: AppTextStyles.h3.copyWith(color: AppColors.accent),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
