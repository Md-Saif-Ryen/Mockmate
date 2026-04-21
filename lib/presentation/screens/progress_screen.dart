// lib/presentation/screens/progress_screen.dart
import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Progress"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        // 🔥 Remove controller - PrimaryScrollController will handle it
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 100),
              Icon(
                Icons.bar_chart,
                size: 80,
                color: theme.colorScheme.primary.withOpacity(0.5),
              ),
              const SizedBox(height: 16),
              const Text(
                "Progress Screen",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Coming Soon!",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 100),
              // Add some progress stats for scrolling
              ...List.generate(8, (index) =>
                  Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: Icon(Icons.trending_up, color: Colors.green),
                      title: Text("Interview ${index + 1}"),
                      subtitle: Text("Score: ${75 + index}%"),
                      trailing: Text("Week ${index + 1}"),
                    ),
                  )
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}