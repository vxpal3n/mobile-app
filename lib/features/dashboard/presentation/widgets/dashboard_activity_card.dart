import 'package:flutter/material.dart';

class DashboardActivityCard extends StatelessWidget {

  final String title;
  final String subtitle;
  final IconData icon;

  const DashboardActivityCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),

        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),

          child: Icon(icon, color: Theme.of(context).primaryColor),
        ),

        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),

        subtitle: Text(subtitle),

        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      ),
    );
  }
}