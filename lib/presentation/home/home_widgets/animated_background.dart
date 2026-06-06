import 'dart:math';
import 'package:flutter/material.dart';

import '../all_sections/backgrounds/screen.dart';

class AnimatedBackground extends StatelessWidget {
  final AnimationController backgroundController;
  final AnimationController waveController;
  final AnimationController rotateController;
  final AnimationController pulseController;
  final double scrollProgress;
  final double mouseX;
  final double mouseY;

  const AnimatedBackground({
    super.key,
    required this.backgroundController,
    required this.waveController,
    required this.rotateController,
    required this.pulseController,
    required this.scrollProgress,
    required this.mouseX,
    required this.mouseY,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        backgroundController,
        waveController,
        rotateController,
        pulseController
      ]),
      builder: (context, child) {
        final hue1 = (backgroundController.value * 360).toInt();
        final hue2 = ((backgroundController.value * 360) + 120).toInt() % 360;
        final hue3 = ((backgroundController.value * 360) + 240).toInt() % 360;

        final primaryColor = HSLColor.fromAHSL(1, hue1.toDouble(), 0.15, 0.05).toColor();
        final secondaryColor = HSLColor.fromAHSL(1, hue2.toDouble(), 0.12, 0.08).toColor();
        final accentColor = HSLColor.fromAHSL(1, hue3.toDouble(), 0.1, 0.1).toColor();

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(
                sin(backgroundController.value * 2 * pi) * 0.5,
                cos(backgroundController.value * 2 * pi) * 0.5,
              ),
              end: Alignment(
                -sin(backgroundController.value * 2 * pi) * 0.5,
                -cos(backgroundController.value * 2 * pi) * 0.5,
              ),
              colors: [primaryColor, secondaryColor, accentColor],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
          child: Stack(
            children: [
              _buildRotatingOrbs(context),
              _buildWavePatterns(),
              _buildFlowingLines(),
              CustomPaint(
                painter: DynamicGridPainter(
                  animation: backgroundController,
                  scrollProgress: scrollProgress,
                ),
                size: Size.infinite,
              ),
              CustomPaint(
                painter: DotMatrixPainter(
                  animation: pulseController,
                  scrollProgress: scrollProgress,
                ),
                size: Size.infinite,
              ),
              CustomPaint(
                painter: NebulaPainter(
                  animation: backgroundController,
                  scrollProgress: scrollProgress,
                ),
                size: Size.infinite,
              ),
              _buildMouseLight(context),
              _buildGradientOverlay(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRotatingOrbs(BuildContext context) {
    return Transform.rotate(
      angle: rotateController.value * 2 * pi,
      child: Stack(
        children: [
          _buildAnimatedOrb(
            context,
            centerX: 0.2,
            centerY: 0.2,
            size: 300,
            color: Colors.cyanAccent,
            orbitRadius: 100,
            speed: 0.5,
            opacity: 0.15,
          ),
          _buildAnimatedOrb(
            context,
            centerX: 0.8,
            centerY: 0.3,
            size: 250,
            color: Colors.purpleAccent,
            orbitRadius: 120,
            speed: 0.7,
            phase: 2,
            opacity: 0.12,
          ),
          _buildAnimatedOrb(
            context,
            centerX: 0.5,
            centerY: 0.7,
            size: 350,
            color: Colors.blueAccent,
            orbitRadius: 150,
            speed: 0.3,
            phase: 4,
            opacity: 0.1,
          ),
          _buildAnimatedOrb(
            context,
            centerX: 0.1,
            centerY: 0.9,
            size: 200,
            color: Colors.pinkAccent,
            orbitRadius: 80,
            speed: 0.9,
            phase: 1,
            opacity: 0.08,
          ),
          _buildAnimatedOrb(
            context,
            centerX: 0.9,
            centerY: 0.1,
            size: 220,
            color: Colors.tealAccent,
            orbitRadius: 110,
            speed: 0.6,
            phase: 3,
            opacity: 0.1,
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedOrb(
      BuildContext context, {
        required double centerX,
        required double centerY,
        required double size,
        required Color color,
        required double orbitRadius,
        required double speed,
        double phase = 0,
        double opacity = 0.12,
      }) {
    return AnimatedBuilder(
      animation: backgroundController,
      builder: (context, child) {
        final angle = backgroundController.value * 2 * pi * speed + phase;
        final dx = cos(angle) * orbitRadius;
        final dy = sin(angle) * orbitRadius;

        return Positioned(
          left: (centerX * MediaQuery.of(context).size.width) + dx - size / 2,
          top: (centerY * MediaQuery.of(context).size.height) + dy - size / 2,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  color.withValues(alpha: (opacity )),
                  color.withValues(alpha: (opacity * 0.5 )),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWavePatterns() {
    return AnimatedBuilder(
      animation: waveController,
      builder: (context, child) {
        return CustomPaint(
          painter: WavePainter(
            animation: waveController,
            scrollProgress: scrollProgress,
          ),
          size: Size.infinite,
        );
      },
    );
  }

  Widget _buildFlowingLines() {
    return AnimatedBuilder(
      animation: backgroundController,
      builder: (context, child) {
        return CustomPaint(
          painter: FlowingLinesPainter(
            animation: backgroundController,
            scrollProgress: scrollProgress,
          ),
          size: Size.infinite,
        );
      },
    );
  }

  Widget _buildMouseLight(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: pulseController,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(
                  (mouseX / MediaQuery.of(context).size.width) * 2 - 1,
                  (mouseY / MediaQuery.of(context).size.height) * 2 - 1,
                ),
                radius: 0.6,
                colors: [
                  Colors.cyanAccent.withValues(alpha: (0.08 * pulseController.value )),
                  Colors.transparent,
                  Colors.transparent,
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGradientOverlay() {
    return IgnorePointer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withValues(alpha: (0.2 * scrollProgress )),
              Colors.black.withValues(alpha: (0.4 * scrollProgress )),
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
      ),
    );
  }
}