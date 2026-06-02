// main.dart
// ULTRA MODERN ANIMATED FLUTTER WEB PORTFOLIO
// futuristic black neon UI
import 'dart:ui';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:online_portfolio/presentation/home/portfolio_home.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyPortfolio());
}

class MyPortfolio extends StatelessWidget {
  const MyPortfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Animated Portfolio",
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xff050505),
      ),
      home: const PortfolioHome(),
    );
  }
}



class ExperienceCard extends StatefulWidget {
  @override
  State<ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<ExperienceCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        width: 700,
        padding: const EdgeInsets.all(35),
        transform: Matrix4.identity()
          ..translate(0.0, hover ? -12 : 0.0)
          ..scale(hover ? 1.02 : 1.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            colors: hover
                ? [
              Colors.cyanAccent.withOpacity(.18),
              Colors.purpleAccent.withOpacity(.18),
            ]
                : [
              Colors.white.withOpacity(.05),
              Colors.white.withOpacity(.02),
            ],
          ),
          border: Border.all(
            color: hover
                ? Colors.cyanAccent
                : Colors.white12,
            width: 1.5,
          ),
          boxShadow: hover
              ? [
            BoxShadow(
              color: Colors.cyanAccent.withOpacity(.25),
              blurRadius: 35,
              spreadRadius: 2,
            ),
          ]
              : [],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [
                    Colors.cyanAccent,
                    Colors.purpleAccent,
                  ],
                ),
                boxShadow: hover
                    ? [
                  BoxShadow(
                    color: Colors.cyanAccent.withOpacity(.5),
                    blurRadius: 25,
                  ),
                ]
                    : [],
              ),
              child: const Icon(
                Icons.work_outline_rounded,
                color: Colors.black,
                size: 40,
              ),
            ),

            const SizedBox(width: 30),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Flutter Developer",
                    style: TextStyle(
                      color: Colors.cyanAccent,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: const [
                      Icon(
                        Icons.calendar_month,
                        color: Colors.white54,
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "1 Year Professional Experience",
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Worked on Flutter and Dart application development with focus on responsive UI, clean architecture, API integration, and modern user experience. Experienced in developing scalable mobile and web applications while continuously improving performance and design quality.",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                      height: 1.8,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    children: [
                      techTag("Flutter"),
                      techTag("Dart"),
                      techTag("REST API"),
                      techTag("Project Structure"),
                      techTag("Dataset Handle"),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget techTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.white.withOpacity(.05),
        border: Border.all(
          color: Colors.white12,
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 14,
        ),
      ),
    );
  }
}
class HoverCard extends StatefulWidget {
  final String text;

  const HoverCard({
    super.key,
    required this.text,
  });

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(
          horizontal: 35,
          vertical: 25,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: hover
              ? Colors.purpleAccent.withOpacity(.2)
              : Colors.white.withOpacity(.05),
          border: Border.all(
            color: hover
                ? Colors.cyanAccent
                : Colors.white24,
          ),
          boxShadow: hover
              ? [
            BoxShadow(
              color: Colors.cyanAccent.withOpacity(.4),
              blurRadius: 20,
            ),
          ]
              : [],
        ),
        child: Text(
          widget.text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
      ),
    );
  }
}

class ProjectCard extends StatefulWidget {
  final String title;
  final String desc;

  const ProjectCard({
    super.key,
    required this.title,
    required this.desc,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        width: 320,
        padding: const EdgeInsets.all(30),
        transform: Matrix4.identity()
          ..translate(0.0, hover ? -10 : 0.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            colors: hover
                ? [
              Colors.cyanAccent.withOpacity(.2),
              Colors.purpleAccent.withOpacity(.2),
            ]
                : [
              Colors.white.withOpacity(.05),
              Colors.white.withOpacity(.03),
            ],
          ),
          border: Border.all(
            color: hover
                ? Colors.cyanAccent
                : Colors.white10,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(
                color: Colors.cyanAccent,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              widget.desc,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 17,
                height: 1.8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class ParticlePainter extends CustomPainter {
  final double value;

  ParticlePainter(this.value);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.white12
      ..strokeWidth = 2;

    for (int i = 0; i < 80; i++) {
      double x = (i * 97.0 + value * 500) % size.width;
      double y = (i * 53.0 + value * 800) % size.height;

      canvas.drawCircle(
        Offset(x, y),
        2 + (i % 3).toDouble(),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}