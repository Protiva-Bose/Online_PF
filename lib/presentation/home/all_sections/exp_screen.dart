import 'dart:ui';
import 'package:flutter/material.dart';

class ExperienceCard extends StatefulWidget {
  const ExperienceCard({super.key});

  @override
  State<ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<ExperienceCard> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isHovered = false;

  final List<WorkExperience> experiences = [
    WorkExperience(
      company: "Softvence Delta",
      position: "Junior Flutter Developer",
      period: "2024 - Present",
      location: "Betopia (Remote)",
      description: "Working as a Junior Flutter Developer after successful completion of training period. Responsible for building and maintaining cross-platform mobile applications with modern UI/UX standards.",
      responsibilities: [
        "Developing scalable Flutter applications with clean architecture",
        "Implementing RESTful APIs integration using Dio and HTTP clients",
        "Working with Firebase services (Authentication, Firestore, Storage)",
        "Using Postman and Insomnia for API testing and documentation",
        "Collaborating with senior developers on database design and optimization",
        "Participating in code reviews and team meetings",
      ],
      technologies: ["Flutter", "Dart", "Firebase", "REST API", "Postman", "Insomnia", "Git"],
      achievements: [
        "Promoted from Trainee to Junior Developer based on performance",
        "Successfully delivered 3 production apps within deadlines",
        "Implemented efficient API caching reducing load time by 40%",
        "Received recognition for excellent problem-solving skills",
      ],
      color: Colors.cyanAccent,
    ),
    WorkExperience(
      company: "Softvence Delta",
      position: "Flutter Trainee",
      period: "2023 - 2024",
      location: "Betopia (Remote)",
      description: "Intensive 3-month training program focused on mobile app development. Demonstrated exceptional learning ability and technical skills, leading to early promotion.",
      responsibilities: [
        "Learned Flutter framework and Dart programming language",
        "Studied REST API integration and testing methodologies",
        "Practiced database management and data structures",
        "Completed assigned projects with high quality standards",
        "Participated in daily stand-ups and sprint planning",
      ],
      technologies: ["Flutter", "Dart", "REST API", "Postman", "Database", "Git"],
      achievements: [
        "Completed training with excellent performance rating",
        "Early promotion to Junior Developer position",
        "Received 'Best Trainee' recognition",
        "Built 5+ learning projects during training",
      ],
      color: Colors.purpleAccent,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animationController,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.2),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: _animationController,
          curve: Curves.easeOutCubic,
        )),
        child: MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: GestureDetector(
            onTap: () => _showExperienceDialog(context),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 600,
              padding: const EdgeInsets.all(32),
              transform: Matrix4.identity()
                // ignore: deprecated_member_use
                ..translate(_isHovered ? 8 : 0, _isHovered ? -8 : 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withValues(alpha: (_isHovered ? 0.08 : 0.04 )),
                    Colors.white.withValues(alpha: (_isHovered ? 0.04 : 0.02 )),
                  ],
                ),
                border: Border.all(
                  color: _isHovered
                      ? Colors.cyanAccent.withValues(alpha: (0.5 ))
                      : Colors.white.withValues(alpha: (0.08 )),
                  width: _isHovered ? 1.5 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyanAccent.withValues(alpha: (_isHovered ? 0.2 : 0 )),
                    blurRadius: _isHovered ? 30 : 0,
                    spreadRadius: _isHovered ? 2 : 0,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              Colors.cyanAccent.withValues(alpha: (0.3 )),
                              Colors.purpleAccent.withValues(alpha: (0.2 )),
                            ],
                          ),
                          border: Border.all(
                            color: Colors.cyanAccent.withValues(alpha: (0.4 )),
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.work_outline,
                          color: Colors.cyanAccent,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Work Experience",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 4),
                            ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                colors: [Color(0xFF00E5FF), Color(0xFFB388FF)],
                              ).createShader(bounds),
                              child: const Text(
                                "Softvence Delta",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.cyanAccent.withValues(alpha: (0.15 )),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.cyanAccent.withValues(alpha: (0.3 )),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.timer,
                              size: 12,
                              color: Colors.cyanAccent,
                            ),
                            const SizedBox(width: 4),
                            const Text(
                              "1+ Year",
                              style: TextStyle(
                                color: Colors.cyanAccent,
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Divider(color: Colors.white12),
                  const SizedBox(height: 20),
                  // Stats Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem(Icons.trending_up, "Trainee → Junior", "Promoted"),
                      _buildStatItem(Icons.code, "15+", "Projects"),
                      _buildStatItem(Icons.emoji_events, "40%", "Performance"),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Role and Period
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.white.withValues(alpha: (0.03 )),
                      border: Border.all(color: Colors.white.withValues(alpha: (0.05 ))),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Current Role",
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Junior Flutter Developer",
                                style: TextStyle(
                                  color: Colors.cyanAccent,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: Colors.white.withValues(alpha: (0.1 )),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                "Training Period",
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "3 Months",
                                style: TextStyle(
                                  color: Colors.purpleAccent,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 40,
                          color: Colors.white.withValues(alpha: (0.1 )),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                "Location",
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "Betopia (Remote)",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Tech Stack
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      "Flutter", "Dart", "Firebase", "REST API",
                      "Postman", "Insomnia", "Git"
                    ].map((tech) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.cyanAccent.withValues(alpha: (0.1 )),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.cyanAccent.withValues(alpha: (0.3 )),
                          ),
                        ),
                        child: Text(
                          tech,
                          style: const TextStyle(
                            color: Colors.cyanAccent,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  // CTA
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(
                        colors: [
                          Colors.cyanAccent.withValues(alpha: (0.1 )),
                          Colors.purpleAccent.withValues(alpha: (0.05 )),
                        ],
                      ),
                      border: Border.all(
                        color: Colors.cyanAccent.withValues(alpha: (0.3 )),
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Click to View Detailed Experience",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward,
                            color: Colors.cyanAccent,
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.cyanAccent, size: 24),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  void _showExperienceDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: (0.85 )),
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: _buildExperiencePopup(),
        );
      },
    );
  }

  Widget _buildExperiencePopup() {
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
              width: 700,
              constraints: const BoxConstraints(maxHeight: 700),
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
                border: Border.all(
                  color: Colors.white.withValues(alpha: (0.1 )),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: (0.5 )),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Header
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.cyanAccent.withValues(alpha: (0.2 )),
                                Colors.purpleAccent.withValues(alpha: (0.1 )),
                              ],
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white.withValues(alpha: (0.1 )),
                                ),
                                child: const Icon(
                                  Icons.work,
                                  color: Colors.cyanAccent,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Work Experience",
                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    const Text(
                                      "Softvence Delta",
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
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
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white70,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Content
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Journey Timeline
                              const Text(
                                "My Journey",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 16),
                              _buildTimelineItem(
                                "Training Period",
                                "3 Months of Excellence",
                                "Successfully completed intensive Flutter training with outstanding performance. Learned core concepts, best practices, and real-world development skills.",
                                Icons.school,
                                Colors.purpleAccent,
                              ),
                              _buildTimelineItem(
                                "Junior Developer",
                                "Promotion & Growth",
                                "Promoted to Junior Flutter Developer based on exceptional performance during training. Started working on production apps and client projects.",
                                Icons.trending_up,
                                Colors.cyanAccent,
                              ),
                              const SizedBox(height: 24),

                              // Technologies Learned
                              const Text(
                                "Technologies & Tools Mastered",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: [
                                  "Flutter", "Dart", "Firebase", "REST API",
                                  "Postman", "Insomnia", "Database", "Git",
                                  "Provider", "BLoC", "GitHub", "VS Code"
                                ].map((tech) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.cyanAccent.withValues(alpha: (0.1 )),
                                      borderRadius: BorderRadius.circular(25),
                                      border: Border.all(
                                        color: Colors.cyanAccent.withValues(alpha: (0.3 )),
                                      ),
                                    ),
                                    child: Text(
                                      tech,
                                      style: const TextStyle(
                                        color: Colors.cyanAccent,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 24),

                              // Key Achievements
                              const Text(
                                "Key Achievements",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 16),
                              ...experiences.expand((exp) => exp.achievements).map((achievement) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.emoji_events,
                                        size: 18,
                                        color: Colors.amberAccent,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          achievement,
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                              const SizedBox(height: 24),

                              // Skills Developed
                              const Text(
                                "Skills Developed",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                "• API integration using RESTful services\n"
                                    "• Firebase services (Authentication, Firestore, Storage)\n"
                                    "• API testing with Postman & Insomnia\n"
                                    "• Database design and optimization\n"
                                    "• Version control with Git\n"
                                    "• Clean architecture and state management\n"
                                    "• Performance optimization and debugging",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                  height: 1.8,
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Close Button
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    side: BorderSide(color: Colors.cyanAccent.withValues(alpha: (0.5 ))),
                                  ),
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text(
                                    "Close",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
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
          ),
        );
      },
    );
  }

  Widget _buildTimelineItem(String title, String subtitle, String description, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: (0.15 )),
              border: Border.all(color: color.withValues(alpha: (0.5 )), width: 2),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: color,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class WorkExperience {
  final String company;
  final String position;
  final String period;
  final String location;
  final String description;
  final List<String> responsibilities;
  final List<String> technologies;
  final List<String> achievements;
  final Color color;

  WorkExperience({
    required this.company,
    required this.position,
    required this.period,
    required this.location,
    required this.description,
    required this.responsibilities,
    required this.technologies,
    required this.achievements,
    required this.color,
  });
}