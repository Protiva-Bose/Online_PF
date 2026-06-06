import 'package:flutter/material.dart';

class Footer extends StatelessWidget {
  final double scrollProgress;
  final VoidCallback onContactTap;

  const Footer({
    super.key,
    required this.scrollProgress,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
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
              const Text(
                "© 2026 Protiva Bose • Flutter Developer",
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 14,
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}