import 'dart:math';
import 'package:flutter/material.dart';
import 'input_contact_data.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> with TickerProviderStateMixin {
  late AnimationController _backgroundController;
  late AnimationController _pulseController;
  late AnimationController _slideController;
  late AnimationController _waveController;
  late AnimationController _rotateController;
  double _scrollProgress = 0.0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 25),
    )..repeat();

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _scrollController.addListener(_updateScrollProgress);
  }

  void _updateScrollProgress() {
    if (_scrollController.hasClients) {
      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.offset;
      setState(() {
        _scrollProgress = maxScroll > 0 ? currentScroll / maxScroll : 0.0;
      });
    }
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    _pulseController.dispose();
    _slideController.dispose();
    _waveController.dispose();
    _rotateController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff050505),
      body: Stack(
        children: [
          _buildAnimatedBackground(),
          _buildGradientOverlay(),
          SingleChildScrollView(
            controller: _scrollController,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBackButton(),
                  const SizedBox(height: 50),
                  _buildHeader(),
                  const SizedBox(height: 60),
                  _buildContactCards(),
                  const SizedBox(height: 80),
                  _buildFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _backgroundController,
        _waveController,
        _rotateController,
        _pulseController
      ]),
      builder: (context, child) {
        final hue1 = (_backgroundController.value * 360).toInt();
        final hue2 = ((_backgroundController.value * 360) + 120).toInt() % 360;
        final hue3 = ((_backgroundController.value * 360) + 240).toInt() % 360;

        final primaryColor = HSLColor.fromAHSL(1, hue1.toDouble(), 0.2, 0.05).toColor();
        final secondaryColor = HSLColor.fromAHSL(1, hue2.toDouble(), 0.15, 0.08).toColor();
        final accentColor = HSLColor.fromAHSL(1, hue3.toDouble(), 0.1, 0.1).toColor();

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(
                sin(_backgroundController.value * 2 * pi) * 0.5,
                cos(_backgroundController.value * 2 * pi) * 0.5,
              ),
              end: Alignment(
                -sin(_backgroundController.value * 2 * pi) * 0.5,
                -cos(_backgroundController.value * 2 * pi) * 0.5,
              ),
              colors: [primaryColor, secondaryColor, accentColor],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Rotating gradient orbs
              _buildRotatingOrbs(),

              // Animated wave patterns
              _buildWavePatterns(),

              // Animated connecting lines
              _buildConnectingLines(),

              // Floating particles (advanced)
              CustomPaint(
                painter: AdvancedContactParticlePainter(
                  animation: _backgroundController,
                  pulseAnimation: _pulseController,
                  waveAnimation: _waveController,
                  scrollProgress: _scrollProgress,
                ),
                size: Size.infinite,
              ),

              // Glowing circles effect
              _buildGlowingCircles(),

              // Light rays
              _buildLightRays(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRotatingOrbs() {
    return Transform.rotate(
      angle: _rotateController.value * 2 * pi,
      child: Stack(
        children: [
          _buildAnimatedOrb(
            centerX: 0.2,
            centerY: 0.2,
            size: 350,
            color: Colors.cyanAccent,
            orbitRadius: 120,
            speed: 0.4,
            opacity: 0.12,
          ),
          _buildAnimatedOrb(
            centerX: 0.8,
            centerY: 0.3,
            size: 280,
            color: Colors.purpleAccent,
            orbitRadius: 140,
            speed: 0.6,
            phase: 2,
            opacity: 0.1,
          ),
          _buildAnimatedOrb(
            centerX: 0.5,
            centerY: 0.7,
            size: 400,
            color: Colors.blueAccent,
            orbitRadius: 160,
            speed: 0.3,
            phase: 4,
            opacity: 0.08,
          ),
          _buildAnimatedOrb(
            centerX: 0.1,
            centerY: 0.8,
            size: 220,
            color: Colors.pinkAccent,
            orbitRadius: 90,
            speed: 0.8,
            phase: 1,
            opacity: 0.07,
          ),
          _buildAnimatedOrb(
            centerX: 0.9,
            centerY: 0.9,
            size: 250,
            color: Colors.tealAccent,
            orbitRadius: 100,
            speed: 0.5,
            phase: 3,
            opacity: 0.09,
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedOrb({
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
      animation: _backgroundController,
      builder: (context, child) {
        final angle = _backgroundController.value * 2 * pi * speed + phase;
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
      animation: _waveController,
      builder: (context, child) {
        return CustomPaint(
          painter: ContactWavePainter(
            animation: _waveController,
            scrollProgress: _scrollProgress,
          ),
          size: Size.infinite,
        );
      },
    );
  }

  Widget _buildConnectingLines() {
    return AnimatedBuilder(
      animation: _backgroundController,
      builder: (context, child) {
        return CustomPaint(
          painter: ConnectingLinesPainter(
            animation: _backgroundController,
            scrollProgress: _scrollProgress,
          ),
          size: Size.infinite,
        );
      },
    );
  }

  Widget _buildGlowingCircles() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Stack(
          children: [
            _buildGlowingCircle(0.2, 0.2, 150, _pulseController.value),
            _buildGlowingCircle(0.8, 0.3, 120, 1 - _pulseController.value),
            _buildGlowingCircle(0.5, 0.8, 180, _pulseController.value * 0.5),
            _buildGlowingCircle(0.15, 0.7, 100, _pulseController.value * 0.7),
            _buildGlowingCircle(0.85, 0.85, 130, 1 - _pulseController.value * 0.3),
          ],
        );
      },
    );
  }

  Widget _buildGlowingCircle(double x, double y, double size, double intensity) {
    return Positioned(
      left: (x * MediaQuery.of(context).size.width) - size / 2,
      top: (y * MediaQuery.of(context).size.height) - size / 2,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.cyanAccent.withValues(alpha: (0.1 * intensity )),
              blurRadius: 30 * intensity,
              spreadRadius: 10 * intensity,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLightRays() {
    return AnimatedBuilder(
      animation: _rotateController,
      builder: (context, child) {
        return Transform.rotate(
          angle: _rotateController.value * pi,
          child: Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0.5, 0.5),
                radius: 1.5,
                colors: [
                  Colors.transparent,
                  Colors.cyanAccent.withValues(alpha: (0.02 )),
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

  Widget _buildGradientOverlay() {
    return IgnorePointer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withValues(alpha: (0.2 * _scrollProgress )),
              Colors.black.withValues(alpha: (0.4 * _scrollProgress )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(-0.5, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _slideController,
        curve: Curves.easeOutCubic,
      )),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: Colors.white.withValues(alpha: (0.03 )),
              border: Border.all(color: Colors.white.withValues(alpha: (0.1 ))),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.arrow_back, color: Colors.white70, size: 20),
                const SizedBox(width: 10),
                const Text(
                  "Back to Home",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, 0.3),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _slideController,
        curve: Curves.easeOutCubic,
      )),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.cyanAccent.withValues(alpha: (0.2 )), Colors.purpleAccent.withValues(alpha: (0.1 ))],
              ),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.cyanAccent.withValues(alpha: (0.3 ))),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.chat_bubble_outline, color: Colors.cyanAccent, size: 16),
                SizedBox(width: 6),
                Text(
                  "Let's Connect",
                  style: TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFF00E5FF), Color(0xFFB388FF)],
            ).createShader(bounds),
            child: const Text(
              "Get In Touch",
              style: TextStyle(
                fontSize: 70,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: -1.5,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: 80,
            height: 4,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00E5FF), Color(0xFFB388FF)],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 600,
            child: Text(
              ContactData.getContactIntro(),
              style: TextStyle(
                fontSize: 18,
                color: Colors.white70.withValues(alpha: (0.8 )),
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCards() {
    final contactMethods = ContactData.getContactMethods();

    return Wrap(
      spacing: 25,
      runSpacing: 25,
      children: contactMethods.map((method) {
        return FadeTransition(
          opacity: _slideController,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.2),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: _slideController,
              curve: Curves.easeOutCubic,
            )),
            child: ContactInfoCard(
              icon: method.icon,
              title: method.title,
              value: method.value,
              subtitle: method.subtitle,
              color: method.color,
              onTap: method.action,
              pulseAnimation: _pulseController,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [Colors.white.withValues(alpha: (0.03 )), Colors.white.withValues(alpha: (0.01 ))],
            ),
            border: Border.all(color: Colors.white.withValues(alpha: (0.05 ))),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                ContactData.getFooterText(),
                style: const TextStyle(
                  color: Colors.white38,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Enhanced Contact Info Card Widget
class ContactInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;
  final AnimationController pulseAnimation;

  const ContactInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
    required this.onTap,
    required this.pulseAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedBuilder(
          animation: pulseAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: 1.0 + (pulseAnimation.value * 0.02),
              child: Container(
                width: 320,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withValues(alpha: (0.05 )),
                      Colors.white.withValues(alpha: (0.02 )),
                    ],
                  ),
                  border: Border.all(
                    color: color.withValues(alpha: (0.3 )),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: (0.1 )),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            color.withValues(alpha: (0.2 )),
                            color.withValues(alpha: (0.1 )),
                          ],
                        ),
                      ),
                      child: Icon(icon, size: 28, color: color),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white54,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: color,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white38,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: color.withValues(alpha: (0.1 )),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Connect →",
                            style: TextStyle(
                              fontSize: 12,
                              color: color,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Advanced Contact Particle Painter
class AdvancedContactParticlePainter extends CustomPainter {
  final Animation<double> animation;
  final Animation<double> pulseAnimation;
  final Animation<double> waveAnimation;
  final double scrollProgress;
  final Random random = Random(42);

  AdvancedContactParticlePainter({
    required this.animation,
    required this.pulseAnimation,
    required this.waveAnimation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    _drawFloatingParticles(canvas, size);
    _drawPulsingParticles(canvas, size);
    _drawOrbitingParticles(canvas, size);
    _drawTwinklingStars(canvas, size);
  }

  void _drawFloatingParticles(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 80; i++) {
      final seed = (i * 123).toDouble();
      final x = (random.nextDouble() * size.width) % size.width;
      final y = (random.nextDouble() * size.height + animation.value * 30) % size.height;

      final opacity = (0.02 + sin(animation.value * 2 * pi + seed) * 0.01) * (1 - scrollProgress * 0.3);
      paint.color = Colors.cyanAccent.withValues(alpha: (opacity ));

      final radius = 1 + sin(animation.value * 3 * pi + seed) * 0.5;
      canvas.drawCircle(Offset(x, y), radius.clamp(1.0, 2.0), paint);
    }
  }

  void _drawPulsingParticles(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 30; i++) {
      final x = (random.nextDouble() * size.width) % size.width;
      final y = (random.nextDouble() * size.height) % size.height;

      final pulseIntensity = (sin(pulseAnimation.value * 2 * pi + i) + 1) / 2;
      final opacity = (0.03 + pulseIntensity * 0.04) * (1 - scrollProgress * 0.2);

      paint.color = Colors.purpleAccent.withValues(alpha: (opacity ));
      final radius = 2 + pulseIntensity * 3;
      canvas.drawCircle(Offset(x, y), radius, paint);

      // Draw glow around pulsing particles
      if (pulseIntensity > 0.7) {
        paint.color = Colors.cyanAccent.withValues(alpha: (opacity * 0.5 ));
        canvas.drawCircle(Offset(x, y), radius * 2, paint);
      }
    }
  }

  void _drawOrbitingParticles(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final center = Offset(size.width / 2, size.height / 2);

    for (int i = 0; i < 24; i++) {
      final orbitRadius = 120 + i * 15;
      final angle = animation.value * 2 * pi * (0.3 + i * 0.05);
      final x = center.dx + orbitRadius * cos(angle);
      final y = center.dy + orbitRadius * sin(angle) * 0.7;

      final opacity = 0.04 + sin(angle * 2) * 0.02;
      paint.color = Colors.blueAccent.withValues(alpha: (opacity * (1 - scrollProgress * 0.3) ));

      final radius = 2 + sin(animation.value * 4 * pi + i) * 1;
      canvas.drawCircle(Offset(x, y), radius.clamp(1.5, 3.0), paint);
    }
  }

  void _drawTwinklingStars(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 50; i++) {
      final x = (random.nextDouble() * size.width) % size.width;
      final y = (random.nextDouble() * size.height) % size.height;

      final twinkle = (sin(waveAnimation.value * 3 * pi + i) + 1) / 2;
      final opacity = (0.01 + twinkle * 0.03) * (1 - scrollProgress * 0.4);

      paint.color = Colors.white.withValues(alpha: (opacity ));
      final radius = 1 + twinkle * 1.5;
      canvas.drawCircle(Offset(x, y), radius, paint);

      // Add cross for brighter stars
      if (twinkle > 0.6) {
        final crossPaint = Paint()
          ..color = Colors.cyanAccent.withValues(alpha: (opacity * 0.5 ))
          ..strokeWidth = 0.5
          ..style = PaintingStyle.stroke;

        canvas.drawLine(Offset(x - radius * 2, y), Offset(x + radius * 2, y), crossPaint);
        canvas.drawLine(Offset(x, y - radius * 2), Offset(x, y + radius * 2), crossPaint);
      }
    }
  }

  @override
  bool shouldRepaint(AdvancedContactParticlePainter oldDelegate) => true;
}

// Contact Wave Painter
class ContactWavePainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  ContactWavePainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.04 - scrollProgress * 0.02 ))
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path();

    for (int i = 0; i < 4; i++) {
      path.reset();
      final yOffset = size.height * (0.2 + i * 0.2);
      final amplitude = 25 * (1 - scrollProgress * 0.3);
      final frequency = 0.008;
      final phase = animation.value * 2 * pi + i * 2.5;

      path.moveTo(0, yOffset);

      for (double x = 0; x <= size.width; x += 15) {
        final y = yOffset + sin(x * frequency + phase) * amplitude;
        path.lineTo(x, y);
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(ContactWavePainter oldDelegate) => true;
}

// Connecting Lines Painter
class ConnectingLinesPainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;
  final Random random = Random(999);

  ConnectingLinesPainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    // Generate dynamic points
    List<Offset> points = [];
    for (int i = 0; i < 25; i++) {
      final angle = animation.value * 2 * pi + i * 0.5;
      final radius = 100 + i * 20;
      final x = size.width / 2 + cos(angle) * radius * (1 - scrollProgress * 0.3);
      final y = size.height / 2 + sin(angle) * radius * 0.5;
      points.add(Offset(x, y));
    }

    // Draw connections
    for (int i = 0; i < points.length; i++) {
      for (int j = i + 1; j < points.length; j++) {
        final distance = (points[i] - points[j]).distance;
        if (distance < 150) {
          final opacity = (1 - distance / 150) * 0.015 * (1 - scrollProgress * 0.5);
          paint.color = Colors.cyanAccent.withValues(alpha: (opacity ));
          canvas.drawLine(points[i], points[j], paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(ConnectingLinesPainter oldDelegate) => true;
}