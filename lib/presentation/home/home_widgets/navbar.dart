import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  final double scrollProgress;
  final Function(String) onNavigate;
  final VoidCallback onDownloadResume;

  const Navbar({
    super.key,
    required this.scrollProgress,
    required this.onNavigate,
    required this.onDownloadResume,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 60),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: Colors.white.withOpacity(0.03 - scrollProgress * 0.01),
          border: Border.all(color: Colors.white.withOpacity(0.08 - scrollProgress * 0.03)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildLogo(),
            _buildNavItems(),
            _buildResumeButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [Color(0xFF00E5FF), Color(0xFFB388FF)],
      ).createShader(bounds),
      child: const Text(
        "PORTFOLIO",
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: 4,
        ),
      ),
    );
  }

  Widget _buildNavItems() {
    const navItems = ["About", "Education", "Skills", "Experience", "Projects", "Contact"];

    return Row(
      children: navItems.map((item) => _navItem(item)).toList(),
    );
  }

  Widget _navItem(String text) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => onNavigate(text),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 15),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white70.withOpacity(1 - scrollProgress * 0.2),
              fontSize: 14,
              letterSpacing: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResumeButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        gradient: LinearGradient(
          colors: [Colors.cyanAccent.withOpacity(0.2), Colors.purpleAccent.withOpacity(0.2)],
        ),
        border: Border.all(color: Colors.cyanAccent.withOpacity(0.5)),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
        ),
        onPressed: onDownloadResume,
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.download, color: Colors.cyanAccent, size: 18),
            SizedBox(width: 8),
            Text(
              "Resume",
              style: TextStyle(
                fontSize: 14,
                letterSpacing: 1,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}