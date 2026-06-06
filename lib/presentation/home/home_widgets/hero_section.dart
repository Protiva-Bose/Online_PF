import 'dart:math';
import 'package:flutter/material.dart';
import 'package:online_portfolio/utils/responsive.dart';

class HeroSection extends StatelessWidget {
  final AnimationController glowController;
  final AnimationController floatingController;
  final AnimationController fadeInController;
  final Function(String) onNavigate;

  const HeroSection({
    super.key,
    required this.glowController,
    required this.floatingController,
    required this.fadeInController,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context) || Responsive.isTablet(context);

    return FadeTransition(
      opacity: fadeInController,
      child: Padding(
        padding: Responsive.getPadding(context),
        child: isMobile
            ? Column(
                children: [
                  _buildAnimatedAvatar(),
                  const SizedBox(height: 40),
                  _buildHeroContent(context),
                ],
              )
            : Row(
                children: [
                  Expanded(
                    child: _buildHeroContent(context),
                  ),
                  if (!isMobile) const SizedBox(width: 60),
                  if (!isMobile) _buildAnimatedAvatar(),
                ],
              ),
      ),
    );
  }

  Widget _buildHeroContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeroBadge(),
        const SizedBox(height: 25),
        _buildHeroTitle(context),
        const SizedBox(height: 25),
        _buildHeroSubtitle(),
        const SizedBox(height: 30),
        _buildHeroDescription(context),
        const SizedBox(height: 45),
        _buildHeroButtons(context),
      ],
    );
  }

  Widget _buildHeroBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        gradient: LinearGradient(
          colors: [
            Colors.cyanAccent.withValues(alpha: (0.15 )),
            Colors.purpleAccent.withValues(alpha: (0.15 ))
          ],
        ),
        border: Border.all(color: Colors.cyanAccent.withValues(alpha: (0.3 ))),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.cyanAccent,
              boxShadow: [
                BoxShadow(
                  color: Colors.cyanAccent,
                  blurRadius: 8,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            "Available for work",
            style: TextStyle(
              color: Colors.cyanAccent,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroTitle(BuildContext context) {
    final titleFontSize = Responsive.getResponsiveFontSize(
      context,
      mobile: 32,
      tablet: 48,
      desktop: 85,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeTransition(
          opacity: glowController,
          child: const Text(
            "HELLO I'M",
            style: TextStyle(
              color: Colors.cyanAccent,
              fontSize: 18,
              letterSpacing: 6,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 15),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF00E5FF), Color(0xFFB388FF)],
          ).createShader(bounds),
          child: Text(
            "PROTIVA BOSE",
            style: TextStyle(
              fontSize: titleFontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1,
              letterSpacing: -2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroSubtitle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: (0.03 )),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Text(
        "Flutter Developer • Software Developer",
        style: TextStyle(
          color: Colors.white70,
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildHeroDescription(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return SizedBox(
      width: isMobile ? double.infinity : 550,
      child: const Text(
        "Passionate Flutter developer and final-year CSE student at NITER, focused on building modern, high-performance mobile and web applications with clean UI and smooth user experiences.",
        style: TextStyle(
          color: Colors.white60,
          fontSize: 16,
          height: 1.6,
        ),
      ),
    );
  }

  Widget _buildHeroButtons(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: [
        _buildPrimaryButton(),
        if (!isMobile) _buildSecondaryButton(),
      ],
    );
  }

  Widget _buildPrimaryButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        gradient: LinearGradient(
          colors: [Colors.cyanAccent, Colors.cyanAccent.withValues(alpha: (0.8 ))],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.cyanAccent.withValues(alpha: (0.4 )),
            blurRadius: 20,
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 45, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
        ),
        onPressed: () => onNavigate("Contact"),
        child: const Text(
          "HIRE ME",
          style: TextStyle(
            fontSize: 16,
            letterSpacing: 2,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Colors.white.withValues(alpha: (0.3 ))),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 45, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
        ),
        onPressed: () => onNavigate("Projects"),
        child: const Text(
          "VIEW WORK",
          style: TextStyle(
            fontSize: 16,
            letterSpacing: 2,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedAvatar() {
    return AnimatedBuilder(
      animation: floatingController,
      builder: (context, child) {
        double dy = sin(floatingController.value * 2 * pi) * 15;

        return Transform.translate(
          offset: Offset(0, dy),
          child: Container(
            width: 380,
            height: 380,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Colors.cyanAccent.withValues(alpha: (0.8 )),
                  Colors.purpleAccent.withValues(alpha: (0.8 )),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.cyanAccent.withValues(alpha: (0.3 )),
                  blurRadius: 80,
                  spreadRadius: 20,
                ),
              ],
            ),
            padding: const EdgeInsets.all(4),
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("assets/images/toon5.jpg.jpeg"),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
