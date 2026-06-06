import 'dart:math';
import 'package:flutter/material.dart';
import 'package:online_portfolio/presentation/project/project_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import '../contact/contact_screen.dart';
import '../experience/exp_screen.dart';
import 'all_sections/education_section/education_section.dart';
import 'home_widgets/about_section.dart';
import 'home_widgets/footer.dart';
import 'home_widgets/hero_section.dart';
import 'home_widgets/navbar.dart';
import 'home_widgets/projects_section.dart';
import 'home_widgets/section_title.dart';
import 'home_widgets/skills_sections.dart';
import 'painters/static_particle_painter.dart';
import 'all_sections/exp_screen.dart';

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  late AnimationController glowController;
  late AnimationController floatingController;
  late AnimationController _fadeInController;
  late AnimationController _backgroundController;
  late AnimationController _waveController;
  late AnimationController _rotateController;
  late AnimationController _pulseController;
  late AnimationController _particleController;
  late AnimationController _lineController;

  double _scrollProgress = 0.0;
  double _mouseX = 0.0;
  double _mouseY = 0.0;

  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey educationKey = GlobalKey();
  final GlobalKey skillsKey = GlobalKey();
  final GlobalKey experienceKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    // OPTIMIZED: Reduced from 9 controllers to 3 for better performance
    // Background animation handles gradient rotation
    glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    // Main animation controller for all background effects
    _backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    // UI animations
    _fadeInController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    // Legacy controllers kept for backward compatibility with existing code
    floatingController = _backgroundController; // Reuse
    _waveController = _backgroundController; // Reuse
    _rotateController = _backgroundController; // Reuse
    _pulseController = glowController; // Reuse
    _particleController = _backgroundController; // Reuse
    _lineController = _backgroundController; // Reuse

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

  void _updateMousePosition(PointerEvent event) {
    setState(() {
      _mouseX = event.position.dx;
      _mouseY = event.position.dy;
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateScrollProgress);
    _scrollController.dispose();
    glowController.dispose();
    _fadeInController.dispose();
    _backgroundController.dispose();
    // Note: floatingController, _waveController, _rotateController, _pulseController,
    // _particleController, _lineController are aliases to the above controllers
    super.dispose();
  }

  void _navigateToSection(String section) {
    Map<String, GlobalKey> sectionKeys = {
      "About": aboutKey,
      "Education": educationKey,
      "Skills": skillsKey,
      "Experience": experienceKey,
      "Projects": projectsKey,
      "Contact": contactKey,
    };

    if (section == "Experience") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ExperienceScreen()),
      );
    } else if (section == "Projects") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ProjectScreen()),
      );
    } else if (section == "Contact") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ContactPage()),
      );
    } else if (sectionKeys.containsKey(section)) {
      final context = sectionKeys[section]?.currentContext;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOutCubic,
        );
      }
    }
  }

  void _downloadResume() async {
    try {
      final url = Uri.parse(
          'https://drive.google.com/file/d/1RqqVXzc_KyoNXelYdGTqo5GhQ6VPC9I_/view?usp=drive_link');
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(url, mode: LaunchMode.platformDefault);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Resume download started!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error downloading resume: $e'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: _updateMousePosition,
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0A0A),
        body: Stack(
          children: [
            AnimatedBackground(
              backgroundController: _backgroundController,
              waveController: _waveController,
              rotateController: _rotateController,
              pulseController: _pulseController,
              particleController: _particleController,
              lineController: _lineController,
              scrollProgress: _scrollProgress,
              mouseX: _mouseX,
              mouseY: _mouseY,
            ),
            IgnorePointer(
              child: CustomPaint(
                painter: StaticParticlePainter(),
                size: Size.infinite,
              ),
            ),
            SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  Navbar(
                    scrollProgress: _scrollProgress,
                    onNavigate: _navigateToSection,
                    onDownloadResume: _downloadResume,
                  ),
                  const SizedBox(height: 60),
                  HeroSection(
                    glowController: glowController,
                    floatingController: floatingController,
                    fadeInController: _fadeInController,
                    onNavigate: _navigateToSection,
                  ),
                  const SizedBox(height: 120),
                  AboutSection(
                    aboutKey: aboutKey,
                    scrollProgress: _scrollProgress,
                  ),
                  const SizedBox(height: 100),
                  Container(
                    key: educationKey,
                    child: const EducationSection(),
                  ),
                  const SizedBox(height: 100),
                  SkillsSection(
                    skillsKey: skillsKey,
                    scrollProgress: _scrollProgress,
                  ),
                  const SizedBox(height: 100),
                  Container(
                    key: experienceKey,
                    child: Column(
                      children: [
                        SectionTitle(
                          title: "WORK EXPERIENCE",
                          scrollProgress: _scrollProgress,
                        ),
                        const SizedBox(height: 50),
                        ExperienceCard(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100),
                  ProjectsSection(
                    projectsKey: projectsKey,
                    scrollProgress: _scrollProgress,
                  ),
                  const SizedBox(height: 80),
                  Footer(
                    scrollProgress: _scrollProgress,
                    onContactTap: () => _navigateToSection("Contact"),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Enhanced AnimatedBackground Widget with more animations
class AnimatedBackground extends StatefulWidget {
  final AnimationController backgroundController;
  final AnimationController waveController;
  final AnimationController rotateController;
  final AnimationController pulseController;
  final AnimationController particleController;
  final AnimationController lineController;
  final double scrollProgress;
  final double mouseX;
  final double mouseY;

  const AnimatedBackground({
    super.key,
    required this.backgroundController,
    required this.waveController,
    required this.rotateController,
    required this.pulseController,
    required this.particleController,
    required this.lineController,
    required this.scrollProgress,
    required this.mouseX,
    required this.mouseY,
  });

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground> {
  late Size _size;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _size = MediaQuery.of(context).size;
  }

  @override
  Widget build(BuildContext context) {
    _size = MediaQuery.of(context).size;

    return AnimatedBuilder(
      animation: Listenable.merge([
        widget.backgroundController,
        widget.waveController,
        widget.rotateController,
        widget.pulseController,
        widget.particleController,
        widget.lineController
      ]),
      builder: (context, child) {
        final hue1 = (widget.backgroundController.value * 360).toInt();
        final hue2 =
            ((widget.backgroundController.value * 360) + 120).toInt() % 360;
        final hue3 =
            ((widget.backgroundController.value * 360) + 240).toInt() % 360;

        final primaryColor =
            HSLColor.fromAHSL(1, hue1.toDouble(), 0.2, 0.05).toColor();
        final secondaryColor =
            HSLColor.fromAHSL(1, hue2.toDouble(), 0.15, 0.08).toColor();
        final accentColor =
            HSLColor.fromAHSL(1, hue3.toDouble(), 0.1, 0.1).toColor();

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(
                sin(widget.backgroundController.value * 2 * pi) * 0.8,
                cos(widget.backgroundController.value * 2 * pi) * 0.8,
              ),
              end: Alignment(
                -sin(widget.backgroundController.value * 2 * pi) * 0.8,
                -cos(widget.backgroundController.value * 2 * pi) * 0.8,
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

              // Flowing lines
              _buildFlowingLines(),

              // Animated particles
              _buildAnimatedParticles(),

              // Pulsing circles
              _buildPulsingCircles(),

              // Mouse light effect
              _buildMouseLight(),

              // Gradient overlay
              _buildGradientOverlay(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRotatingOrbs() {
    return Transform.rotate(
      angle: widget.rotateController.value * 2 * pi,
      child: Stack(
        children: [
          _buildAnimatedOrb(
            centerX: 0.2,
            centerY: 0.2,
            size: 350,
            color: Colors.cyanAccent,
            orbitRadius: 120,
            speed: 0.5,
            opacity: 0.12,
          ),
          _buildAnimatedOrb(
            centerX: 0.8,
            centerY: 0.3,
            size: 280,
            color: Colors.purpleAccent,
            orbitRadius: 140,
            speed: 0.7,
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
            size: 250,
            color: Colors.pinkAccent,
            orbitRadius: 90,
            speed: 0.9,
            phase: 1,
            opacity: 0.07,
          ),
          _buildAnimatedOrb(
            centerX: 0.9,
            centerY: 0.9,
            size: 280,
            color: Colors.tealAccent,
            orbitRadius: 110,
            speed: 0.6,
            phase: 3,
            opacity: 0.09,
          ),
          _buildAnimatedOrb(
            centerX: 0.3,
            centerY: 0.5,
            size: 220,
            color: Colors.orangeAccent,
            orbitRadius: 130,
            speed: 0.4,
            phase: 5,
            opacity: 0.06,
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
      animation: widget.backgroundController,
      builder: (context, child) {
        final angle =
            widget.backgroundController.value * 2 * pi * speed + phase;
        final dx = cos(angle) * orbitRadius;
        final dy = sin(angle) * orbitRadius;

        return Positioned(
          left: (centerX * _size.width) + dx - size / 2,
          top: (centerY * _size.height) + dy - size / 2,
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
      animation: widget.waveController,
      builder: (context, child) {
        return CustomPaint(
          painter: BackgroundWavePainter(
            animation: widget.waveController,
            scrollProgress: widget.scrollProgress,
          ),
          size: Size.infinite,
        );
      },
    );
  }

  Widget _buildFlowingLines() {
    return AnimatedBuilder(
      animation: widget.lineController,
      builder: (context, child) {
        return CustomPaint(
          painter: FlowingLinePainter(
            animation: widget.lineController,
            scrollProgress: widget.scrollProgress,
          ),
          size: Size.infinite,
        );
      },
    );
  }

  Widget _buildAnimatedParticles() {
    return AnimatedBuilder(
      animation: widget.particleController,
      builder: (context, child) {
        return CustomPaint(
          painter: DynamicParticlePainter(
            animation: widget.particleController,
            pulseAnimation: widget.pulseController,
            scrollProgress: widget.scrollProgress,
          ),
          size: Size.infinite,
        );
      },
    );
  }

  Widget _buildPulsingCircles() {
    return AnimatedBuilder(
      animation: widget.pulseController,
      builder: (context, child) {
        return Stack(
          children: [
            _buildPulsingCircle(0.15, 0.15, 180, widget.pulseController.value),
            _buildPulsingCircle(
                0.85, 0.25, 150, 1 - widget.pulseController.value),
            _buildPulsingCircle(
                0.5, 0.85, 200, widget.pulseController.value * 0.6),
            _buildPulsingCircle(
                0.1, 0.7, 120, widget.pulseController.value * 0.8),
            _buildPulsingCircle(
                0.9, 0.8, 140, 1 - widget.pulseController.value * 0.4),
            _buildPulsingCircle(
                0.3, 0.45, 100, widget.pulseController.value * 0.5),
          ],
        );
      },
    );
  }

  Widget _buildPulsingCircle(
      double x, double y, double size, double intensity) {
    return Positioned(
      left: (x * _size.width) - size / 2,
      top: (y * _size.height) - size / 2,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.cyanAccent.withValues(alpha: (0.08 * intensity )),
              blurRadius: 40 * intensity,
              spreadRadius: 20 * intensity,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMouseLight() {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: widget.pulseController,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(
                  (widget.mouseX / _size.width) * 2 - 1,
                  (widget.mouseY / _size.height) * 2 - 1,
                ),
                radius: 0.8,
                colors: [
                  Colors.cyanAccent
                      .withValues(alpha: (0.06 * widget.pulseController.value )),
                  Colors.purpleAccent
                      .withValues(alpha: (0.03 * widget.pulseController.value )),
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
              Colors.black.withValues(alpha: (0.2 * widget.scrollProgress )),
              Colors.black.withValues(alpha: (0.5 * widget.scrollProgress )),
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
      ),
    );
  }
}

// Background Wave Painter
class BackgroundWavePainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  BackgroundWavePainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.05 - scrollProgress * 0.02 ))
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path();

    for (int i = 0; i < 5; i++) {
      path.reset();
      final yOffset = size.height * (0.15 + i * 0.175);
      final amplitude = 30 * (1 - scrollProgress * 0.3);
      final frequency = 0.005 + scrollProgress * 0.002;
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
  bool shouldRepaint(BackgroundWavePainter oldDelegate) => true;
}

// Flowing Line Painter
class FlowingLinePainter extends CustomPainter {
  final Animation<double> animation;
  final double scrollProgress;

  FlowingLinePainter({
    required this.animation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: (0.03 - scrollProgress * 0.01 ))
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final path = Path();
    final startX = -size.width * 0.5;
    final endX = size.width * 1.5;

    for (int i = 0; i < 12; i++) {
      path.reset();
      final t = i / 12;
      final y = size.height * (0.1 + t * 0.8);
      final phase = animation.value * 2 * pi + i * 0.6;

      path.moveTo(startX, y);

      for (double x = startX; x <= endX; x += 25) {
        final dx = x - startX;
        final offset = sin(dx * 0.015 + phase) * 25;
        path.lineTo(x, y + offset);
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(FlowingLinePainter oldDelegate) => true;
}

// Dynamic Particle Painter
class DynamicParticlePainter extends CustomPainter {
  final Animation<double> animation;
  final Animation<double> pulseAnimation;
  final double scrollProgress;
  final Random random = Random(123);

  DynamicParticlePainter({
    required this.animation,
    required this.pulseAnimation,
    required this.scrollProgress,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    // Small floating particles
    final smallPaint = Paint()
      ..color = Colors.cyanAccent.withValues(alpha: (0.04 - scrollProgress * 0.01 ))
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 100; i++) {
      final x = (random.nextDouble() * size.width) % size.width;
      final y = (random.nextDouble() * size.height + animation.value * 40) %
          size.height;
      final radius = 1 + sin(animation.value * 3 * pi + i) * 0.5;
      canvas.drawCircle(Offset(x, y), radius.clamp(1.0, 2.0), smallPaint);
    }

    // Pulsing particles
    final pulsePaint = Paint()
      ..color = Colors.purpleAccent.withValues(alpha: (0.03 ))
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 50; i++) {
      final x = (random.nextDouble() * size.width) % size.width;
      final y = (random.nextDouble() * size.height) % size.height;
      final pulseIntensity = (sin(pulseAnimation.value * 2 * pi + i) + 1) / 2;
      final radius = 2 + pulseIntensity * 2;
      canvas.drawCircle(Offset(x, y), radius, pulsePaint);
    }

    // Glowing dots
    final glowPaint = Paint()
      ..color = Colors.white.withValues(alpha: (0.02 ))
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 60; i++) {
      final x = (random.nextDouble() * size.width) % size.width;
      final y = (random.nextDouble() * size.height) % size.height;
      canvas.drawCircle(Offset(x, y), 1.5, glowPaint);
    }
  }

  @override
  bool shouldRepaint(DynamicParticlePainter oldDelegate) => true;
}
