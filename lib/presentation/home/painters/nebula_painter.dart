import 'dart:math';
import 'package:flutter/material.dart';

class NebulaPainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;
  final Random random = Random(123);

  NebulaPainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Create nebula-like blur effect
    for (int i = 0; i < 5; i++) {
      final centerX = size.width * (0.2 + random.nextDouble() * 0.6);
      final centerY = size.height * (0.2 + random.nextDouble() * 0.6);
      final radius = size.width * (0.1 + random.nextDouble() * 0.2);

      // Animated position shift
      final shiftX = sin(animation.value * 2 * pi + i) * 20;
      final shiftY = cos(animation.value * 2 * pi + i * 1.3) * 20;

      paint.shader = RadialGradient(
        center: Alignment(shiftX / size.width, shiftY / size.height),
        radius: 0.8,
        colors: [
          Colors.cyanAccent.withValues(alpha: (0.02 - scrollProgress * 0.01 )),
          Colors.purpleAccent.withValues(alpha: (0.01 - scrollProgress * 0.005 )),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(
          center: Offset(centerX + shiftX, centerY + shiftY), radius: radius));

      canvas.drawCircle(
          Offset(centerX + shiftX, centerY + shiftY), radius, paint);
    }
  }

  @override
  bool shouldRepaint(NebulaPainter oldDelegate) {
    return (oldDelegate.animation.value - animation.value).abs() > 0.02 ||
        (oldDelegate.scrollProgress - scrollProgress).abs() > 0.02;
  }
}
