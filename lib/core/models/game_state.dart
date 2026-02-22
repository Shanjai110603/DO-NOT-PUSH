
/// Game state enum
enum GameState {
  idle, // Not started
  countdown, // 3-2-1 countdown before game starts
  playing, // Active gameplay
  gameOver, // Failed - touched the screen
}

/// Game score model
class GameScore {
  final int secondsSurvived;
  final int difficultyReached;
  final DateTime timestamp;

  GameScore({
    required this.secondsSurvived,
    required this.difficultyReached,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
    'secondsSurvived': secondsSurvived,
    'difficultyReached': difficultyReached,
    'timestamp': timestamp.toIso8601String(),
  };

  factory GameScore.fromJson(Map<String, dynamic> json) => GameScore(
    secondsSurvived: json['secondsSurvived'],
    difficultyReached: json['difficultyReached'],
    timestamp: DateTime.parse(json['timestamp']),
  );
}
