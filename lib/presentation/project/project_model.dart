import 'package:flutter/material.dart';

class Project {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String fullDescription;
  final String imagePath;
  final String category;
  final List<String> technologies;
  final List<String> features;
  final String githubUrl;
  final String liveUrl;
  final List<String> images;
  final List<ProjectCertificate> certificates;
  final Color color;

  Project({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.fullDescription,
    required this.imagePath,
    required this.category,
    required this.technologies,
    required this.features,
    required this.githubUrl,
    required this.liveUrl,
    required this.images,
    required this.certificates,
    required this.color,
  });
}

class ProjectCertificate {
  final String name;
  final String imagePath;
  final String issuer;
  final String date;
  final String description;

  ProjectCertificate({
    required this.name,
    required this.imagePath,
    required this.issuer,
    required this.date,
    this.description = "",
  });
}