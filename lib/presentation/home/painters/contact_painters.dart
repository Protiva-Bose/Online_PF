import 'dart:math';
import 'package:flutter/material.dart';

class ContactParticlePainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;
  final Random random = Random(42);

  ContactParticlePainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.03 - scrollProgress * 0.01 ))
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 60; i++) {
      final x = (random.nextDouble() * size.width) % size.width;
      final y = (random.nextDouble() * size.height + animation.value * 50) % size.height;
      canvas.drawCircle(Offset(x, y), 1.5, paint);
    }
  }

  @override
  bool shouldRepaint(ContactParticlePainter oldDelegate) {
    return oldDelegate.animation != animation ||
        oldDelegate.scrollProgress != scrollProgress;
  }
}