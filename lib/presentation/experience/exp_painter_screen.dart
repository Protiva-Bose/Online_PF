import 'dart:math';

import 'package:flutter/material.dart';

class AnimatedGridPainter extends CustomPainter {
  final Animation<double> animation;

  AnimatedGridPainter(this.animation) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.03 ))
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final offset = animation.value * 40;

    for (double x = offset % 40; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = offset % 40; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(AnimatedGridPainter oldDelegate) {
    return animation.value != oldDelegate.animation.value;
  }
}

class FloatingParticlePainter extends CustomPainter {
  final Animation<double> animation;
  final Random random = Random(42);

  FloatingParticlePainter(this.animation) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.05 ))
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 50; i++) {
      final x = (random.nextDouble() * size.width) % size.width;
      final y = (random.nextDouble() * size.height + animation.value * 100) % size.height;
      final radius = 1 + random.nextDouble() * 2;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(FloatingParticlePainter oldDelegate) {
    return animation.value != oldDelegate.animation.value;
  }
}