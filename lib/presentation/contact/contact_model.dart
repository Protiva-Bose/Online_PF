import 'package:flutter/material.dart';

class ContactMethod {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;
  final VoidCallback action;

  ContactMethod({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
    required this.action,
  });
}

class ContactInfoCard extends StatefulWidget {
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
  State<ContactInfoCard> createState() => _ContactInfoCardState();
}
class _ContactInfoCardState extends State<ContactInfoCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.pulseAnimation,
      builder: (context, child) {
        return MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => isHovered = true),
          onExit: (_) => setState(() => isHovered = false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              width: 550,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withValues(alpha: (isHovered ? 0.08 : 0.04 )),
                    Colors.white.withValues(alpha: (isHovered ? 0.04 : 0.02 )),
                  ],
                ),
                border: Border.all(
                  color: isHovered
                      ? widget.color.withValues(alpha: (0.6 ))
                      : Colors.white.withValues(alpha: (0.08 )),
                  width: isHovered ? 1.5 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withValues(alpha: (isHovered ? 0.3 : 0.1 + widget.pulseAnimation.value * 0.05)),
                    blurRadius: isHovered ? 30 : 20,
                    spreadRadius: isHovered ? 2 : 1,
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Animated Icon Container
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [
                          widget.color.withValues(alpha: (isHovered ? 0.3 : 0.15 )),
                          widget.color.withValues(alpha: (isHovered ? 0.15 : 0.08 )),
                        ],
                      ),
                      border: Border.all(
                        color: widget.color.withValues(alpha: (isHovered ? 0.5 : 0.2 )),
                        width: isHovered ? 2 : 1,
                      ),
                    ),
                    child: Icon(
                      widget.icon,
                      color: widget.color,
                      size: 35,
                    ),
                  ),
                  const SizedBox(width: 20),
                  // Text Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.value,
                          style: TextStyle(
                            color: isHovered ? widget.color : Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          widget.subtitle,
                          style: const TextStyle(
                            color: Colors.white38,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Arrow Icon
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    // ignore: deprecated_member_use
                    transform: Matrix4.identity()..translate(isHovered ? 8 : 0, 0),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: widget.color.withValues(alpha: (isHovered ? 1 : 0.5 )),
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
