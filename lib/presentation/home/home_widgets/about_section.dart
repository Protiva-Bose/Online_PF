import 'package:flutter/material.dart';
import 'package:online_portfolio/utils/responsive.dart';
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
    final isMobile = Responsive.isMobile(context);
    return Container(
      key: aboutKey,
      padding: Responsive.getPadding(context),
      child: Column(
        children: [
          SectionTitle(
            title: "ABOUT ME",
            scrollProgress: scrollProgress,
          ),
          SizedBox(height: 50),
          isMobile
              ? Column(
                  children: [
                    _buildAboutCard(),
                    SizedBox(height: 30),
                    _buildStatsCard(context),
                  ],
                )
              : Row(
                  children: [
                    Expanded(child: _buildAboutCard()),
                    SizedBox(width: 50),
                    Expanded(child: _buildStatsCard(context)),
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
            Colors.white.withValues(alpha: (0.05 )),
            Colors.white.withValues(alpha: (0.02 )),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: (0.08 ))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.person_outline, color: Colors.cyanAccent, size: 28),
              // const SizedBox(width: 12),
              Text(
                "Who Am I?",
                  style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
           SizedBox(height: 25),
           Text(
            "I am a final-year B.Sc. student in Computer Science and Engineering at NITER, with a strong passion for Flutter and Dart app development. I have been actively working on mobile and web application development and enjoy building clean, responsive, and user-friendly digital experiences.",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
              height: 1.6,
            ),
          ),
           SizedBox(height: 30),
          _buildInfoRow(Icons.email_outlined, "protiva.bose06@example.com"),
           SizedBox(height: 15),
          _buildInfoRow(Icons.location_on_outlined, "Dhaka, Bangladesh"),
           SizedBox(height: 15),
          _buildInfoRow(Icons.school_outlined, "NITER, CSE (Final Year)"),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.cyanAccent, size: 20),
        // const SizedBox(width: 12),
        Text(
          text,
          style: const TextStyle(color: Colors.white60, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildStatsCard(BuildContext context) {
    final stats = [
      {"value": "15+", "label": "Projects Completed"},
      {"value": "1+", "label": "Years Experience"},
      {"value": "12+", "label": "Happy Clients"},
      {"value": "24/7", "label": "Support"},
    ];

    final crossAxisCount = Responsive.getGridCrossAxisCount(context);

    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: (0.05 )),
            Colors.white.withValues(alpha: (0.02 )),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: (0.08 ))),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: 1.2,
        ),
        itemCount: stats.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white.withValues(alpha: (0.02 )),
              border: Border.all(color: Colors.white.withValues(alpha: (0.05 ))),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  stats[index]["value"]!,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.cyanAccent,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  stats[index]["label"]!,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                )
              ],
            ),
          );
        },
      ),
    );
  }
}