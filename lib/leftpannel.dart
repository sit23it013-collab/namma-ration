/* ---------------- LEFT GREEN PANEL ---------------- */

import 'package:flutter/material.dart';

class LeftPanel extends StatelessWidget {
  const LeftPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      color: const Color(0xFF7CD35C),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Icon(Icons.local_grocery_store, size: 64, color: Colors.white),
          SizedBox(height: 20),
          Text(
            "Namma Ration",
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Digital Public Distribution System for transparent,\n"
            "efficient ration management",
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
          SizedBox(height: 40),
          FeatureItem(
            icon: Icons.people,
            title: "Beneficiary Management",
            subtitle: "Track quota and eligibility in real time",
          ),
          FeatureItem(
            icon: Icons.confirmation_number,
            title: "Digital Tokens",
            subtitle: "Book slots and reduce waiting time",
          ),
          FeatureItem(
            icon: Icons.location_on,
            title: "Shop Locator",
            subtitle: "Find nearby ration shops easily",
          ),
          FeatureItem(
            icon: Icons.lock,
            title: "Secure & Accessible",
            subtitle: "Multi-language support with security",
          ),
        ],
      ),
    );
  }
}

class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(subtitle, style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ],
      ),
    );
  }
}
