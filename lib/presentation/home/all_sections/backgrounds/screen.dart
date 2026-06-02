import 'dart:math';
import 'package:flutter/material.dart';

class DynamicGridPainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  DynamicGridPainter({required this.animation, required this.scrollProgress})
      : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.03 - scrollProgress * 0.02)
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
  bool shouldRepaint(DynamicGridPainter oldDelegate) {
    return animation.value != oldDelegate.animation.value ||
        scrollProgress != oldDelegate.scrollProgress;
  }
}

class DotMatrixPainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  DotMatrixPainter({required this.animation, required this.scrollProgress})
      : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.04 * (0.5 + animation.value * 0.5))
      ..style = PaintingStyle.fill;

    final spacing = 30.0;
    final radius = 1.5 * (1 + scrollProgress);

    for (double x = spacing / 2; x < size.width; x += spacing) {
      for (double y = spacing / 2; y < size.height; y += spacing) {
        final opacity = (sin(x * 0.05 + animation.value * 2 * pi) *
            cos(y * 0.05 + animation.value * 2 * pi) + 1) / 2;
        paint.color = Colors.cyanAccent.withOpacity(0.02 * opacity * (1 - scrollProgress * 0.5));
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(DotMatrixPainter oldDelegate) {
    return true;
  }
}

class WavePainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  WavePainter({required this.animation, required this.scrollProgress})
      : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.05 - scrollProgress * 0.03)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path();

    for (int i = 0; i < 5; i++) {
      path.reset();
      final yOffset = size.height * (0.2 + i * 0.15);
      final amplitude = 20 * (1 - scrollProgress * 0.5);
      final frequency = 0.01;
      final phase = animation.value * 2 * pi + i * 2;

      path.moveTo(0, yOffset + sin(0) * amplitude);

      for (double x = 0; x <= size.width; x += 10) {
        final y = yOffset + sin(x * frequency + phase) * amplitude;
        path.lineTo(x, y);
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) {
    return true;
  }
}

class FlowingLinesPainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  FlowingLinesPainter({required this.animation, required this.scrollProgress})
      : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.purpleAccent.withOpacity(0.04 - scrollProgress * 0.02)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < 8; i++) {
      final path = Path();
      final startX = -50 + (animation.value * 2 * pi + i) * 50 % (size.width + 100);
      final offset = animation.value * 2 * pi + i;

      path.moveTo(startX, 0);

      for (double y = 0; y <= size.height; y += 20) {
        final x = startX + sin(y * 0.02 + offset) * 30 * (1 - scrollProgress);
        path.lineTo(x, y);
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(FlowingLinesPainter oldDelegate) {
    return true;
  }
}

class NebulaPainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  NebulaPainter({required this.animation, required this.scrollProgress})
      : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 50);

    for (int i = 0; i < 3; i++) {
      final centerX = size.width * (0.2 + sin(animation.value * 2 * pi + i) * 0.1);
      final centerY = size.height * (0.3 + cos(animation.value * 2 * pi * 0.7 + i) * 0.1);
      final radius = 150 + sin(animation.value * 2 * pi + i) * 50;

      final gradient = RadialGradient(
        center: Alignment(centerX / size.width * 2 - 1, centerY / size.height * 2 - 1),
        radius: radius / size.width,
        colors: [
          Colors.cyanAccent.withOpacity(0.03 - scrollProgress * 0.01),
          Colors.purpleAccent.withOpacity(0.02 - scrollProgress * 0.01),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      );

      final rect = Rect.fromLTWH(0, 0, size.width, size.height);
      final gradientPaint = Paint()..shader = gradient.createShader(rect);
      canvas.drawRect(rect, gradientPaint);
    }
  }

  @override
  bool shouldRepaint(NebulaPainter oldDelegate) {
    return true;
  }
}

class StaticParticlePainter extends CustomPainter {
  final Random random = Random(42);
  final List<_Particle> particles = [];

  StaticParticlePainter() {
    for (int i = 0; i < 200; i++) {
      particles.add(_Particle(
        x: random.nextDouble(),
        y: random.nextDouble(),
        radius: 0.5 + random.nextDouble() * 1.5,
      ));
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..style = PaintingStyle.fill;

    for (var particle in particles) {
      canvas.drawCircle(
        Offset(particle.x * size.width, particle.y * size.height),
        particle.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Particle {
  final double x;
  final double y;
  final double radius;

  _Particle({required this.x, required this.y, required this.radius});
}