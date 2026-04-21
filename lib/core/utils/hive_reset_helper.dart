// lib/utils/hive_reset_helper.dart

import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class HiveResetHelper {

  // Complete reset - Use this when getting "Not enough bytes" error
  static Future<void> hardReset() async {
    try {
      // Close Hive first
      await Hive.close();

      // Get the documents directory
      final appDocumentDir = await getApplicationDocumentsDirectory();

      // Delete the entire Hive directory
      final hiveDir = Directory('${appDocumentDir.path}/.hive');
      if (await hiveDir.exists()) {
        await hiveDir.delete(recursive: true);
        print('🗑️ Deleted Hive directory');
      }

      // Also delete any box files in the root
      final boxFiles = [
        'userBox.hive',
        'questionBox.hive',
        'executionBox.hive',
        'profileBox.hive',
        'settingsBox.hive',
        'sessionBox.hive',
        'cacheBox.hive',
      ];

      for (var fileName in boxFiles) {
        final file = File('${appDocumentDir.path}/$fileName');
        if (await file.exists()) {
          await file.delete();
          print('🗑️ Deleted $fileName');
        }
      }

      print('✅ Hive hard reset complete!');

    } catch (e) {
      print('❌ Error during hard reset: $e');
    }
  }

  // Alternative: Clear only specific box
  static Future<void> clearQuestionBox() async {
    try {
      final box = Hive.box<dynamic>('questionBox');
      await box.clear();
      print('✅ Question box cleared');
    } catch (e) {
      print('❌ Could not clear question box: $e');
    }
  }
}