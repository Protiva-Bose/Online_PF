import 'dart:math';
import 'package:flutter/material.dart';

class StaticParticlePainter extends CustomPainter {
  final Random random = Random(789);

  StaticParticlePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: (0.03 ))
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 150; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = 1.0 + random.nextDouble() * 2;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }

    // Add some larger, slightly brighter particles
    paint.color = Colors.cyanAccent.withValues(alpha: (0.02 ));
    for (int i = 0; i < 30; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = 2.0 + random.nextDouble() * 3;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(StaticParticlePainter oldDelegate) => false;
}