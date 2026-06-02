import 'package:flutter/material.dart';
import 'edu_model.dart';

class EducationData {
  static List<EducationItem> getEducationList() {
    return [
      EducationItem(
        id: "bsc",
        degree: "Bachelor of Science in Computer Science & Engineering",
        institution: "NITER (National Institute of Textile Engineering & Research)",
        duration: "2022 - 2025",
        cgpa: "3.67",
        imageUrl: "assets/images/school.png",
        description: "Final year student specializing in mobile app development, software engineering, and artificial intelligence. Currently working on multiple Flutter projects and research in mobile technologies.",
        courses: [
          "Data Structures & Algorithms",
          "Object-Oriented Programming",
          "Database Management Systems",
          "Software Engineering",
          "Machine Learning",
          "Artificial Intelligence",
          "Software Testing",
          "Computer Networks and Security"
        ],
        achievements: [
          "Soccer Robot Assembling & Programming Workshop",
          "Best Project Award - Mobile App Development",
          "Scholarship for Academic Excellence",
        ],
        certificates: [
          Certificate(
            name: "Bachelor's Degree Certificate",
            imagePath: "assets/images/Soccer Robot Assembling & Programming Workshop.jpg.png",
            issuer: "NITER",
            date: "Expected 2025",
          ),
        ],
        color: Colors.cyanAccent,
      ),
      EducationItem(
        id: "hsc",
        degree: "Higher Secondary Certificate (HSC)",
        institution: "St. Francis Xavier's Girl's School & College",
        duration: "2018 - 2020",
        cgpa: "5.00",
        imageUrl: "assets/images/school.png",
        description: "Science group with major in Physics, Chemistry, Biology and Mathematics. Completed with outstanding academic performance and active participation in extracurricular activities.",
        courses: [
          "Physics",
          "Chemistry",
          "Mathematics",
          "Biology",
          "English",
          "ICT",
          "Bangla"
        ],
        achievements: [
          "School Merit Scholarship",
          "Science Fair Winner",
          "Best Student Award",
        ],
        certificates: [
          Certificate(
            name: "HSC Certificate",
            imagePath: "assets/images/Soccer Robot Assembling & Programming Workshop.jpg.png",
            issuer: "Dhaka Education Board",
            date: "2021",
          ),
          Certificate(
            name: "Merit Scholarship Certificate",
            imagePath: "assets/images/Soccer Robot Assembling & Programming Workshop.jpg.png",
            issuer: "College Authority",
            date: "2021",
          ),
        ],
        color: Colors.purpleAccent,
      ),
      EducationItem(
        id: "ssc",
        degree: "Secondary School Certificate (SSC)",
        institution: "Bangladesh Bank Adarsha High School",
        duration: "2009 - 2018",
        cgpa: "5.00",
        imageUrl: "assets/images/school.png",
        description: "Science group with outstanding academic performance. Achieved Golden GPA 5.00 with distinction in all subjects.",
        courses: [
          "General Mathematics",
          "Higher Mathematics",
          "Physics",
          "Chemistry",
          "Biology",
          "Bangla",
          "English",
        ],
        achievements: [
          "Talent Pool Scholarship",
          "Board Merit Position",
          "Perfect Attendance Award",
        ],
        certificates: [
          Certificate(
            name: "SSC Certificate",
            imagePath: "assets/images/Soccer Robot Assembling & Programming Workshop.jpg.png",
            issuer: "Dhaka Education Board",
            date: "2019",
          ),
          Certificate(
            name: "Talent Pool Scholarship Certificate",
            imagePath: "assets/images/Soccer Robot Assembling & Programming Workshop.jpg.png",
            issuer: "Government of Bangladesh",
            date: "2019",
          ),
        ],
        color: Colors.orangeAccent,
      ),
    ];
  }
}