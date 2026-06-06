import 'package:flutter/material.dart';
import 'package:online_portfolio/utils/responsive.dart';

class Navbar extends StatefulWidget {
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
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  bool _showMobileMenu = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = (Responsive.isMobile(context) || Responsive.isTablet(context));
    final horizontalPadding =
    isMobile ? 16.0 : (Responsive.isTablet(context) ? 20.0 : 60.0);

    return Stack(
      children: [
        if (isMobile) _buildMobileMenuOverlay(),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: Colors.white.withValues(alpha: (0.03 - widget.scrollProgress * 0.01)),
              border: Border.all(
                  color: Colors.white.withValues(alpha: (0.08 - widget.scrollProgress * 0.03))),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: isMobile ? _buildMobileNavbar() : _buildDesktopNavbar(),
          ),
        )
      ],
    );
  }

  Widget _buildMobileNavbar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildLogo(isMobile: true),
        GestureDetector(
          onTap: () => setState(() => _showMobileMenu = !_showMobileMenu),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.cyanAccent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _showMobileMenu ? Icons.close : Icons.menu,
              color: Colors.cyanAccent,
              size: 24,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileMenuOverlay() {
    if (!_showMobileMenu) return const SizedBox.shrink();

    return GestureDetector(
      onTap: () => setState(() => _showMobileMenu = false),
      child: Container(
        height: 600,
        color: Colors.transparent,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Material(
            color: Colors.transparent,
            elevation: 16,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.7,
              height: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...['About', 'Education', 'Skills', 'Experience', 'Projects', 'Contact']
                      .map((item) => _mobileNavItem(item)),
                  const SizedBox(height: 40),
                  _buildResumeButton(isMobileMenu: true),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _mobileNavItem(String text) {
    return GestureDetector(
      onTap: () {
        setState(() => _showMobileMenu = false);
        widget.onNavigate(text);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopNavbar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildLogo(),
        _buildNavItems(),
        _buildResumeButton(),
      ],
    );
  }

  Widget _buildLogo({bool isMobile = false}) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [Color(0xFF00E5FF), Color(0xFFB388FF)],
      ).createShader(bounds),
      child: Text(
        "PORTFOLIO",
        style: TextStyle(
          fontSize: isMobile ? 20 : 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: isMobile ? 0 : 4,
        ),
      ),
    );
  }

  Widget _buildNavItems() {
    const navItems = [
      "About",
      "Education",
      "Skills",
      "Experience",
      "Projects",
      "Contact"
    ];

    return Row(
      children: navItems.map((item) => _navItem(item)).toList(),
    );
  }

  Widget _navItem(String text) {
    return GestureDetector(
      onTap: () => widget.onNavigate(text),
      // No mouseCursor – avoids mouse tracking issues on web
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 15),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white70.withValues(alpha: (1 - widget.scrollProgress * 0.2)),
            fontSize: 14,
            letterSpacing: 1.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // Custom button to replace ElevatedButton – avoids internal MouseRegion
  Widget _buildResumeButton({bool isMobileMenu = false}) {
    return GestureDetector(
      onTap: () {
        if (isMobileMenu) setState(() => _showMobileMenu = false);
        widget.onDownloadResume();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          gradient: LinearGradient(
            colors: [
              Colors.cyanAccent.withValues(alpha: 0.2),
              Colors.purpleAccent.withValues(alpha: 0.2),
            ],
          ),
          border: Border.all(color: Colors.cyanAccent.withValues(alpha: 0.5)),
        ),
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