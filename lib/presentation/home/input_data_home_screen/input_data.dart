import 'package:flutter/material.dart';

class HomeData {
  static List<Map<String, dynamic>> getSkills() {
    return [
      {"name": "Flutter", "level": 0.9, "color": Colors.cyanAccent},
      {"name": "Dart", "level": 0.85, "color": Colors.blueAccent},
      {"name": "REST API", "level": 0.85, "color": Colors.greenAccent},
      {"name": "Firebase", "level": 0.8, "color": Colors.orangeAccent},
      {"name": "ML/AI", "level": 0.85, "color": Colors.purpleAccent},
      {"name": "Git", "level": 0.8, "color": Colors.redAccent},
    ];
  }

  static List<Map<String, dynamic>> getProjects() {
    return [
      {
        "title": "Hydro Sense",
        "desc": "Smart water quality monitoring system with real-time alerts.",
        "tech": ["Flutter", "Firebase", "IoT"],
        "image": "assets/images/project1.jpg",
      },
      {
        "title": "Last Hope",
        "desc": "Animated analytics dashboard with beautiful visualizations.",
        "tech": ["Flutter Web", "Chart.js", "Node.js"],
        "image": "assets/images/project2.jpg",
      },
      {
        "title": "Last Hope Med",
        "desc": "Healthcare platform with video consultations and prescriptions.",
        "tech": ["Flutter", "WebRTC", "Firebase"],
        "image": "assets/images/project3.jpg",
      },
    ];
  }
}