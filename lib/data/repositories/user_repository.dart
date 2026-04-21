// user_repository.dart
import 'package:hive/hive.dart';
import '../models/user_model.dart';

class UserRepository {
  final Box<UserModel> box;

  UserRepository(this.box);

  /// Get all users
  List<UserModel> getAllUsers() {
    return box.values.toList();
  }

  /// Get active user
  UserModel? getActiveUser() {
    try {
      return box.values.firstWhere((u) => u.isActive);
    } catch (_) {
      return null;
    }
  }

  /// Set active user
  Future<void> setActiveUser(String id) async {
    /// Make all users inactive
    for (var user in box.values) {
      if (user.isActive) {
        user.isActive = false;
        await user.save();
      }
    }

    /// Make target user active
    final selectedUser = box.get(id);
    if (selectedUser != null) {
      selectedUser.isActive = true;
      selectedUser.updatedAt = DateTime.now();
      await selectedUser.save();
    }
  }

  /// Get latest user
  UserModel? getCurrentUser() {
    if (box.isEmpty) return null;
    return box.values.last;
  }

  /// Save user (max 3 users)
  Future<void> saveUser(UserModel user) async {
    /// Limit to 3 users
    if (box.length >= 3) {
      final firstKey = box.keys.first;
      await box.delete(firstKey);
    }

    /// Make all users inactive
    for (var u in box.values) {
      u.isActive = false;
      await u.save();
    }

    /// Set new user active
    user.isActive = true;

    /// Save user
    await box.put(user.id, user);
  }

  /// Update user
  Future<void> updateUser(UserModel user) async {
    await box.put(user.id, user);
  }

  /// Delete user
  Future<void> deleteUser(String id) async {
    await box.delete(id);
  }

  /// Clear all
  Future<void> clearAll() async {
    await box.clear();
  }
}