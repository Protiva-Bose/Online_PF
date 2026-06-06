import 'package:flutter/material.dart';
import 'package:online_portfolio/utils/responsive.dart';
import '../input_data_home_screen/input_data.dart';
import 'section_title.dart';

class SkillsSection extends StatelessWidget {
  final GlobalKey skillsKey;
  final double scrollProgress;

  const SkillsSection({
    super.key,
    required this.skillsKey,
    required this.scrollProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: skillsKey,
      child: Column(
        children: [
          SectionTitle(
            title: "TECHNICAL SKILLS",
            scrollProgress: scrollProgress,
          ),
          const SizedBox(height: 50),
          _buildSkillsGrid(context),
        ],
      ),
    );
  }

  Widget _buildSkillsGrid(BuildContext context) {
    final skills = HomeData.getSkills();
    final crossAxisCount = Responsive.getGridCrossAxisCount(context);

    return Padding(
      padding: Responsive.getPadding(context),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 30,
          mainAxisSpacing: 30,
          childAspectRatio: 1.5,
        ),
        itemCount: skills.length,
        itemBuilder: (context, index) {
          return _buildSkillCard(skills[index]);
        },
      ),
    );
  }

  Widget _buildSkillCard(Map<String, dynamic> skill) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Colors.white.withValues(alpha: (0.05 )),
            Colors.white.withValues(alpha: (0.02 )),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: (0.08 ))),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            skill["name"],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 15),
          LinearProgressIndicator(
            value: skill["level"],
            backgroundColor: Colors.white.withValues(alpha: (0.1 )),
            valueColor: AlwaysStoppedAnimation<Color>(skill["color"]),
            borderRadius: BorderRadius.circular(10),
            minHeight: 6,
          ),
          const SizedBox(height: 8),
          Text(
            "${(skill["level"] * 100).toInt()}%",
            style: TextStyle(
              color: skill["color"].withValues(alpha: (0.8 )),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
