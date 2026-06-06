import 'dart:math';
import 'package:flutter/material.dart';

class ProjectGridPainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  ProjectGridPainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.03 - scrollProgress * 0.02 ))
      ..strokeWidth = 1 - scrollProgress * 0.5
      ..style = PaintingStyle.stroke;

    final offset = animation.value * 40;
    final spacing = 40.0 + scrollProgress * 20;

    for (double x = offset % spacing; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    for (double y = offset % spacing; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(ProjectGridPainter oldDelegate) {
    return oldDelegate.animation != animation ||
        oldDelegate.scrollProgress != scrollProgress;
  }
}

class ProjectWavePainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  ProjectWavePainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.05 - scrollProgress * 0.03 ))
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path();

    for (int i = 0; i < 3; i++) {
      path.reset();
      final yOffset = size.height * (0.2 + i * 0.2);
      final amplitude = 20 * (1 - scrollProgress * 0.5);
      final phase = animation.value * 2 * pi + i * 2;

      path.moveTo(0, yOffset);

      for (double x = 0; x <= size.width; x += 10) {
        path.lineTo(x, yOffset + sin(x * 0.01 + phase) * amplitude);
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(ProjectWavePainter oldDelegate) {
    return oldDelegate.animation != animation ||
        oldDelegate.scrollProgress != scrollProgress;
  }
}

class ProjectParticlePainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;
  final Random random = Random(42);

  ProjectParticlePainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.04 ))
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 80; i++) {
      final x = (random.nextDouble() * size.width) % size.width;
      final y = (random.nextDouble() * size.height + animation.value * 50) % size.height;
      canvas.drawCircle(Offset(x, y), 1.5, paint);
    }
  }

  @override
  bool shouldRepaint(ProjectParticlePainter oldDelegate) {
    return oldDelegate.animation != animation ||
        oldDelegate.scrollProgress != scrollProgress;
  }
}