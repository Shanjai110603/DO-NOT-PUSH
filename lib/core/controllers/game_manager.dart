import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/game_state.dart';
import '../models/game_mode.dart';

/// Core game controller managing game loop, timer, and state
class GameManager extends ChangeNotifier {
  GameState _state = GameState.idle;
  GameMode _mode = GameMode.normal;
  int _secondsSurvived = 0;
  int _highScore = 0;
  Timer? _gameTimer;
  Timer? _countdownTimer;
  int _countdownSeconds = 3;

  // Getters
  GameState get state => _state;
  GameMode get mode => _mode;
  int get secondsSurvived => _secondsSurvived;
  int get highScore => _highScore;
  int get countdownSeconds => _countdownSeconds;

  // Difficulty calculation: difficulty = time / 10
  int get difficulty => _secondsSurvived ~/ 10;

  // Distraction spawn frequency (affected by mode)
  double get distractionFrequency =>
      (1.0 + (difficulty * 0.2)) * _mode.distractionMultiplier;

  GameManager() {
    _loadHighScore();
  }

  /// Load high score from storage
  Future<void> _loadHighScore() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final scoreJson = prefs.getString('high_score');
      if (scoreJson != null) {
        final score = GameScore.fromJson(jsonDecode(scoreJson));
        _highScore = score.secondsSurvived;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading high score: $e');
    }
  }

  /// Save high score to storage
  Future<void> _saveHighScore() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_secondsSurvived > _highScore) {
        final score = GameScore(
          secondsSurvived: _secondsSurvived,
          difficultyReached: difficulty,
          timestamp: DateTime.now(),
        );
        await prefs.setString('high_score', jsonEncode(score.toJson()));
        _highScore = _secondsSurvived;
      }
    } catch (e) {
      debugPrint('Error saving high score: $e');
    }
  }

  /// Set game mode
  void setMode(GameMode mode) {
    _mode = mode;
    notifyListeners();
  }

  /// Start the game with countdown
  void startGame() {
    if (_state != GameState.idle) return;

    _state = GameState.countdown;
    _countdownSeconds = 3;
    _secondsSurvived = 0;
    notifyListeners();

    // Countdown timer
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _countdownSeconds--;
      notifyListeners();

      if (_countdownSeconds <= 0) {
        timer.cancel();
        _beginPlaying();
      }
    });
  }

  /// Begin actual gameplay
  void _beginPlaying() {
    _state = GameState.playing;
    _secondsSurvived = 0;
    notifyListeners();

    // Game timer - counts up every second
    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_state == GameState.playing) {
        _secondsSurvived++;
        notifyListeners();
      }
    });
  }

  /// End the game (player touched screen)
  void endGame() {
    if (_state != GameState.playing) return;

    _state = GameState.gameOver;
    _gameTimer?.cancel();
    _countdownTimer?.cancel();
    _saveHighScore();
    notifyListeners();
  }

  /// Reset to idle state
  void reset() {
    _state = GameState.idle;
    _secondsSurvived = 0;
    _countdownSeconds = 3;
    _gameTimer?.cancel();
    _countdownTimer?.cancel();
    notifyListeners();
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    _countdownTimer?.cancel();
    super.dispose();
  }
}
