import 'dart:math';
import 'package:flutter/material.dart';

class DynamicGridPainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  DynamicGridPainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.03 - scrollProgress * 0.02)
      ..strokeWidth = 1 - scrollProgress * 0.5
      ..style = PaintingStyle.stroke;

    final offset = animation.value * 40;
    final spacing = 40.0 + scrollProgress * 20;

    // Draw vertical lines
    for (double x = offset % spacing; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Draw horizontal lines
    for (double y = offset % spacing; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(DynamicGridPainter oldDelegate) {
    return oldDelegate.animation != animation ||
        oldDelegate.scrollProgress != scrollProgress;
  }
}