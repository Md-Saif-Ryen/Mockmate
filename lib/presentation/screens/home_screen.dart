// lib/presentation/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          // 🔥 No controller specified - it will use PrimaryScrollController
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
              const SizedBox(height: 20),
              _buildMainCard(theme).animate().fadeIn(delay: 200.ms).scale(),
              const SizedBox(height: 25),
              _buildStatsSection(theme).animate().fadeIn(delay: 300.ms),
              const SizedBox(height: 25),
              _buildQuickActions(theme).animate().fadeIn(delay: 400.ms),
              const SizedBox(height: 25),
              _buildTipsCard(theme).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
              const SizedBox(height: 30),
              // Multiple buttons for scrolling
              ...List.generate(10, (index) =>
                  _buildStartButton(theme).animate().fadeIn(delay: (600 + index * 100).ms).scale()
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("MockMate", style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text("Practice your interview daily 🚀", style: theme.textTheme.bodyMedium),
          ],
        ),
        CircleAvatar(
          radius: 22,
          backgroundColor: Colors.blue.withOpacity(0.1),
          child: const Icon(Icons.person, color: Colors.blue),
        ),
      ],
    );
  }

  Widget _buildMainCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF4A90E2), Color(0xFF6A5AE0)]),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(blurRadius: 12, color: Colors.black.withOpacity(0.15))],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Today's Goal 🎯", style: TextStyle(color: Colors.white70)),
          SizedBox(height: 8),
          Text("Complete 1 Mock Interview", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text("Stay consistent to improve your confidence", style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _buildStatsSection(ThemeData theme) {
    return Row(children: [
      _statCard("12", "Interviews", Colors.blue, theme),
      _statCard("78%", "Avg Score", Colors.green, theme),
      _statCard("3", "Weak Areas", Colors.orange, theme),
    ]);
  }

  Widget _statCard(String value, String label, Color color, ThemeData theme) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(16)),
        child: Column(children: [
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(label),
        ]),
      ),
    );
  }

  Widget _buildQuickActions(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Quick Actions", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        Row(children: [
          _actionCard(Icons.play_arrow, "Practice", Colors.blue, theme),
          _actionCard(Icons.bar_chart, "Progress", Colors.green, theme),
          _actionCard(Icons.history, "History", Colors.orange, theme),
        ]),
      ],
    );
  }

  Widget _actionCard(IconData icon, String title, Color color, ThemeData theme) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(16)),
        child: Column(children: [
          Icon(icon, color: color),
          const SizedBox(height: 8),
          Text(title),
        ]),
      ),
    );
  }

  Widget _buildTipsCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(18)),
      child: const Row(children: [
        Icon(Icons.lightbulb, color: Colors.yellow),
        SizedBox(width: 10),
        Expanded(child: Text("Tip: Always explain your answer with an example to score higher.", style: TextStyle(color: Colors.white))),
      ]),
    );
  }

  Widget _buildStartButton(ThemeData theme) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
        child: const Text("Start Interview 🚀", style: TextStyle(fontSize: 16)),
      ),
    );
  }
}