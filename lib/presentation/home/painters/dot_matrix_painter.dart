import 'dart:math';
import 'package:flutter/material.dart';

class DotMatrixPainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;
  final Random random = Random(42);

  DotMatrixPainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.04 - scrollProgress * 0.02 ))
      ..style = PaintingStyle.fill;

    final dotSize = 1.5 - scrollProgress * 0.5;
    final numberOfDots = (80 - scrollProgress * 30).toInt();

    for (int i = 0; i < numberOfDots; i++) {
      final x = (random.nextDouble() * size.width) % size.width;
      final y = (random.nextDouble() * size.height + animation.value * 50) % size.height;
      canvas.drawCircle(Offset(x, y), dotSize.clamp(0.5, 2.0), paint);
    }
  }

  @override
  bool shouldRepaint(DotMatrixPainter oldDelegate) {
    return oldDelegate.animation != animation ||
        oldDelegate.scrollProgress != scrollProgress;
  }
}