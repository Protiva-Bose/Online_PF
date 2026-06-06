import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedGridPainter extends CustomPainter {
  final AnimationController animationController;

  AnimatedGridPainter(this.animationController) : super(repaint: animationController);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.05 ))
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    final spacing = 40.0;
    final offset = animationController.value * 40;

    for (double x = offset % spacing; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    for (double y = offset % spacing; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(AnimatedGridPainter oldDelegate) => true;
}

class FloatingParticlePainter extends CustomPainter {
  final AnimationController animationController;
  final Random random = Random(42);

  FloatingParticlePainter(this.animationController) : super(repaint: animationController);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.08 ))
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 100; i++) {
      final x = (random.nextDouble() * size.width) % size.width;
      final y = (random.nextDouble() * size.height + animationController.value * 100) % size.height;
      final radius = 1.5 + sin(animationController.value * 2 * pi + i) * 0.5;
      canvas.drawCircle(Offset(x, y), radius.clamp(1.0, 2.0), paint);
    }
  }

  @override
  bool shouldRepaint(FloatingParticlePainter oldDelegate) => true;
}