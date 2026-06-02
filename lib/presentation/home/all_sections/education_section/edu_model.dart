import 'dart:ui';

class Certificate {
  final String name;
  final String imagePath;
  final String issuer;
  final String date;

  Certificate({
    required this.name,
    required this.imagePath,
    required this.issuer,
    required this.date,
  });
}

class EducationItem {
  final String id;
  final String degree;
  final String institution;
  final String duration;
  final String cgpa;
  final String imageUrl;
  final String description;
  final List<String> courses;
  final List<String> achievements;
  final List<Certificate> certificates;
  final Color color;

  EducationItem({
    required this.id,
    required this.degree,
    required this.institution,
    required this.duration,
    required this.cgpa,
    required this.imageUrl,
    required this.description,
    required this.courses,
    required this.achievements,
    required this.certificates,
    required this.color,
  });
}