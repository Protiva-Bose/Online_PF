import 'package:flutter/material.dart';
import 'section_title.dart';

class AboutSection extends StatelessWidget {
  final GlobalKey aboutKey;
  final double scrollProgress;

  const AboutSection({
    super.key,
    required this.aboutKey,
    required this.scrollProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: aboutKey,
      padding: const EdgeInsets.symmetric(horizontal: 80),
      child: Column(
        children: [
          SectionTitle(
            title: "ABOUT ME",
            scrollProgress: scrollProgress,
          ),
          const SizedBox(height: 50),
          Row(
            children: [
              Expanded(child: _buildAboutCard()),
              const SizedBox(width: 50),
              Expanded(child: _buildStatsCard()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAboutCard() {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.05),
            Colors.white.withOpacity(0.02),
          ],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.person_outline, color: Colors.cyanAccent, size: 28),
              const SizedBox(width: 12),
              const Text(
                "Who Am I?",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          const Text(
            "I am a final-year B.Sc. student in Computer Science and Engineering at NITER, with a strong passion for Flutter and Dart app development. I have been actively working on mobile and web application development and enjoy building clean, responsive, and user-friendly digital experiences.",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 30),
          _buildInfoRow(Icons.email_outlined, "protiva.bose06@example.com"),
          const SizedBox(height: 15),
          _buildInfoRow(Icons.location_on_outlined, "Dhaka, Bangladesh"),
          const SizedBox(height: 15),
          _buildInfoRow(Icons.school_outlined, "NITER, CSE (Final Year)"),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.cyanAccent, size: 20),
        const SizedBox(width: 12),
        Text(
          text,
          style: const TextStyle(color: Colors.white60, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildStatsCard() {
    final stats = [
      {"value": "15+", "label": "Projects Completed"},
      {"value": "1+", "label": "Years Experience"},
      {"value": "12+", "label": "Happy Clients"},
      {"value": "24/7", "label": "Support"},
    ];

    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.05),
            Colors.white.withOpacity(0.02),
          ],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: 1.2,
        ),
        itemCount: stats.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white.withOpacity(0.02),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  stats[index]["value"]!,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.cyanAccent,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  stats[index]["label"]!,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}