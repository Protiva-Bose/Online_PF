import 'dart:math';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SmartFooter extends StatefulWidget {
  final double scrollProgress;
  final VoidCallback onContactTap;

  const SmartFooter({
    super.key,
    required this.scrollProgress,
    required this.onContactTap,
  });

  @override
  State<SmartFooter> createState() => _SmartFooterState();
}

class _SmartFooterState extends State<SmartFooter> with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _pulseController;

  bool _isHovered = false;
  int _hoveredIndex = -1;

  final List<SocialLink> socialLinks = [
    SocialLink(
      icon: Icons.email_outlined,
      label: "Email",
      url: "mailto:protiva.bose06@gmail.com",
      color: Colors.redAccent,
    ),
    SocialLink(
      icon: Icons.link,
      label: "LinkedIn",
      url: "https://www.linkedin.com/in/protiva06",
      color: Colors.blueAccent,
    ),
    SocialLink(
      icon: Icons.code,
      label: "GitHub",
      url: "https://github.com/Protiva-Bose?tab=projects",
      color: Colors.white,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not launch $url'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 60),
      child: Column(
        children: [
          _buildConnectSection(),
          const SizedBox(height: 50),
          _buildSocialLinks(),
          const SizedBox(height: 60),
          _buildDivider(),
          const SizedBox(height: 30),
          _buildCopyright(),
        ],
      ),
    );
  }

  Widget _buildConnectSection() {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF00E5FF), Color(0xFFB388FF)],
          ).createShader(bounds),
          child: Text(
            "LET'S CONNECT",
            style: TextStyle(
              fontSize: 48 - widget.scrollProgress * 5,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 4,
            ),
          ),
        ),
        const SizedBox(height: 15),
        Container(
          width: 60,
          height: 3,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF00E5FF), Color(0xFFB388FF)],
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 20),
        AnimatedBuilder(
          animation: _floatController,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, sin(_floatController.value * 2 * pi) * 5),
              child: Text(
                "Have a project in mind? Let's bring it to life",
                style: TextStyle(
                  color: Colors.white60.withValues(alpha: (1 - widget.scrollProgress * 0.2 )),
                  fontSize: 18,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSocialLinks() {
    return Wrap(
      spacing: 40,
      runSpacing: 30,
      alignment: WrapAlignment.center,
      children: List.generate(socialLinks.length, (index) {
        return _buildSocialIcon(socialLinks[index], index);
      }),
    );
  }

  Widget _buildSocialIcon(SocialLink link, int index) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hoveredIndex = index),
      onExit: (_) => setState(() => _hoveredIndex = -1),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _launchURL(link.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          transform: Matrix4.identity()
            // ignore: deprecated_member_use
            ..translate(0, _hoveredIndex == index ? -10 : 0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _hoveredIndex == index
                        ? [link.color.withValues(alpha: (0.3 )), link.color.withValues(alpha: (0.1 ))]
                        : [Colors.white.withValues(alpha: (0.05 )), Colors.white.withValues(alpha: (0.02 ))],
                  ),
                  border: Border.all(
                    color: _hoveredIndex == index
                        ? link.color.withValues(alpha: (0.8 ))
                        : Colors.white.withValues(alpha: (0.1 )),
                    width: _hoveredIndex == index ? 2 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _hoveredIndex == index
                          ? link.color.withValues(alpha: (0.4 ))
                          : Colors.transparent,
                      blurRadius: _hoveredIndex == index ? 20 : 0,
                      spreadRadius: _hoveredIndex == index ? 5 : 0,
                    ),
                  ],
                ),
                child: Icon(
                  link.icon,
                  color: _hoveredIndex == index
                      ? link.color
                      : Colors.white54,
                  size: _hoveredIndex == index ? 30 : 28,
                ),
              ),
              const SizedBox(height: 8),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                style: TextStyle(
                  color: _hoveredIndex == index
                      ? link.color
                      : Colors.white54,
                  fontSize: 12,
                  fontWeight: _hoveredIndex == index
                      ? FontWeight.w600
                      : FontWeight.w400,
                ),
                child: Text(link.label),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 1,
        width: _isHovered ? 200 : 150,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.transparent,
              Colors.cyanAccent.withValues(alpha: (_isHovered ? 0.8 : 0.3 )),
              Colors.purpleAccent.withValues(alpha: (_isHovered ? 0.8 : 0.3 )),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCopyright() {
    return Column(
      children: [
        const Text(
          "Protiva Bose",
          style: TextStyle(
            color: Colors.white38,
            fontSize: 12,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class SocialLink {
  final IconData icon;
  final String label;
  final String url;
  final Color color;

  SocialLink({
    required this.icon,
    required this.label,
    required this.url,
    required this.color,
  });
}