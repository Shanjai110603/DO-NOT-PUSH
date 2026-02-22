import 'package:flutter/material.dart';

/// Types of distractions
enum DistractionType {
  visual, // Fake buttons, flashing colors
  motion, // Screen shake, moving elements
  audio, // Notification sounds
  psychological, // Fake system alerts
}

/// Distraction model
class Distraction {
  final DistractionType type;
  final String? message;
  final Color? color;
  final Offset? position;
  final Duration duration;

  Distraction({
    required this.type,
    this.message,
    this.color,
    this.position,
    this.duration = const Duration(seconds: 3),
  });
}
