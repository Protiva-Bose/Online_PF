import 'dart:math';
import 'package:flutter/material.dart';

class FlowingLinesPainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  FlowingLinesPainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: (0.02 - scrollProgress * 0.01 ))
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final path = Path();
    final numberOfLines = 8;
    final startX = -size.width * 0.5;
    final endX = size.width * 1.5;

    for (int i = 0; i < numberOfLines; i++) {
      path.reset();
      final t = i / numberOfLines;
      final y = size.height * (0.2 + t * 0.6);
      final phase = animation.value * 2 * pi + i * 0.8;

      path.moveTo(startX, y);

      for (double x = startX; x <= endX; x += 20) {
        final dx = x - startX;
        final offset = sin(dx * 0.02 + phase) * 30;
        path.lineTo(x, y + offset);
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(FlowingLinesPainter oldDelegate) {
    // Optimize by checking if values changed significantly
    return (oldDelegate.animation.value - animation.value).abs() > 0.01 ||
        (oldDelegate.scrollProgress - scrollProgress).abs() > 0.01;
  }
}
