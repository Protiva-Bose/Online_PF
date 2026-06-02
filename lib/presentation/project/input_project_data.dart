import 'package:flutter/material.dart';
import 'package:online_portfolio/presentation/project/project_model.dart';

class ProjectData {
  static List<Project> getProjects() {
    return [
      Project(
        id: "hydro_sense",
        title: "Hydro Sense",
        subtitle: "Smart Water Quality Monitoring System",
        description: "Hydro Sense is a comprehensive mobile application that monitors water quality in real-time with instant feedback and predictive alerts.",
        fullDescription: "This innovative app uses IoT sensors to collect water quality data and provides real-time monitoring through an intuitive interface. Features include real-time water quality monitoring with instant alerts, historical data visualization with interactive charts, predictive analytics for potential contamination, multi-parameter analysis (pH, temperature, turbidity, TDS), user-friendly dashboard with customizable widgets, offline data synchronization, and export reports in multiple formats.\n\nBuilt with Flutter and Firebase, this app serves over 1,000+ daily active users including environmental agencies and research institutions.",
        imagePath: "assets/images/hydro_sense.jpg",
        category: "Mobile App",
        technologies: ["Flutter", "Dart", "Firebase", "REST API", "BLoC", "IoT"],
        features: [
          "Real-time water quality monitoring",
          "Interactive data visualization charts",
          "Push notifications for alerts",
          "Historical data tracking",
          "User authentication system",
          "Offline data synchronization",
          "PDF report generation",
          "Multi-language support",
        ],
        githubUrl: "https://github.com/Protiva-Bose/Food-Delivery",
        liveUrl: "https://github.com/Protiva-Bose/Food-Delivery",
        images: [
          "assets/images/a.jpg",
          "assets/images/Soccer Robot Assembling & Programming Workshop.jpg.png",
          "assets/images/Soccer Robot Assembling & Programming Workshop.jpg.png",
        ],
        certificates: [
          ProjectCertificate(
            name: "Best Innovation Award",
            imagePath: "assets/images/Soccer Robot Assembling & Programming Workshop.jpg.png",
            issuer: "Tech Innovation Summit 2024",
            date: "March 2024",
            description: "Awarded for innovative approach to water quality monitoring",
          ),
          ProjectCertificate(
            name: "Environmental Impact Award",
            imagePath: "assets/images/Soccer Robot Assembling & Programming Workshop.jpg.png",
            issuer: "Green Tech Foundation",
            date: "June 2024",
            description: "Recognition for positive environmental impact",
          ),
        ],
        color: Colors.cyanAccent,
      ),
      Project(
        id: "last_hope",
        title: "Last Hope",
        subtitle: "Animated Analytics Dashboard",
        description: "A powerful analytics dashboard with beautiful animations and real-time data visualization for business intelligence.",
        fullDescription: "Last Hope is an enterprise-grade analytics dashboard that transforms complex data into actionable insights. Key features include real-time data streaming and visualization, customizable dashboard with drag-drop widgets, advanced filtering and sorting capabilities, predictive analytics using machine learning, export data in CSV, PDF, and Excel formats, user role management and permissions, automated report scheduling, and responsive design for all devices.\n\nTrusted by 500+ businesses for their data analytics needs.",
        imagePath: "assets/images/last_hope.jpg",
        category: "Web App",
        technologies: ["Flutter Web", "Chart.js", "Node.js", "MongoDB", "Express", "ML"],
        features: [
          "Real-time data visualization",
          "Customizable dashboard widgets",
          "Export reports in multiple formats",
          "User role management",
          "Data filtering and sorting",
          "Automated report scheduling",
          "Predictive analytics",
          "Dark/Light theme support",
        ],
        githubUrl: "https://github.com/Protiva-Bose/Food-Delivery",
        liveUrl: "https://github.com/Protiva-Bose/Food-Delivery",
        images: [
          "assets/images/a.jpg",
          "assets/images/a.jpg",
          "assets/images/a.jpg",
        ],
        certificates: [
          ProjectCertificate(
            name: "Best Dashboard Design",
            imagePath: "assets/images/certificate_dashboard.jpg",
            issuer: "Web Development Awards 2024",
            date: "August 2024",
            description: "Awarded for outstanding dashboard design and UX",
          ),
        ],
        color: Colors.purpleAccent,
      ),
      Project(
        id: "last_hope_med",
        title: "Last Hope Med",
        subtitle: "Healthcare Management Platform",
        description: "A comprehensive healthcare platform connecting patients with doctors, appointment scheduling, and medical records management.",
        fullDescription: "Last Hope Med revolutionizes healthcare management with cutting-edge features including video consultations with doctors via WebRTC, online appointment booking with calendar integration, digital prescription management system, lab test integration with result tracking, complete medical history management, secure payment gateway integration, AI-powered symptom checker, and multi-language with multi-currency support.\n\nTrusted by 50+ healthcare providers and 10,000+ patients.",
        imagePath: "assets/images/last_hope_med.jpg",
        category: "Healthcare App",
        technologies: ["Flutter", "Firebase", "WebRTC", "Stripe", "Figma", "Node.js"],
        features: [
          "Video consultation with doctors",
          "Online appointment booking",
          "Digital prescription management",
          "Lab test integration",
          "Medical history tracking",
          "Secure payment gateway",
          "AI symptom checker",
          "Emergency contact system",
        ],
        githubUrl: "https://github.com/Protiva-Bose/Food-Delivery",
        liveUrl: "https://github.com/Protiva-Bose/Food-Delivery",
        images: [
          "assets/images/a.jpg",
          "assets/images/a.jpg",
          "assets/images/a.jpg",
        ],
        certificates: [
          ProjectCertificate(
            name: "Healthcare Innovation Award",
            imagePath: "assets/images/certificate_healthcare.jpg",
            issuer: "HealthTech Summit 2024",
            date: "October 2024",
            description: "Recognition for innovative healthcare solutions",
          ),
          ProjectCertificate(
            name: "Best UI/UX Design",
            imagePath: "assets/images/certificate_uiux.jpg",
            issuer: "Design Awards 2024",
            date: "November 2024",
            description: "Awarded for exceptional user experience design",
          ),
        ],
        color: Colors.orangeAccent,
      ),
    ];
  }
}