// lib/core/utils/scroll_controller.dart
import 'package:flutter/material.dart';

/// Scroll Notification Handler for bottom navbar hide/show functionality
class ScrollNotificationHandler {
  static double lastOffset = 0;
  static bool isVisible = true;

  static void handleScroll(double offset, Function(bool) onVisibilityChange) {
    // Don't trigger on small scrolls (less than 10 pixels)
    if ((offset - lastOffset).abs() < 10) return;

    // 🔥 ULTRA LOGIC: Scroll UP -> Hide, Scroll DOWN -> Show
    // Scroll up (offset < lastOffset) - hide navbar
    if (offset < lastOffset && offset > 50) {
      if (isVisible) {
        isVisible = false;
        onVisibilityChange(false); // Hide
      }
    }
    // Scroll down (offset > lastOffset) - show navbar
    else if (offset > lastOffset) {
      if (!isVisible) {
        isVisible = true;
        onVisibilityChange(true); // Show
      }
    }

    lastOffset = offset;
  }

  static void reset() {
    lastOffset = 0;
    isVisible = true;
  }
}