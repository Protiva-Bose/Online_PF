import 'package:flutter/material.dart';
import '../input_data_home_screen/input_data.dart';
import 'section_title.dart';

class ProjectsSection extends StatelessWidget {
  final GlobalKey projectsKey;
  final double scrollProgress;

  const ProjectsSection({
    super.key,
    required this.projectsKey,
    required this.scrollProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: projectsKey,
      child: Column(
        children: [
          SectionTitle(
            title: "FEATURED PROJECTS",
            scrollProgress: scrollProgress,
          ),
          const SizedBox(height: 50),
          _buildProjectsGrid(),
        ],
      ),
    );
  }

  Widget _buildProjectsGrid() {
    final projects = HomeData.getProjects();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 30,
          mainAxisSpacing: 30,
          childAspectRatio: 0.9,
        ),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          return _buildProjectCard(projects[index]);
        },
      ),
    );
  }

  Widget _buildProjectCard(Map<String, dynamic> project) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: StatefulBuilder(
        builder: (context, setState) {
          bool isHovered = false;

          return GestureDetector(
            onTap: () {},
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              transform: Matrix4.identity()..translate(isHovered ? 0 : 0, isHovered ? -10 : 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withOpacity(isHovered ? 0.08 : 0.05),
                    Colors.white.withOpacity(isHovered ? 0.04 : 0.02),
                  ],
                ),
                border: Border.all(
                  color: isHovered ? Colors.cyanAccent.withOpacity(0.5) : Colors.white.withOpacity(0.08),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                      gradient: LinearGradient(
                        colors: [Colors.cyanAccent.withOpacity(0.2), Colors.purpleAccent.withOpacity(0.1)],
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.code,
                        size: 60,
                        color: Colors.cyanAccent.withOpacity(0.5),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: SizedBox(
                      height: 120,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            project["title"],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            project["desc"],
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Wrap(
                            spacing: 8,
                            children: (project["tech"] as List<String>).map((tech) {
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.cyanAccent.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  tech,
                                  style: const TextStyle(
                                    color: Colors.cyanAccent,
                                    fontSize: 11,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}