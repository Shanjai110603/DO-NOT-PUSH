import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../core/controllers/game_manager.dart';
import 'models/distraction.dart';
import 'widgets/visual_distraction.dart';
import 'widgets/motion_distraction.dart';
import 'widgets/psychological_distraction.dart';

/// Manages distraction spawning based on difficulty
class DistractionManager extends StatefulWidget {
  final GameManager gameManager;

  const DistractionManager({super.key, required this.gameManager});

  @override
  State<DistractionManager> createState() => _DistractionManagerState();
}

class _DistractionManagerState extends State<DistractionManager> {
  Timer? _spawnTimer;
  final List<Widget> _activeDistractions = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _startSpawning();
  }

  @override
  void dispose() {
    _spawnTimer?.cancel();
    super.dispose();
  }

  void _startSpawning() {
    // Spawn distractions periodically
    _spawnTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (mounted) {
        final shouldSpawn =
            _random.nextDouble() <
            (widget.gameManager.distractionFrequency / 10);

        if (shouldSpawn) {
          _spawnRandomDistraction();
        }

        // Clean up old distractions (keep max 5)
        if (_activeDistractions.length > 5) {
          setState(() {
            _activeDistractions.removeAt(0);
          });
        }
      }
    });
  }

  void _spawnRandomDistraction() {
    final types = DistractionType.values;
    final type = types[_random.nextInt(types.length)];

    Widget distraction;
    final key = UniqueKey();

    switch (type) {
      case DistractionType.visual:
        distraction = VisualDistraction(
          key: key,
          message: _getRandomVisualMessage(),
        );
        break;
      case DistractionType.motion:
        distraction = MotionDistraction(key: key);
        break;
      case DistractionType.psychological:
        distraction = PsychologicalDistraction(
          key: key,
          message: _getRandomPsychMessage(),
        );
        break;
      case DistractionType.audio:
        // Audio is handled by playing sound without widget
        _playRandomSound();
        return;
    }

    setState(() {
      _activeDistractions.add(distraction);
    });

    // Remove after duration
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _activeDistractions.remove(distraction);
        });
      }
    });
  }

  String _getRandomVisualMessage() {
    final messages = [
      'CLAIM \$1000 REWARD!',
      'YOU WON!',
      'TAP HERE NOW!',
      'LIMITED TIME OFFER',
      'CLICK TO CONTINUE',
      'FREE GIFT!',
      'CONGRATULATIONS!',
      'UPDATE AVAILABLE',
    ];
    return messages[_random.nextInt(messages.length)];
  }

  String _getRandomPsychMessage() {
    final messages = [
      '🔋 Battery Low: 1%',
      '📞 Incoming Call from Mom',
      '🧹 Your screen is dirty, tap to clean',
      '⚠️ Security Alert!',
      '📧 New Message from Boss',
      '❌ Error: Tap to fix',
      '⬇️ Download Complete - Tap to open',
    ];
    return messages[_random.nextInt(messages.length)];
  }

  void _playRandomSound() {
    // Audio playing will be implemented in audio_distraction widget
    // For now, just log
    debugPrint('🔊 Playing notification sound');
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: _activeDistractions);
  }
}
