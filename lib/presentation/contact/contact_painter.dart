import 'dart:math';
import 'package:flutter/material.dart';

class ContactParticlePainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;
  final Random random = Random(42);

  ContactParticlePainter({required this.animation, required this.scrollProgress})
      : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    // Draw cosmic nebula clouds
    _drawNebulaClouds(canvas, size);

    // Draw rotating galaxy spiral
    _drawGalaxySpiral(canvas, size);

    // Draw shooting stars
    _drawShootingStars(canvas, size);

    // Draw orbiting particles
    _drawOrbitingParticles(canvas, size);

    // Draw data streams
    _drawDataStreams(canvas, size);

    // Draw energy waves
    _drawEnergyWaves(canvas, size);
  }

  void _drawNebulaClouds(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Multiple colorful nebula clouds
    final clouds = [
      Colors.cyanAccent,
      Colors.purpleAccent,
      Colors.blueAccent,
      Colors.pinkAccent,
    ];

    for (int i = 0; i < clouds.length; i++) {
      final centerX = size.width * (0.2 + sin(animation.value * 0.5 + i) * 0.3);
      final centerY = size.height * (0.3 + cos(animation.value * 0.7 + i) * 0.4);
      final radius = size.width * (0.15 + sin(animation.value * 0.3 + i) * 0.05);

      paint.shader = RadialGradient(
        center: Alignment(0, 0),
        radius: 1.0,
        colors: [
          clouds[i].withValues(alpha: (0.04 - scrollProgress * 0.01 )),
          clouds[i].withValues(alpha: (0.02 - scrollProgress * 0.005 )),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: Offset(centerX, centerY), radius: radius));

      canvas.drawCircle(Offset(centerX, centerY), radius, paint);
    }
  }

  void _drawGalaxySpiral(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 3;

    for (int arm = 0; arm < 3; arm++) {
      final path = Path();
      final startAngle = animation.value * 2 * pi + (arm * 2 * pi / 3);

      for (double r = 0; r < maxRadius; r += 5) {
        final angle = startAngle + r / 30;
        final x = center.dx + r * cos(angle);
        final y = center.dy + r * sin(angle);

        if (r == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }

      final opacity = 0.03 * (1 - scrollProgress * 0.3);
      paint.color = Colors.cyanAccent.withValues(alpha: (opacity ));
      canvas.drawPath(path, paint);

      // Draw spiral particles
      for (double r = 0; r < maxRadius; r += 20) {
        final angle = startAngle + r / 30;
        final x = center.dx + r * cos(angle);
        final y = center.dy + r * sin(angle);

        final particlePaint = Paint()
          ..color = Colors.cyanAccent.withValues(alpha: (0.05 ))
          ..style = PaintingStyle.fill;

        canvas.drawCircle(Offset(x, y), 2, particlePaint);
      }
    }
  }

  void _drawShootingStars(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (int i = 0; i < 5; i++) {
      final seed = (i * 999).toDouble();
      final progress = (animation.value + seed * 0.1) % 1.0;

      final startX = size.width * (0.8 + progress * 0.5);
      final startY = size.height * (0.2 + progress * 0.3);
      final endX = startX - size.width * 0.3;
      final endY = startY + size.height * 0.2;

      final opacity = (1 - progress) * 0.06;
      paint.color = Colors.white.withValues(alpha: (opacity ));

      // Draw shooting star trail
      for (double t = 0; t <= 1; t += 0.1) {
        final x = startX + (endX - startX) * t;
        final y = startY + (endY - startY) * t;
        final trailOpacity = opacity * (1 - t);
        paint.color = Colors.white.withValues(alpha: (trailOpacity ));
        canvas.drawLine(Offset(x, y), Offset(x + 5, y + 5), paint);
      }

      // Draw head of shooting star
      final headPaint = Paint()
        ..color = Colors.cyanAccent.withValues(alpha: (opacity ))
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(endX, endY), 3, headPaint);
    }
  }

  void _drawOrbitingParticles(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 24; i++) {
      final orbitRadius = 100 + (i * 15);
      final angle = animation.value * 2 * pi * (0.5 + i * 0.1);
      final x = size.width / 2 + orbitRadius * cos(angle);
      final y = size.height / 2 + orbitRadius * sin(angle) * 0.6; // Elliptical orbit

      final opacity = 0.04 + sin(angle * 3) * 0.02;
      paint.color = Colors.cyanAccent.withValues(alpha: (opacity * (1 - scrollProgress * 0.3) ));

      final radius = 2 + sin(animation.value * 5 * pi + i) * 1;
      canvas.drawCircle(Offset(x, y), radius.clamp(1.5, 3.0), paint);

      // Draw orbit trail
      final trailPaint = Paint()
        ..color = Colors.cyanAccent.withValues(alpha: (0.01 ))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.5;

      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(size.width / 2, size.height / 2),
          width: orbitRadius * 2,
          height: orbitRadius * 2 * 0.6,
        ),
        trailPaint,
      );
    }
  }

  void _drawDataStreams(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int i = 0; i < 15; i++) {
      final startX = size.width * (0.1 + random.nextDouble() * 0.8);
      final startY = size.height * (0.1 + random.nextDouble() * 0.8);
      final length = 50 + random.nextDouble() * 100;
      final angle = animation.value * 2 * pi + i;


      final opacity = 0.02 + sin(animation.value * 3 * pi + i) * 0.01;
      paint.color = Colors.cyanAccent.withValues(alpha: (opacity ));

      // Animated dash effect
      final dashProgress = (animation.value * 2 + i * 0.1) % 1.0;
      final dashLength = length * 0.3;
      final dashStart = length * dashProgress;

      if (dashStart + dashLength <= length) {
        final dashEndX = startX + cos(angle) * (dashStart + dashLength);
        final dashEndY = startY + sin(angle) * (dashStart + dashLength);
        canvas.drawLine(
          Offset(startX + cos(angle) * dashStart, startY + sin(angle) * dashStart),
          Offset(dashEndX, dashEndY),
          paint,
        );
      }
    }
  }

  void _drawEnergyWaves(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final center = Offset(size.width / 2, size.height / 2);

    for (int ring = 0; ring < 4; ring++) {
      final radius = 50 + ring * 40 + (animation.value * 2 * pi * 100) % 40;
      final opacity = 0.03 * (1 - (radius / size.width)) * (1 - scrollProgress * 0.5);

      paint.color = Colors.cyanAccent.withValues(alpha: (opacity ));

      // Draw pulsing ring
      canvas.drawCircle(center, radius, paint);

      // Draw wave particles on ring
      for (int i = 0; i < 12; i++) {
        final angle = animation.value * 2 * pi + (i * 2 * pi / 12);
        final x = center.dx + radius * cos(angle);
        final y = center.dy + radius * sin(angle);

        final particlePaint = Paint()
          ..color = Colors.cyanAccent.withValues(alpha: (0.05 ))
          ..style = PaintingStyle.fill;

        canvas.drawCircle(Offset(x, y), 2, particlePaint);
      }
    }
  }

  @override
  bool shouldRepaint(ContactParticlePainter oldDelegate) {
    return oldDelegate.animation != animation ||
        oldDelegate.scrollProgress != scrollProgress;
  }
}