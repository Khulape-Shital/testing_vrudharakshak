import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final String userName;

  const HomeScreen({Key? key, required this.userName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardColor = const Color(0xFFF3F2FC);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting Header
              Row(
                children: [
                  const CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage('assets/avatar.png'), // your avatar
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '👋 Hi $userName',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF4A148C),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Menu Cards
              _buildMenuCard(
                context,
                title: 'Medical History',
                iconPath: 'assets/medical.png',
                onTap: () {
                  Navigator.pushNamed(context, '/medical-history');
                },
              ),
              _buildMenuCard(
                context,
                title: 'Daily Reminder',
                iconPath: 'assets/reminder.png',
                onTap: () {
                  Navigator.pushNamed(context, '/daily-reminder');
                },
              ),
              _buildMenuCard(
                context,
                title: 'Health Monitoring',
                iconPath: 'assets/health.png',
                onTap: () {
                  Navigator.pushNamed(context, '/health-monitoring');
                },
              ),
              _buildMenuCard(
                context,
                title: 'Family and Caregiver',
                iconPath: 'assets/family.png',
                onTap: () {
                  Navigator.pushNamed(context, '/family-caregiver');
                },
              ),
              _buildMenuCard(
                context,
                title: 'Exercise Encouragement',
                iconPath: 'assets/exercise.png',
                onTap: () {
                  Navigator.pushNamed(context, '/exercise');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, {
    required String title,
    required String iconPath,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        color: const Color(0xFFF3F2FC),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF4A148C),
                  ),
                ),
              ),
              Image.asset(
                iconPath,
                width: 50,
                height: 50,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
