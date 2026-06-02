import 'exp_model.dart';

class ExperienceData {
  static List<Experience> getExperiences() {
    return [
      Experience(
        title: "Flutter Development",
        role: "Senior Mobile App Developer",
        duration: "2024 - Present",
        description:
        "Leading mobile app development with clean architecture, advanced animations, and robust REST API integration. Implemented state management solutions using BLoC and Riverpod, achieving 40% performance improvement. Collaborated with cross-functional teams to deliver high-quality applications on time.",
        image: "assets/images/flutter.png",
        url: "https://flutter.dev",
        technologies: ["Flutter", "Dart", "Firebase", "REST API", "BLoC"],
        achievements: [
          "Led development of 5+ production apps",
          "40% performance improvement through optimization",
          "Mentored 3 junior developers",
          "Implemented CI/CD pipelines"
        ],
      ),
      Experience(
        title: "Freelance Projects",
        role: "Lead UI/Software Developer",
        duration: "2023 - 2024",
        description:
        "Successfully delivered 15+ cross-platform mobile applications for international clients. Specialized in modern UI/UX design, smooth animations, and responsive layouts achieving 4.8+ client ratings.",
        image: "assets/images/freelance.png",
        url: "https://upwork.com",
        technologies: ["UI/UX", "Flutter", "Node.js", "MongoDB", "Figma"],
        achievements: [
          "15+ successful project deliveries",
          "4.8/5 average client rating",
          "20% revenue growth through repeat clients",
          "Awarded 'Top Rated' freelancer status"
        ],
      ),
    ];
  }

  static String getHeaderSubtitle() {
    return "A showcase of my professional journey and notable achievements";
  }
}