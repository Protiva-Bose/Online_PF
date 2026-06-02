class Experience {
  final String title;
  final String role;
  final String duration;
  final String description;
  final String image;
  final String url;
  final List<String> technologies;
  final List<String> achievements;

  Experience({
    required this.title,
    required this.role,
    required this.duration,
    required this.description,
    required this.image,
    required this.url,
    required this.technologies,
    this.achievements = const [],
  });
}
