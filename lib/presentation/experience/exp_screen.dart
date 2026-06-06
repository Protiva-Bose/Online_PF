import 'dart:ui';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'exp_model.dart';
import 'exp_painter_screen.dart';
import 'input_exp_data.dart';

class ExperienceScreen extends StatefulWidget {
  const ExperienceScreen({super.key});

  @override
  State<ExperienceScreen> createState() => _ExperienceScreenState();
}

class _ExperienceScreenState extends State<ExperienceScreen> with TickerProviderStateMixin {
  late AnimationController _gradientController;
  late AnimationController _particleController;

  @override
  void initState() {
    super.initState();
    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _gradientController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  void _showExperiencePopup(Experience exp) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: (0.85 )),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: _buildModernPopup(exp),
        );
      },
    );
  }

  Widget _buildBackground() {
    return AnimatedBuilder(
      animation: _gradientController,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(
                  const Color(0xff0A0A0A),
                  const Color(0xff1A1A2E),
                  _gradientController.value,
                )!,
                Color.lerp(
                  const Color(0xff1A1A1A),
                  const Color(0xff16213E),
                  _gradientController.value,
                )!,
                Color.lerp(
                  const Color(0xff0D0D0D),
                  const Color(0xff0F3460),
                  _gradientController.value,
                )!,
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Animated gradient orbs
              _buildAnimatedOrb(
                top: 100,
                left: -100,
                size: 300,
                color: Colors.cyanAccent,
                offsetX: 50,
                offsetY: 50,
              ),
              _buildAnimatedOrb(
                bottom: 100,
                right: -100,
                size: 250,
                color: Colors.purpleAccent,
                offsetX: -50,
                offsetY: 50,
                phase: 2,
              ),
              _buildAnimatedOrb(
                top: null,
                left: null,
                size: 200,
                color: Colors.blueAccent,
                offsetX: 30,
                offsetY: -30,
                phase: 4,
                centerScreen: true,
              ),
              // Grid pattern
              CustomPaint(
                painter: AnimatedGridPainter(_particleController),
                size: Size.infinite,
              ),
              // Floating particles
              CustomPaint(
                painter: FloatingParticlePainter(_particleController),
                size: Size.infinite,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAnimatedOrb({
    double? top,
    double? bottom,
    double? left,
    double? right,
    required double size,
    required Color color,
    double offsetX = 0,
    double offsetY = 0,
    double phase = 0,
    bool centerScreen = false,
  }) {
    return AnimatedBuilder(
      animation: _gradientController,
      builder: (context, child) {
        double dx = sin(_gradientController.value * 2 * pi + phase) * offsetX;
        double dy = cos(_gradientController.value * 2 * pi + phase) * offsetY;

        return Positioned(
          top: centerScreen ? null : (top != null ? top + dy : null),
          bottom: centerScreen ? null : (bottom != null ? bottom - dy : null),
          left: centerScreen ? null : (left != null ? left + dx : null),
          right: centerScreen ? null : (right != null ? right - dx : null),
          child: centerScreen ? Center(
            child: Transform.translate(
              offset: Offset(dx, dy),
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      color.withValues(alpha: (0.15 )),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ) : Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  color.withValues(alpha: (0.15 )),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMain() {
    final experiences = ExperienceData.getExperiences();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 60),
            Expanded(
              child: ListView.builder(
                itemCount: experiences.length,
                itemBuilder: (context, index) {
                  return _buildModernTile(experiences[index], index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.cyanAccent.withValues(alpha: (0.2 )), Colors.blueAccent.withValues(alpha: (0.1 ))],
            ),
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: Colors.cyanAccent.withValues(alpha: (0.3 ))),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.work_outline, color: Colors.cyanAccent, size: 16),
              SizedBox(width: 6),
              Text(
                "Professional Journey",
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
            "Work Experience",
            style: TextStyle(
              fontSize: 64,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: -1.5,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.cyanAccent, Colors.blueAccent],
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          ExperienceData.getHeaderSubtitle(),
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 16,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildModernTile(Experience exp, int index) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool isHovered = false;

        return MouseRegion(
          onEnter: (_) => setState(() => isHovered = true),
          onExit: (_) => setState(() => isHovered = false),
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () {
              _showExperiencePopup(exp);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(bottom: 24),
              transform: Matrix4.identity()
                // ignore: deprecated_member_use
                ..translate(0.0, 0.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withValues(alpha: (0.04 )),
                    Colors.white.withValues(alpha: (0.02 )),
                  ],
                ),
                border: Border.all(
                  color: Colors.white.withValues(alpha: (0.08 )),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyanAccent.withValues(alpha: (0 )),
                    blurRadius: 0,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    _buildTimelineIcon(isHovered),
                    const SizedBox(width: 24),
                    _buildImageSection(exp),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildContentSection(exp, isHovered),
                    ),
                    _buildArrowIcon(isHovered),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTimelineIcon(bool isHovered) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            Colors.cyanAccent.withValues(alpha: (isHovered ? 0.3 : 0.2 )),
            Colors.blueAccent.withValues(alpha: (isHovered ? 0.2 : 0.1 )),
          ],
        ),
        border: Border.all(
          color: Colors.cyanAccent.withValues(alpha: (isHovered ? 0.8 : 0.4 )),
          width: 2,
        ),
      ),
      child: Icon(
        Icons.work_outline,
        color: Colors.cyanAccent.withValues(alpha: (isHovered ? 1 : 0.7 )),
        size: 24,
      ),
    );
  }

  Widget _buildImageSection(Experience exp) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white.withValues(alpha: (0.1 )), Colors.white.withValues(alpha: (0.05 ))],
          ),
        ),
        child: Image.asset(
          exp.image,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.business, color: Colors.white54, size: 40);
          },
        ),
      ),
    );
  }

  Widget _buildContentSection(Experience exp, bool isHovered) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                exp.title,
                style: TextStyle(
                  color: isHovered ? Colors.cyanAccent : Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.cyanAccent.withValues(alpha: (0.15 )),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                exp.duration,
                style: const TextStyle(
                  color: Colors.cyanAccent,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          exp.role,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          exp.description,
          style: TextStyle(
            color: Colors.white.withValues(alpha: (0.6 )),
            fontSize: 13,
            height: 1.5,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: exp.technologies.take(3).map((tech) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: (0.05 )),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withValues(alpha: (0.1 ))),
              ),
              child: Text(
                tech,
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildArrowIcon(bool isHovered) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: (isHovered ? 0.1 : 0.05 )),
      ),
      child: Icon(
        Icons.arrow_forward_rounded,
        color: isHovered ? Colors.cyanAccent : Colors.white38,
        size: 18,
      ),
    );
  }

  Widget _buildModernPopup(Experience exp) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
      tween: Tween<double>(begin: 0.8, end: 1.0),
      builder: (context, double scale, child) {
        return Transform.scale(
          scale: scale,
          child: Opacity(
            opacity: (scale - 0.8) / 0.2,
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.8,
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.85,
                  maxWidth: 800,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xff1A1A1A),
                      const Color(0xff0D0D0D),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: (0.1 )),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: (0.5 )),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(32),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildPopupHeader(exp),
                          _buildPopupContent(exp),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPopupHeader(Experience exp) {
    return Stack(
      children: [
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.cyanAccent.withValues(alpha: (0.3 )),
                Colors.blueAccent.withValues(alpha: (0.1 )),
              ],
            ),
          ),
          child: Center(
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: (0.1 )),
                border: Border.all(color: Colors.cyanAccent, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyanAccent.withValues(alpha: (0.3 )),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  exp.image,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.business, color: Colors.white70, size: 60);
                  },
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 16,
          right: 16,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withValues(alpha: (0.6 )),
              border: Border.all(color: Colors.white.withValues(alpha: (0.2 ))),
            ),
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white, size: 20),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPopupContent(Experience exp) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exp.title,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      exp.role,
                      style: const TextStyle(
                        color: Colors.cyanAccent,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.cyanAccent.withValues(alpha: (0.15 )),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.cyanAccent.withValues(alpha: (0.3 ))),
                ),
                child: Text(
                  exp.duration,
                  style: const TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(color: Colors.white12, height: 1),
          const SizedBox(height: 24),

          const Text(
            "Description",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            exp.description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            "Technologies & Tools",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: exp.technologies.map((tech) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.cyanAccent.withValues(alpha: (0.1 )), Colors.blueAccent.withValues(alpha: (0.05 ))],
                  ),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.cyanAccent.withValues(alpha: (0.3 ))),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, size: 14, color: Colors.cyanAccent),
                    const SizedBox(width: 6),
                    Text(
                      tech,
                      style: const TextStyle(
                        color: Colors.cyanAccent,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),

          if (exp.achievements.isNotEmpty) ...[
            const SizedBox(height: 24),
            const Text(
              "Key Achievements",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ...exp.achievements.map((achievement) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.star, size: 16, color: Colors.amberAccent),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        achievement,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],

          const SizedBox(height: 32),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: BorderSide(color: Colors.cyanAccent.withValues(alpha: (0.5 ))),
                  ),
                  onPressed: () async {
                    final uri = Uri.parse(exp.url);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "View Company Profile",
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.arrow_forward, size: 18, color: Colors.cyanAccent),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: BorderSide(color: Colors.white.withValues(alpha: (0.3 ))),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Close",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0A0A0A),
      body: Stack(
        children: [
          _buildBackground(),
          _buildMain(),
        ],
      ),
    );
  }
}