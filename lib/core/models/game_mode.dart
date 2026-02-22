/// Game mode enum
enum GameMode {
  normal, // Standard difficulty scaling
  hardcore, // Instant distractions, invisible timer
  meme, // Chaos mode with funny content
}

/// Extension for game mode properties
extension GameModeExtension on GameMode {
  String get displayName {
    switch (this) {
      case GameMode.normal:
        return 'Normal';
      case GameMode.hardcore:
        return 'Hardcore';
      case GameMode.meme:
        return 'Meme Mode';
    }
  }

  String get description {
    switch (this) {
      case GameMode.normal:
        return 'Standard difficulty scaling';
      case GameMode.hardcore:
        return 'Instant distractions, no timer';
      case GameMode.meme:
        return 'Maximum chaos & memes';
    }
  }

  double get distractionMultiplier {
    switch (this) {
      case GameMode.normal:
        return 1.0;
      case GameMode.hardcore:
        return 2.0;
      case GameMode.meme:
        return 1.5;
    }
  }

  bool get showTimer {
    return this != GameMode.hardcore;
  }
}
