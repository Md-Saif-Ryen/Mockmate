// lib/presentation/screens/history_screen.dart
import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("History"),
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
                Icons.history,
                size: 80,
                color: theme.colorScheme.primary.withOpacity(0.5),
              ),
              const SizedBox(height: 16),
              const Text(
                "History Screen",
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
              // Add more content for scrolling demo
              ...List.generate(10, (index) =>
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Previous interview ${index + 1}"),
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