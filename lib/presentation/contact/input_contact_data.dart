import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'contact_model.dart';

class ContactData {
  static List<ContactMethod> getContactMethods() {
    return [
      ContactMethod(
        icon: Icons.email_rounded,
        title: "Email me at",
        value: "protiva.bose06@gmail.com",
        subtitle: "Send me an email anytime",
        color: Colors.cyanAccent,
        action: () async {
          final uri = Uri.parse("mailto:protiva.bose06@gmail.com?subject=Portfolio%20Contact");
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          }
        },
      ),
      ContactMethod(
        icon: Icons.link,
        title: "Connect on",
        value: "LinkedIn",
        subtitle: "View my professional profile",
        color: Colors.blueAccent,
        action: () async {
          final uri = Uri.parse("https://www.linkedin.com/in/protiva06");
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
      ),
      ContactMethod(
        icon: Icons.code,
        title: "Follow on",
        value: "GitHub",
        subtitle: "Check out my code",
        color: Colors.white,
        action: () async {
          final uri = Uri.parse("https://github.com/protiva06");
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
      ),
      ContactMethod(
        icon: Icons.phone,
        title: "Call me at",
        value: "+880 1732467312",
        subtitle: "Available 9 AM - 6 PM",
        color: Colors.greenAccent,
        action: () async {
          final uri = Uri.parse("tel:+8801732467312");
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          }
        },
      ),
      ContactMethod(
        icon: Icons.location_on,
        title: "Based in",
        value: "Dhaka, Bangladesh",
        subtitle: "Available for remote work worldwide",
        color: Colors.orangeAccent,
        action: () async {
          final uri = Uri.parse("https://maps.google.com/?q=Dhaka,Bangladesh");
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
      ),
      ContactMethod(
        icon: Icons.calendar_today,
        title: "Schedule a",
        value: "Meeting",
        subtitle: "Book a time to chat",
        color: Colors.purpleAccent,
        action: () async {
          final uri = Uri.parse("https://calendly.com/protiva06");
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
      ),
    ];
  }

  static String getContactIntro() {
    return "Let's build something modern, fast and beautiful together. "
        "I'm always excited to collaborate on innovative projects and bring ideas to life.";
  }

  static String getFooterText() {
    return "© 2026 Protiva Bose • Flutter Developer";
  }
}