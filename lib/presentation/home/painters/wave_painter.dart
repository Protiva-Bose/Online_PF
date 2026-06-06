import 'dart:math';
import 'package:flutter/material.dart';

class WavePainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  WavePainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.05 - scrollProgress * 0.03 ))
      ..strokeWidth = 1.5 - scrollProgress * 0.5
      ..style = PaintingStyle.stroke;

    final path = Path();

    for (int i = 0; i < 4; i++) {
      path.reset();
      final yOffset = size.height * (0.2 + i * 0.2);
      final amplitude = 20 * (1 - scrollProgress * 0.5);
      final frequency = 0.01 + scrollProgress * 0.005;
      final phase = animation.value * 2 * pi + i * 2;

      path.moveTo(0, yOffset);

      for (double x = 0; x <= size.width; x += 10) {
        final y = yOffset + sin(x * frequency + phase) * amplitude;
        path.lineTo(x, y);
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) {
    // Only repaint if animation or scrollProgress changes significantly
    return (oldDelegate.animation.value - animation.value).abs() > 0.01 ||
        (oldDelegate.scrollProgress - scrollProgress).abs() > 0.01;
  }
}
