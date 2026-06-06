import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:online_portfolio/presentation/project/project_model.dart';
import 'package:online_portfolio/presentation/project/project_painter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'input_project_data.dart';

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> with TickerProviderStateMixin {
  late AnimationController _backgroundController;
  late AnimationController _waveController;
  late AnimationController _rotateController;
  late AnimationController _pulseController;
  late AnimationController _popupController;
  Project? _selectedProject;
  double _scrollProgress = 0.0;
  final ScrollController _scrollController = ScrollController();

  final List<Project> projects = ProjectData.getProjects();

  @override
  void initState() {
    super.initState();
    _backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _popupController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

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
    _waveController.dispose();
    _rotateController.dispose();
    _pulseController.dispose();
    _popupController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _showProjectPopup(Project project) {
    setState(() {
      _selectedProject = project;
    });
    _popupController.forward(from: 0.0);
  }

  void _showCertificateDialog(BuildContext context, ProjectCertificate certificate, Color color) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: (0.9 )),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: _buildCertificatePopup(certificate, color),
        );
      },
    );
  }

  Widget _buildCertificatePopup(ProjectCertificate certificate, Color color) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
      tween: Tween<double>(begin: 0.8, end: 1.0),
      builder: (context, double scale, child) {
        return Transform.scale(
          scale: scale,
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 600,
              constraints: const BoxConstraints(maxHeight: 600),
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
                border: Border.all(color: color.withValues(alpha: (0.3 )), width: 2),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: (0.3 )),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              color.withValues(alpha: (0.2 )),
                              color.withValues(alpha: (0.05 )),
                            ],
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.verified_outlined, color: color, size: 28),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                certificate.name,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withValues(alpha: (0.1 )),
                                ),
                                child: const Icon(Icons.close, color: Colors.white70, size: 20),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Certificate Image
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              certificate.imagePath,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.white.withValues(alpha: (0.05 )),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.image_not_supported, size: 64, color: color.withValues(alpha: (0.5 ))),
                                        const SizedBox(height: 16),
                                        Text(
                                          "Certificate Image Preview",
                                          style: TextStyle(color: color),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      // Footer
                      Container(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Text(
                              certificate.issuer,
                              style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              certificate.date,
                              style: const TextStyle(color: Colors.white54, fontSize: 12),
                            ),
                            const SizedBox(height: 12),
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Close", style: TextStyle(color: Colors.white70)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0A0A0A),
      body: Stack(
        children: [
          _buildAnimatedBackground(),
          _buildMain(),
          if (_selectedProject != null) _buildProjectPopup(_selectedProject!),
        ],
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: Listenable.merge([_backgroundController, _waveController, _rotateController]),
      builder: (context, child) {
        final hue1 = (_backgroundController.value * 360).toInt();
        final hue2 = ((_backgroundController.value * 360) + 120).toInt() % 360;

        final primaryColor = HSLColor.fromAHSL(1, hue1.toDouble(), 0.15, 0.05).toColor();
        final secondaryColor = HSLColor.fromAHSL(1, hue2.toDouble(), 0.12, 0.08).toColor();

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
              colors: [primaryColor, secondaryColor, const Color(0xff0A0A0A)],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
          child: Stack(
            children: [
              _buildRotatingOrbs(),
              _buildWavePatterns(),
              CustomPaint(
                painter: ProjectGridPainter(
                  animation: _backgroundController,
                  scrollProgress: _scrollProgress,
                ),
                size: Size.infinite,
              ),
              CustomPaint(
                painter: ProjectParticlePainter(
                  animation: _pulseController,
                  scrollProgress: _scrollProgress,
                ),
                size: Size.infinite,
              ),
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
          _buildAnimatedOrb(centerX: 0.2, centerY: 0.2, size: 300, color: Colors.cyanAccent, orbitRadius: 100, speed: 0.5, opacity: 0.12),
          _buildAnimatedOrb(centerX: 0.8, centerY: 0.3, size: 250, color: Colors.purpleAccent, orbitRadius: 120, speed: 0.7, phase: 2, opacity: 0.1),
          _buildAnimatedOrb(centerX: 0.5, centerY: 0.7, size: 350, color: Colors.blueAccent, orbitRadius: 150, speed: 0.3, phase: 4, opacity: 0.08),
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
                colors: [color.withValues(alpha: (opacity )), color.withValues(alpha: (opacity * 0.5 )), Colors.transparent],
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
          painter: ProjectWavePainter(animation: _waveController, scrollProgress: _scrollProgress),
          size: Size.infinite,
        );
      },
    );
  }

  Widget _buildMain() {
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
                controller: _scrollController,
                itemCount: projects.length,
                itemBuilder: (context, index) => _buildProjectTile(projects[index], index),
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
        // Back Button
        InkWell(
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
                Icon(Icons.arrow_back, color: Colors.cyanAccent, size: 18),
                const SizedBox(width: 8),
                const Text("Back to Home", style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 30),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.cyanAccent.withValues(alpha: (0.2 )), Colors.blueAccent.withValues(alpha: (0.1 ))]),
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: Colors.cyanAccent.withValues(alpha: (0.3 ))),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.code, color: Colors.cyanAccent, size: 16),
              SizedBox(width: 6),
              Text("Creative Portfolio", style: TextStyle(color: Colors.cyanAccent, fontSize: 12, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(colors: [Color(0xFF00E5FF), Color(0xFFB388FF)]).createShader(bounds),
          child: const Text("Featured Projects", style: TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: -1.5)),
        ),
        const SizedBox(height: 12),
        Container(width: 60, height: 4, decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF00E5FF), Color(0xFFB388FF)]), borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 20),
        const Text("Explore my latest work and creative projects", style: TextStyle(color: Colors.white54, fontSize: 16, letterSpacing: 0.3)),
      ],
    );
  }

  Widget _buildProjectTile(Project project, int index) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool isHovered = false;
        return MouseRegion(
          onEnter: (_) => setState(() => isHovered = true),
          onExit: (_) => setState(() => isHovered = false),
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => _showProjectPopup(project),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(bottom: 24),
              // ignore: deprecated_member_use
              transform: Matrix4.identity()..translate(0.0, 0.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.white.withValues(alpha: (0.04 )), Colors.white.withValues(alpha: (0.02 ))],
                ),
                border: Border.all(color: Colors.white.withValues(alpha: (0.08 )), width: 1),
                boxShadow: [BoxShadow(color: project.color.withValues(alpha: (0 )), blurRadius: 0, offset: const Offset(0, 8))],
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    _buildProjectIcon(isHovered, project.color),
                    const SizedBox(width: 24),
                    _buildProjectImage(project),
                    const SizedBox(width: 24),
                    Expanded(child: _buildProjectContent(project, isHovered)),
                    _buildArrowIcon(isHovered, project.color),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProjectIcon(bool isHovered, Color color) => Container(
    width: 48, height: 48,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(colors: [color.withValues(alpha: (isHovered ? 0.3 : 0.2 )), color.withValues(alpha: (isHovered ? 0.2 : 0.1 ))]),
      border: Border.all(color: color.withValues(alpha: (isHovered ? 0.8 : 0.4 )), width: 2),
    ),
    child: Icon(Icons.code, color: color.withValues(alpha: (isHovered ? 1 : 0.7 )), size: 24),
  );

  Widget _buildProjectImage(Project project) => ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: Container(width: 80, height: 80, decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.white.withValues(alpha: (0.1 )), Colors.white.withValues(alpha: (0.05 ))])),
        child: Image.asset(project.imagePath, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Icon(Icons.code, color: project.color, size: 40))),
  );

  Widget _buildProjectContent(Project project, bool isHovered) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(children: [
        Expanded(child: Text(project.title, style: TextStyle(color: isHovered ? project.color : Colors.white, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: -0.5))),
        Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: project.color.withValues(alpha: (0.15 )), borderRadius: BorderRadius.circular(20)),
            child: Text(project.category, style: TextStyle(color: project.color, fontSize: 11, fontWeight: FontWeight.w500))),
      ]),
      const SizedBox(height: 8),
      Text(project.subtitle, style: const TextStyle(color: Colors.white70, fontSize: 14)),
      const SizedBox(height: 12),
      Text(project.description, style: TextStyle(color: Colors.white.withValues(alpha: (0.6 )), fontSize: 13, height: 1.5), maxLines: 2, overflow: TextOverflow.ellipsis),
      const SizedBox(height: 12),
      const SizedBox(height: 12),
      Wrap(spacing: 8, runSpacing: 8, children: project.technologies.take(3).map((tech) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: (0.05 )), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white.withValues(alpha: (0.1 )))),
        child: Text(tech, style: const TextStyle(color: Colors.cyanAccent, fontSize: 11, fontWeight: FontWeight.w500)),
      )).toList()),
    ],
  );

  Widget _buildArrowIcon(bool isHovered, Color color) => Container(
    width: 36, height: 36,
    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: (isHovered ? 0.1 : 0.05 ))),
    child: Icon(Icons.arrow_forward_rounded, color: isHovered ? color : Colors.white38, size: 18),
  );

  Widget _buildProjectPopup(Project project) {
    return GestureDetector(
      onTap: () { setState(() { _selectedProject = null; }); _popupController.reverse(); },
      child: Container(
        color: Colors.black.withValues(alpha: (0.85 )),
        child: Center(
          child: AnimatedBuilder(
            animation: _popupController,
            builder: (context, child) => Transform.scale(
              scale: 0.8 + (0.2 * _popupController.value),
              child: Opacity(
                opacity: _popupController.value,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: 800,
                    constraints: const BoxConstraints(maxHeight: 750),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [const Color(0xff1A1A1A), const Color(0xff0D0D0D)]),
                      border: Border.all(color: project.color.withValues(alpha: (0.3 )), width: 2),
                      boxShadow: [BoxShadow(color: project.color.withValues(alpha: (0.3 )), blurRadius: 30, spreadRadius: 5)],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                        child: SingleChildScrollView(
                          child: Column(mainAxisSize: MainAxisSize.min, children: [
                            _buildPopupHeader(project),
                            _buildPopupContent(project),
                          ]),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPopupHeader(Project project) {
    return Stack(
      children: [
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [project.color.withValues(alpha: (0.3 )), project.color.withValues(alpha: (0.1 ))],
            ),
          ),
          child: Center(
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: (0.1 )),
                border: Border.all(color: project.color, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: project.color.withValues(alpha: (0.3 )),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  project.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(Icons.code, color: project.color, size: 60),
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
                setState(() {
                  _selectedProject = null;
                });
                _popupController.reverse();
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPopupContent(Project project) {
    int currentImageIndex = 0;
    return StatefulBuilder(
      builder: (context, setState) => Padding(
        padding: const EdgeInsets.all(32),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(project.title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: -0.5)),
              const SizedBox(height: 8),
              Text(project.subtitle, style: TextStyle(color: project.color, fontSize: 16, fontWeight: FontWeight.w500)),
            ])),
            Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: project.color.withValues(alpha: (0.15 )), borderRadius: BorderRadius.circular(20), border: Border.all(color: project.color.withValues(alpha: (0.3 )))),
                child: Text(project.category, style: TextStyle(color: project.color, fontSize: 13, fontWeight: FontWeight.w500))),
          ]),
          const SizedBox(height: 24), const Divider(color: Colors.white12, height: 1), const SizedBox(height: 24),

          // Image Carousel
          if (project.images.isNotEmpty) ...[
            Stack(children: [
              Container(height: 250, width: double.infinity, decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), gradient: LinearGradient(colors: [project.color.withValues(alpha: (0.2 )), project.color.withValues(alpha: (0.05 ))])),
                  child: ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.asset(project.images[currentImageIndex], fit: BoxFit.cover, errorBuilder: (_, __, ___) => Center(child: Icon(Icons.image, size: 80, color: project.color))))),
              if (project.images.length > 1) ...[
                Positioned(left: 16, top: 100, child: GestureDetector(onTap: () => setState(() { currentImageIndex = (currentImageIndex - 1 + project.images.length) % project.images.length; }),
                    child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.black.withValues(alpha: (0.6 ))), child: Icon(Icons.chevron_left, color: project.color)))),
                Positioned(right: 16, top: 100, child: GestureDetector(onTap: () => setState(() { currentImageIndex = (currentImageIndex + 1) % project.images.length; }),
                    child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.black.withValues(alpha: (0.6 ))), child: Icon(Icons.chevron_right, color: project.color)))),
                Positioned(bottom: 16, left: 0, right: 0, child: Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(project.images.length, (index) => Container(margin: const EdgeInsets.symmetric(horizontal: 4), width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: currentImageIndex == index ? project.color : Colors.white.withValues(alpha: (0.5 ))))))),
              ],
            ]),
            const SizedBox(height: 24),
          ],
          const SizedBox(height: 24),

          // Description
          const Text("Overview", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Text(project.fullDescription, style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.6)),
          const SizedBox(height: 24),

          // Features
          const Text("Key Features", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(spacing: 12, runSpacing: 8, children: project.features.map((feature) => Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.check_circle, size: 16, color: project.color), const SizedBox(width: 8), Text(feature, style: const TextStyle(color: Colors.white70, fontSize: 14))])).toList()),
          const SizedBox(height: 24),

          // Technologies
          const Text("Technologies Used", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(spacing: 10, runSpacing: 10, children: project.technologies.map((tech) => Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(gradient: LinearGradient(colors: [project.color.withValues(alpha: (0.1 )), project.color.withValues(alpha: (0.05 ))]), borderRadius: BorderRadius.circular(25), border: Border.all(color: project.color.withValues(alpha: (0.3 )))),
              child: Text(tech, style: const TextStyle(color: Colors.cyanAccent, fontSize: 13, fontWeight: FontWeight.w500)))).toList()),
          const SizedBox(height: 24),

          // Certificates
          if (project.certificates.isNotEmpty) ...[
            const Text("Certifications & Awards", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Wrap(spacing: 15, runSpacing: 15, children: project.certificates.map((cert) => GestureDetector(
              onTap: () => _showCertificateDialog(context, cert, project.color),
              child: Container(width: 180, padding: const EdgeInsets.all(12), decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.white.withValues(alpha: (0.03 )), border: Border.all(color: project.color.withValues(alpha: (0.2 )))),
                  child: Column(children: [
                    Container(height: 100, width: double.infinity, decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: project.color.withValues(alpha: (0.1 ))),
                        child: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.asset(cert.imagePath, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Icon(Icons.verified, size: 40, color: project.color)))),
                    const SizedBox(height: 8),
                    Text(cert.name, style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
                    Text(cert.issuer, style: const TextStyle(color: Colors.white54, fontSize: 11), textAlign: TextAlign.center),
                  ])),
            )).toList()),
            const SizedBox(height: 24),
          ],

          // Action Buttons
          Row(children: [
            Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), side: BorderSide(color: project.color.withValues(alpha: (0.5 )))),
                onPressed: () async { final uri = Uri.parse(project.githubUrl); if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication); },
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.code, size: 18, color: project.color), const SizedBox(width: 8), Text("View GitHub", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500))]))),
            const SizedBox(width: 16),
            Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: project.color, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                onPressed: () async { final uri = Uri.parse(project.liveUrl); if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication); },
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: const [Icon(Icons.open_in_browser, size: 18, color: Colors.black), SizedBox(width: 8), Text("Live Demo", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black))]))),
          ]),
          const SizedBox(height: 16),
          Center(child: TextButton(onPressed: () { setState(() { _selectedProject = null; }); _popupController.reverse(); }, child: const Text("Close", style: TextStyle(color: Colors.white54, fontSize: 14)))),
        ]),
      ),
    );
  }
}