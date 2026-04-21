// user_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/user_repository.dart';

/// Box Provider
final userBoxProvider = Provider<Box<UserModel>>((ref) {
  return Hive.box<UserModel>('userBox');
});

/// Repository Provider
final userRepositoryProvider = Provider<UserRepository>((ref) {
  final box = ref.watch(userBoxProvider);
  return UserRepository(box);
});

/// All Users Provider (LIST OF ALL USERS)
final allUsersProvider = Provider<List<UserModel>>((ref) {
  final repo = ref.watch(userRepositoryProvider);
  return repo.getAllUsers();
});

/// User State Provider (ACTIVE USER)
final userProvider = StateNotifierProvider<UserNotifier, UserModel?>((ref) {
  final repo = ref.watch(userRepositoryProvider);
  return UserNotifier(repo);
});

class UserNotifier extends StateNotifier<UserModel?> {
  final UserRepository repo;

  UserNotifier(this.repo) : super(null) {
    loadUser();
  }

  /// Load active user
  void loadUser() {
    state = repo.getActiveUser();
  }

  /// Save new user (onboarding)
  Future<void> saveUser(UserModel user) async {
    await repo.saveUser(user);
    state = repo.getActiveUser();
  }

  /// Switch user by ID
  Future<void> switchUser(String userId) async {
    await repo.setActiveUser(userId);
    state = repo.getActiveUser();
  }

  /// Add new user (from profile screen)
  Future<void> addNewUser({
    required String name,
    required String email,
    required String phone,
  }) async {
    final newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
      phone: phone,
      targetRole: '',
      designation: '',
      experience: 0,
      experienceString: 'Fresher',
      prepType: 'Beginner',
      skills: [],
      weakAreas: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      totalInterviews: 0,
      averageScore: 0,
      categoryScores: {},
      lastActive: DateTime.now(),
      isOnboarded: false,
      isActive: true,
      education: [],
    );

    await repo.saveUser(newUser);
    state = repo.getActiveUser();
  }

  /// Update existing user
  Future<void> updateUser(UserModel updatedUser) async {
    await repo.updateUser(updatedUser);
    if (state?.id == updatedUser.id) {
      state = updatedUser;
    }
  }

  /// Delete user
  Future<void> deleteUser(String userId) async {
    final currentUser = state;

    // Delete the user
    await repo.deleteUser(userId);

    // If we deleted the current user, load the new active user
    if (currentUser?.id == userId) {
      state = repo.getActiveUser();
    }
  }

  /// Refresh current user data
  void refreshUser() {
    state = repo.getActiveUser();
  }
}