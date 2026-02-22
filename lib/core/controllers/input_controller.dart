import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';
import 'game_manager.dart';

/// Global input controller that wraps the app and detects ALL pointer events
/// Any touch/click during "playing" state triggers game over
class InputController extends StatelessWidget {
  final Widget child;

  const InputController({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameManager>(
      builder: (context, gameManager, _) {
        return Listener(
          onPointerDown: (event) {
            // Only trigger game over during active gameplay
            if (gameManager.state == GameState.playing) {
              debugPrint('💀 INPUT DETECTED! Game Over!');
              gameManager.endGame();
            }
          },
          behavior: HitTestBehavior.translucent,
          child: child,
        );
      },
    );
  }
}
