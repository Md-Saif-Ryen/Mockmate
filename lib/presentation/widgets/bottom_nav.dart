// lib/presentation/widgets/navbar.dart
import 'package:flutter/material.dart';
import 'package:mockmate/presentation/screens/history_screen.dart';
import 'package:mockmate/presentation/screens/interview_screen.dart';
import 'package:mockmate/presentation/screens/profile_screen.dart';
import 'package:mockmate/presentation/screens/progress_screen.dart';
import 'package:mockmate/core/utils/scroll_controller.dart';
import '../screens/home_screen.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;

  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  // Track visibility state
  bool _isNavBarVisible = true;

  final List<Widget> screens = [
    const HomeScreen(),
    const InterviewScreen(),
    const ProgressScreen(),
    const HistoryScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();

    // Initialize animation controller for smooth hide/show
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    // 🔥 CRITICAL: Ensure navbar is visible by default
    _isNavBarVisible = true;
    _animationController.forward(); // Show navbar immediately

    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,      // Visible position
      end: const Offset(0, 1), // Hidden position (slid down)
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  /// Toggle navbar visibility with animation
  void _toggleNavBar(bool visible) {
    if (_isNavBarVisible == visible) return;

    setState(() {
      _isNavBarVisible = visible;
      if (visible) {
        // Show navbar - animate to Offset.zero
        _animationController.forward();
      } else {
        // Hide navbar - animate to Offset(0, 1)
        _animationController.reverse();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Builder(
        builder: (context) {
          // Return Stack with NotificationListener to detect scroll
          return Stack(
            children: [
              /// Main content with NotificationListener for scroll detection
              NotificationListener<ScrollNotification>(
                onNotification: (ScrollNotification notification) {
                  // Check if this is a scroll notification
                  if (notification is ScrollUpdateNotification) {
                    final metrics = notification.metrics;
                    final offset = metrics.pixels;

                    // Use our utility function
                    ScrollNotificationHandler.handleScroll(offset, (isVisible) {
                      if (mounted) {
                        _toggleNavBar(isVisible);
                      }
                    });
                  }
                  return false;
                },
                child: IndexedStack(
                  index: currentIndex,
                  children: screens,
                ),
              ),

              /// Animated Bottom Navigation Bar
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: 20, // Gap from bottom
                      left: 16,
                      right: 16,
                    ),
                    child: _buildNavBar(),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// Custom Navigation Bar Design
  Widget _buildNavBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home_outlined, Icons.home, "Home", 0),
          _navItem(Icons.play_circle_outline, Icons.play_circle, "Practice", 1),
          _navItem(Icons.bar_chart_outlined, Icons.bar_chart, "Progress", 2),
          _navItem(Icons.history_outlined, Icons.history, "History", 3),
          _navItem(Icons.person_outline, Icons.person, "Profile", 4),
        ],
      ),
    );
  }

  /// Individual Navigation Item
  Widget _navItem(IconData outlineIcon, IconData filledIcon, String label, int index) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          currentIndex = index;
        });
        // Reset scroll state when switching tabs
        ScrollNotificationHandler.reset();
        // Show navbar when switching tabs
        if (!_isNavBarVisible) {
          _toggleNavBar(true);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? filledIcon : outlineIcon,
              color: isSelected ? Colors.blue : Colors.grey,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: isSelected ? Colors.blue : Colors.grey,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}