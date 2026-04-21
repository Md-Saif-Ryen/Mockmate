// lib/presentation/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mockmate/constant/education_field_data.dart';
import 'package:mockmate/core/localization/localization_provider.dart';
import 'package:mockmate/core/theme/app_theme.dart';
import 'package:mockmate/data/models/education_model.dart';
import 'package:mockmate/data/models/user_model.dart';
import 'package:mockmate/presentation/viewmodels/user_provider.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> with TickerProviderStateMixin {
  bool isEditing = false;
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late TextEditingController nameController;
  late TextEditingController designationController;
  late TextEditingController prepTypeController;
  late TextEditingController skillsController;

  // Selected values
  String? selectedRole;
  int experienceMonths = 0; // Changed from double? to int
  List<Education> educationList = [];

  // Animation controllers
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  // Scroll controller for CustomScrollView
  late ScrollController _customScrollController;

  @override
  void initState() {
    super.initState();
    _initializeControllers();

    // Initialize custom scroll controller
    _customScrollController = ScrollController();

    _fadeController = AnimationController(
      vsync: this,
      duration: 600.ms,
    )..forward();
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
  }

  void _initializeControllers() {
    final user = ref.read(userProvider);
    if (user != null) {
      nameController = TextEditingController(text: user.name);
      designationController = TextEditingController(text: user.designation);
      prepTypeController = TextEditingController(text: user.prepType);
      skillsController = TextEditingController(text: user.skills.join(', '));
      selectedRole = user.targetRole;
      // Convert decimal years to months (experience is in years as decimal)
      experienceMonths = (user.experience * 12).round();
      educationList = user.education != null ? List.from(user.education!) : [];
    } else {
      nameController = TextEditingController(text: '');
      designationController = TextEditingController(text: '');
      prepTypeController = TextEditingController(text: '');
      skillsController = TextEditingController(text: '');
      selectedRole = null;
      experienceMonths = 0;
      educationList = [];
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _customScrollController.dispose();
    nameController.dispose();
    designationController.dispose();
    prepTypeController.dispose();
    skillsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider);
    final theme = Theme.of(context);

    if (user == null) {
      return Scaffold(
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return PrimaryScrollController(
      controller: _customScrollController,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Scaffold(
          body: CustomScrollView(
            controller: _customScrollController,
            slivers: [
              // App Bar with Animation
              SliverAppBar(
                expandedHeight: 280.h,
                floating: false,
                pinned: true,
                stretch: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: AnimatedSwitcher(
                    duration: 300.ms,
                    child: Text(
                      isEditing ? 'Edit Profile' : 'Profile',
                      key: ValueKey(isEditing),
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          theme.colorScheme.primary,
                          theme.colorScheme.secondary,
                        ],
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Animated decorative elements
                        ...List.generate(3, (index) {
                          return Positioned(
                            right: -30 + (index * 40),
                            top: -20 + (index * 60),
                            child: TweenAnimationBuilder(
                              duration: Duration(seconds: 3 + index),
                              tween: Tween<double>(begin: 0, end: 1),
                              builder: (context, value, child) {
                                return Transform.rotate(
                                  angle: value * 3.14,
                                  child: Container(
                                    width: 100 + (index * 30),
                                    height: 100 + (index * 30),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white.withValues(alpha: 0.1 - (index * 0.03)),
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        }),
                        // Avatar with animation
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TweenAnimationBuilder(
                                duration: 800.ms,
                                tween: Tween<double>(begin: 0, end: 1),
                                builder: (context, value, child) {
                                  return Transform.scale(
                                    scale: value,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.white.withValues(alpha: 0.3),
                                            blurRadius: 20,
                                            spreadRadius: 5,
                                          ),
                                        ],
                                      ),
                                      child: CircleAvatar(
                                        radius: 55.r,
                                        backgroundColor: Colors.white,
                                        child: Icon(
                                          Icons.person,
                                          size: 65.sp,
                                          color: theme.colorScheme.primary,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              SizedBox(height: 12.h),
                              TweenAnimationBuilder(
                                duration: 600.ms,
                                tween: Tween<double>(begin: 0, end: 1),
                                builder: (context, value, child) {
                                  return Opacity(
                                    opacity: value,
                                    child: Transform.translate(
                                      offset: Offset(0, 20 * (1 - value)),
                                      child: Column(
                                        children: [
                                          Text(
                                            user.name,
                                            style: TextStyle(
                                              fontSize: 20.sp,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                          Text(
                                            user.email,
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: Colors.white.withValues(alpha: 0.9),
                                            ),
                                          ),
                                          SizedBox(height: 8.h),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              _buildActionChip(
                                                icon: Icons.visibility_outlined,
                                                label: 'View Public Profile',
                                                onTap: () {},
                                              ),
                                              SizedBox(width: 8.w),
                                              _buildActionChip(
                                                icon: Icons.save_outlined,
                                                label: 'Save Changes',
                                                onTap: () {
                                                  if (isEditing) {
                                                    _saveProfile();
                                                  } else {
                                                    setState(() => isEditing = true);
                                                  }
                                                },
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                actions: [
                  if (!isEditing)
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () {
                        setState(() => isEditing = true);
                      },
                    ),
                  if (isEditing)
                    IconButton(
                      icon: const Icon(Icons.save_outlined),
                      onPressed: () {
                        _saveProfile();
                      },
                    ),
                  if (isEditing)
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        setState(() {
                          isEditing = false;
                          _initializeControllers();
                        });
                      },
                    ),
                ],
              ),

              // Profile Content with Staggered Animation
              SliverPadding(
                padding: EdgeInsets.all(16.w),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // User Switcher Section
                    _buildUserSwitcher().animate().fadeIn(delay: 0.ms).slideY(begin: 0.2),
                    SizedBox(height: 16.h),

                    // Stats Section - Two cards side by side
                    _buildStatsSection(user).animate().fadeIn(delay: 100.ms).slideY(begin: 0.2),
                    SizedBox(height: 16.h),

                    // Category Scores
                    if (user.categoryScores != null && user.categoryScores!.isNotEmpty)
                      _buildCategoryScores(user).animate().fadeIn(delay: 150.ms).slideY(begin: 0.2),
                    if (user.categoryScores != null && user.categoryScores!.isNotEmpty)
                      SizedBox(height: 16.h),

                    // Personal Information Card
                    _buildProfileCard(user).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
                    SizedBox(height: 16.h),

                    // Education Section
                    _buildEducationSection().animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
                    SizedBox(height: 16.h),

                    // Skills Section
                    _buildSkillsSection().animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
                    SizedBox(height: 16.h),

                    // Appearance Section
                    _buildAppearanceSection().animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
                    SizedBox(height: 16.h),

                    // Language Section
                    _buildLanguageSection().animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
                    SizedBox(height: 16.h),

                    // About Section
                    _buildAboutSection().animate().fadeIn(delay: 700.ms).slideY(begin: 0.2),
                    SizedBox(height: 16.h),

                    // Switch User Button
                    _buildSwitchUserButton().animate().fadeIn(delay: 800.ms).slideY(begin: 0.2),
                    SizedBox(height: 16.h),

                    // Logout Button
                    _buildLogoutButton().animate().fadeIn(delay: 900.ms).slideY(begin: 0.2),
                    SizedBox(height: 32.h),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserSwitcher() {
    final theme = Theme.of(context);
    final users = ref.watch(allUsersProvider);
    final currentUser = ref.watch(userProvider);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.switch_account, size: 20.sp, color: theme.colorScheme.primary),
                SizedBox(width: 8.w),
                Text(
                  'Switch User',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ...users.map((user) {
                    final isSelected = currentUser?.id == user.id;
                    return Padding(
                      padding: EdgeInsets.only(right: 8.w),
                      child: GestureDetector(
                        onTap: () {
                          _switchUser(user);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? theme.colorScheme.primary.withValues(alpha: 0.1)
                                : theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(
                              color: isSelected
                                  ? theme.colorScheme.primary
                                  : Colors.transparent,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircleAvatar(
                                radius: 12.r,
                                backgroundColor: isSelected
                                    ? theme.colorScheme.primary
                                    : Colors.grey,
                                child: Text(
                                  user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                                  style: TextStyle(
                                    fontSize: 10.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    user.name,
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                      color: isSelected
                                          ? theme.colorScheme.primary
                                          : theme.colorScheme.onSurface,
                                    ),
                                  ),
                                  Text(
                                    user.email,
                                    style: TextStyle(
                                      fontSize: 10.sp,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              if (isSelected)
                                Padding(
                                  padding: EdgeInsets.only(left: 4.w),
                                  child: Icon(
                                    Icons.check_circle,
                                    size: 14.sp,
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  // Add New User Button
                  GestureDetector(
                    onTap: _showAddUserDialog,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: theme.colorScheme.primary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add, size: 16.sp, color: theme.colorScheme.primary),
                          SizedBox(width: 4.w),
                          Text(
                            'Add User',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _switchUser(UserModel user) {
    final userNotifier = ref.read(userProvider.notifier);
    userNotifier.switchUser(user.id);
    setState(() {
      isEditing = false;
      _initializeControllers();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Switched to ${user.name}'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showAddUserDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
          ),
          title: const Text('Add New User'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  hintText: 'Enter name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              SizedBox(height: 12.h),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'Enter email',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 12.h),
              TextField(
                controller: phoneController,
                decoration: const InputDecoration(
                  labelText: 'Phone',
                  hintText: 'Enter phone number',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nameController.text.isNotEmpty && emailController.text.isNotEmpty) {
                  final userNotifier = ref.read(userProvider.notifier);
                  await userNotifier.addNewUser(
                    name: nameController.text,
                    email: emailController.text,
                    phone: phoneController.text,
                  );
                  Navigator.pop(context);

                  // Refresh the UI
                  setState(() {
                    _initializeControllers();
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('New user added successfully'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              child: const Text('Add User'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildActionChip({required IconData icon, required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14.sp, color: Colors.white),
            SizedBox(width: 4.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.sp,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSection(UserModel user) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  theme.colorScheme.primary.withValues(alpha: 0.1),
                  theme.colorScheme.secondary.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Column(
              children: [
                Icon(Icons.analytics, size: 28.sp, color: theme.colorScheme.primary),
                SizedBox(height: 8.h),
                Text(
                  'TOTAL INTERVIEWS',
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '${user.totalInterviews}',
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  theme.colorScheme.primary.withValues(alpha: 0.1),
                  theme.colorScheme.secondary.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Column(
              children: [
                Icon(Icons.score, size: 28.sp, color: theme.colorScheme.primary),
                SizedBox(height: 8.h),
                Text(
                  'AVERAGE SCORE',
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  '${user.averageScore.toStringAsFixed(0)}%',
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryScores(UserModel user) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: user.categoryScores!.entries.map((entry) {
          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      entry.key,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${entry.value.toStringAsFixed(0)}%',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
                LinearProgressIndicator(
                  value: entry.value / 100,
                  minHeight: 8.h,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation(theme.colorScheme.primary),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildProfileCard(UserModel user) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Full Name
              _buildEditableField(
                label: 'Full Name',
                value: user.name,
                controller: nameController,
                icon: Icons.person_outline,
              ),
              SizedBox(height: 16.h),

              // Email (READ-ONLY)
              _buildReadOnlyField(
                label: 'Email (READ-ONLY)',
                value: user.email,
                icon: Icons.email_outlined,
              ),
              SizedBox(height: 16.h),

              // Target Role
              _buildEditableDropdown(
                label: 'Target Role',
                value: selectedRole,
                items: [
                  'Frontend Developer',
                  'Backend Developer',
                  'Full Stack Developer',
                  'Mobile Developer (Flutter)',
                  'iOS Developer',
                  'Android Developer',
                  'DevOps Engineer',
                  'Data Scientist',
                  'UI/UX Designer',
                  'Product Manager',
                ],
                onChanged: (value) {
                  setState(() {
                    selectedRole = value;
                  });
                },
                icon: Icons.work_outline,
              ),
              SizedBox(height: 16.h),

              // Prep Level
              _buildEditableDropdown(
                label: 'Prep Level',
                value: prepTypeController.text.isNotEmpty ? prepTypeController.text : null,
                items: ['Beginner', 'Intermediate', 'Advanced', 'Expert'],
                onChanged: (value) {
                  setState(() {
                    prepTypeController.text = value ?? '';
                  });
                },
                icon: Icons.trending_up,
              ),
              SizedBox(height: 16.h),

              // Experience
              _buildEditableSlider(
                label: 'Experience',
                value: experienceMonths,
                onChanged: (value) {
                  setState(() {
                    experienceMonths = value;
                  });
                },
                icon: Icons.timeline,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEducationSection() {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Education',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (isEditing)
                  TextButton.icon(
                    onPressed: _showAddEducationDialog,
                    icon: Icon(Icons.add, size: 18.sp),
                    label: Text('Add New', style: TextStyle(fontSize: 12.sp)),
                    style: TextButton.styleFrom(
                      foregroundColor: theme.colorScheme.primary,
                    ),
                  ),
              ],
            ),
            SizedBox(height: 16.h),
            if (educationList.isEmpty)
              Container(
                padding: EdgeInsets.all(32.h),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.school_outlined, size: 48.sp, color: Colors.grey),
                      SizedBox(height: 12.h),
                      Text(
                        'No education added',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.grey,
                        ),
                      ),
                      if (isEditing)
                        Text(
                          'Tap + to add your education',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                        ),
                    ],
                  ),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: educationList.length,
                itemBuilder: (context, index) {
                  final edu = educationList[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          theme.colorScheme.primary.withValues(alpha: 0.05),
                          theme.colorScheme.secondary.withValues(alpha: 0.02),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                theme.colorScheme.primary,
                                theme.colorScheme.secondary,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(
                            Icons.school,
                            size: 20.sp,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                edu.degree,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Row(
                                children: [
                                  Icon(Icons.business, size: 12.sp, color: Colors.grey),
                                  SizedBox(width: 4.w),
                                  Expanded(
                                    child: Text(
                                      edu.university,
                                      style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 2.h),
                              Row(
                                children: [
                                  Icon(Icons.calendar_today, size: 12.sp, color: Colors.grey),
                                  SizedBox(width: 4.w),
                                  Text(
                                    edu.year,
                                    style: TextStyle(fontSize: 11.sp, color: Colors.grey),
                                  ),
                                  if (edu.percentage != null && edu.percentage!.isNotEmpty) ...[
                                    SizedBox(width: 12.w),
                                    Icon(Icons.grade, size: 12.sp, color: Colors.grey),
                                    SizedBox(width: 4.w),
                                    Text(
                                      edu.percentage!,
                                      style: TextStyle(fontSize: 11.sp, color: Colors.grey),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                        if (isEditing)
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: IconButton(
                              icon: Icon(Icons.delete_outline, size: 18.sp, color: Colors.red),
                              onPressed: () => _removeEducation(index),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsSection() {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Technical Skills',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            if (!isEditing)
              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: skillsController.text.split(',').map((skill) {
                  final trimmedSkill = skill.trim();
                  if (trimmedSkill.isEmpty) return const SizedBox.shrink();
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          theme.colorScheme.primary.withValues(alpha: 0.1),
                          theme.colorScheme.secondary.withValues(alpha: 0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      trimmedSkill,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
              )
            else
              TextField(
                controller: skillsController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: 'Skills (comma separated)',
                  hintText: 'Flutter, Dart, Firebase, etc.',
                  labelStyle: TextStyle(fontSize: 12.sp),
                  hintStyle: TextStyle(fontSize: 12.sp),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 12.h,
                  ),
                ),
                style: TextStyle(fontSize: 13.sp),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppearanceSection() {
    final theme = Theme.of(context);
    final themeMode = ref.watch(themeProvider);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'APPEARANCE',
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                _buildThemeOption('Light', ThemeMode.light, themeMode == ThemeMode.light),
                SizedBox(width: 12.w),
                _buildThemeOption('Dark', ThemeMode.dark, themeMode == ThemeMode.dark),
                SizedBox(width: 12.w),
                _buildThemeOption('System', ThemeMode.system, themeMode == ThemeMode.system),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSection() {
    final theme = Theme.of(context);
    final locale = ref.watch(localeProvider);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'LANGUAGE',
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                _buildLanguageOption('English', 'en', locale.languageCode == 'en'),
                SizedBox(width: 12.w),
                _buildLanguageOption('Hindi', 'hi', locale.languageCode == 'hi'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(String label, String code, bool isSelected) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        ref.read(localeProvider.notifier).setLocale(Locale(code));
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.primary : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: isSelected ? Colors.transparent : theme.colorScheme.outline.withValues(alpha: 0.3),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.sp,
            color: isSelected ? Colors.white : theme.colorScheme.onSurface,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          children: [
            Icon(Icons.info_outline, size: 20.sp, color: Theme.of(context).colorScheme.primary),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MockMate v2.1.0',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Built for Elite Interview Preparation',
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.chevron_right, size: 20.sp),
              onPressed: _showAboutDialog,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchUserButton() {
    final theme = Theme.of(context);

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: _showUserSwitcherDialog,
        icon: Icon(Icons.switch_account, size: 18.sp),
        label: Text(
          'SWITCH USER',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 14.h),
          side: BorderSide(color: theme.colorScheme.primary.withValues(alpha: 0.5)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          _showLogoutDialog();
        },
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 14.h),
          side: BorderSide(color: Colors.red.withValues(alpha: 0.5)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          'LOGOUT',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: Colors.red,
          ),
        ),
      ),
    );
  }

  void _showUserSwitcherDialog() {
    final users = ref.read(allUsersProvider);
    final currentUser = ref.read(userProvider);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Switch User'),
          content: Container(
            width: double.maxFinite,
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.6,
            ),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                final isSelected = currentUser?.id == user.id;
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                    child: Text(
                      user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(user.name),
                  subtitle: Text(user.email),
                  trailing: isSelected
                      ? Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary)
                      : null,
                  onTap: () {
                    _switchUser(user);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildThemeOption(String label, ThemeMode mode, bool isSelected) {
    final theme = Theme.of(context);

    return Expanded(
      child: GestureDetector(
        onTap: () {
          ref.read(themeProvider.notifier).setTheme(mode);
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: isSelected ? theme.colorScheme.primary : theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: isSelected ? Colors.transparent : theme.colorScheme.outline.withValues(alpha: 0.3),
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13.sp,
                color: isSelected ? Colors.white : theme.colorScheme.onSurface,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEditableField({
    required String label,
    required String value,
    required TextEditingController controller,
    required IconData icon,
  }) {
    final theme = Theme.of(context);

    if (!isEditing) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value.isEmpty ? 'Not specified' : value,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          Divider(height: 20.h),
        ],
      );
    }

    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: 12.sp),
        prefixIcon: Icon(icon, size: 18.sp, color: theme.colorScheme.primary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: 12.h,
        ),
      ),
      style: TextStyle(fontSize: 13.sp),
    );
  }

  Widget _buildReadOnlyField({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
        SizedBox(height: 4.h),
        Row(
          children: [
            Icon(icon, size: 16.sp, color: Colors.grey),
            SizedBox(width: 8.w),
            Text(
              value,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Divider(height: 20.h),
      ],
    );
  }

  Widget _buildEditableDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
    required IconData icon,
  }) {
    final theme = Theme.of(context);

    if (!isEditing) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value?.isEmpty ?? true ? 'Not specified' : value!,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          Divider(height: 20.h),
        ],
      );
    }

    return DropdownButtonFormField<String>(
      value: value != null && items.contains(value) ? value : null,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: 12.sp),
        prefixIcon: Icon(icon, size: 18.sp, color: theme.colorScheme.primary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: 12.h,
        ),
      ),
      items: items.map((item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item, style: TextStyle(fontSize: 13.sp)),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

  Widget _buildEditableSlider({
    required String label,
    required int value,
    required Function(int) onChanged,
    required IconData icon,
  }) {
    final theme = Theme.of(context);

    if (!isEditing) {
      final years = (value / 12).floor();
      final months = value % 12;
      String experienceText = '';
      if (years > 0) experienceText += '$years yr ';
      if (months > 0) experienceText += '$months mo';
      if (experienceText.isEmpty) experienceText = '0 yr';

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            experienceText.trim(),
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          Divider(height: 20.h),
        ],
      );
    }

    final years = (value / 12).floor();
    final months = value % 12;
    String displayText = '';
    if (years > 0) displayText += '$years year${years > 1 ? 's' : ''} ';
    if (months > 0) displayText += '$months month${months > 1 ? 's' : ''}';
    if (displayText.isEmpty) displayText = '0 years';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: $displayText',
          style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
        ),
        Slider(
          value: value.toDouble(),
          min: 0,
          max: 240, // 20 years in months
          divisions: 240,
          activeColor: theme.colorScheme.primary,
          inactiveColor: theme.colorScheme.primary.withValues(alpha: 0.2),
          onChanged: (v) => onChanged(v.toInt()),
        ),
      ],
    );
  }

  void _showAddEducationDialog() {
    String? selectedDegree;
    String? selectedUniversity;
    String? selectedYear;
    String? selectedPercentage;

    // Custom input controllers
    final customDegreeController = TextEditingController();
    final customUniversityController = TextEditingController();
    final customPercentageController = TextEditingController();

    // Track if using custom input
    bool isCustomDegree = false;
    bool isCustomUniversity = false;
    bool isCustomPercentage = false;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Container(
                width: MediaQuery.of(context).size.width * 0.9,
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.8,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Dialog Header
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).colorScheme.primary,
                            Theme.of(context).colorScheme.secondary,
                          ],
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(24.r),
                          topRight: Radius.circular(24.r),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.school, size: 24.sp, color: Colors.white),
                          SizedBox(width: 12.w),
                          Text(
                            'Add Education',
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Scrollable Content
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(16.w),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Degree Dropdown
                            _buildDialogField(
                              label: 'Degree *',
                              isCustom: isCustomDegree,
                              selectedValue: selectedDegree,
                              customController: customDegreeController,
                              items: EducationField.getAllIndianDegrees(),
                              onToggleCustom: () {
                                setDialogState(() {
                                  isCustomDegree = !isCustomDegree;
                                  if (!isCustomDegree) {
                                    customDegreeController.clear();
                                  } else {
                                    selectedDegree = null;
                                  }
                                });
                              },
                              onDropdownChanged: (value) {
                                setDialogState(() {
                                  selectedDegree = value;
                                });
                              },
                              hintText: 'Enter your degree',
                            ),

                            SizedBox(height: 16.h),

                            // University Dropdown
                            _buildDialogField(
                              label: 'University *',
                              isCustom: isCustomUniversity,
                              selectedValue: selectedUniversity,
                              customController: customUniversityController,
                              items: EducationField.getTopIndianUniversities(),
                              onToggleCustom: () {
                                setDialogState(() {
                                  isCustomUniversity = !isCustomUniversity;
                                  if (!isCustomUniversity) {
                                    customUniversityController.clear();
                                  } else {
                                    selectedUniversity = null;
                                  }
                                });
                              },
                              onDropdownChanged: (value) {
                                setDialogState(() {
                                  selectedUniversity = value;
                                });
                              },
                              hintText: 'Enter university name',
                            ),

                            SizedBox(height: 16.h),

                            // Year Dropdown
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Year of Completion *',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                                    ),
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButtonFormField<String>(
                                      value: selectedYear,
                                      isExpanded: true,
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 12.w,
                                          vertical: 12.h,
                                        ),
                                      ),
                                      items: EducationField.getYearRange().map((year) {
                                        return DropdownMenuItem(
                                          value: year,
                                          child: Text(year, style: TextStyle(fontSize: 13.sp)),
                                        );
                                      }).toList(),
                                      onChanged: (value) {
                                        setDialogState(() {
                                          selectedYear = value;
                                        });
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 16.h),

                            // Percentage/CGPA Field
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Percentage / CGPA (Optional)',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Row(
                                  children: [
                                    Expanded(
                                      child: isCustomPercentage
                                          ? TextField(
                                        controller: customPercentageController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          hintText: 'e.g., 85% or 8.5',
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(12.r),
                                          ),
                                          contentPadding: EdgeInsets.symmetric(
                                            horizontal: 12.w,
                                            vertical: 12.h,
                                          ),
                                        ),
                                        style: TextStyle(fontSize: 13.sp),
                                      )
                                          : DropdownButtonFormField<String>(
                                        value: selectedPercentage,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(12.r),
                                          ),
                                          contentPadding: EdgeInsets.symmetric(
                                            horizontal: 12.w,
                                            vertical: 12.h,
                                          ),
                                        ),
                                        items: [
                                          '90% and above',
                                          '80% - 89%',
                                          '70% - 79%',
                                          '60% - 69%',
                                          '50% - 59%',
                                          'Below 50%',
                                          'CGPA 9.0+',
                                          'CGPA 8.0 - 8.9',
                                          'CGPA 7.0 - 7.9',
                                          'CGPA 6.0 - 6.9',
                                          'CGPA Below 6.0',
                                        ].map((percentage) {
                                          return DropdownMenuItem(
                                            value: percentage,
                                            child: Text(percentage, style: TextStyle(fontSize: 13.sp)),
                                          );
                                        }).toList(),
                                        onChanged: (value) {
                                          setDialogState(() {
                                            selectedPercentage = value;
                                          });
                                        },
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    GestureDetector(
                                      onTap: () {
                                        setDialogState(() {
                                          isCustomPercentage = !isCustomPercentage;
                                          if (!isCustomPercentage) {
                                            customPercentageController.clear();
                                          } else {
                                            selectedPercentage = null;
                                          }
                                        });
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(10.w),
                                        decoration: BoxDecoration(
                                          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(12.r),
                                        ),
                                        child: Icon(
                                          isCustomPercentage ? Icons.list_alt : Icons.edit_note,
                                          size: 20.sp,
                                          color: Theme.of(context).colorScheme.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Dialog Actions
                    Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: Colors.grey.withValues(alpha: 0.2),
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              style: OutlinedButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 12.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                              child: Text('Cancel', style: TextStyle(fontSize: 14.sp)),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                final finalDegree = isCustomDegree
                                    ? customDegreeController.text.trim()
                                    : selectedDegree;
                                final finalUniversity = isCustomUniversity
                                    ? customUniversityController.text.trim()
                                    : selectedUniversity;
                                final finalPercentage = isCustomPercentage
                                    ? customPercentageController.text.trim()
                                    : selectedPercentage;

                                if (finalDegree != null && finalDegree.isNotEmpty &&
                                    finalUniversity != null && finalUniversity.isNotEmpty &&
                                    selectedYear != null && selectedYear!.isNotEmpty) {
                                  setState(() {
                                    educationList.add(
                                      Education(
                                        degree: finalDegree,
                                        university: finalUniversity,
                                        year: selectedYear!,
                                        percentage: finalPercentage?.isNotEmpty == true
                                            ? finalPercentage
                                            : null,
                                      ),
                                    );
                                  });
                                  Navigator.pop(context);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Education added successfully'),
                                      behavior: SnackBarBehavior.floating,
                                      backgroundColor: Colors.green,
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Please fill all required fields'),
                                      behavior: SnackBarBehavior.floating,
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 12.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                              child: Text('Add Education', style: TextStyle(fontSize: 14.sp)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // Helper method to build dialog fields
  Widget _buildDialogField({
    required String label,
    required bool isCustom,
    required String? selectedValue,
    required TextEditingController customController,
    required List<String> items,
    required VoidCallback onToggleCustom,
    required Function(String?) onDropdownChanged,
    required String hintText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: Colors.grey,
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Expanded(
              child: isCustom
                  ? TextField(
                controller: customController,
                decoration: InputDecoration(
                  hintText: hintText,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 12.h,
                  ),
                ),
                style: TextStyle(fontSize: 13.sp),
              )
                  : Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButtonFormField<String>(
                    value: selectedValue,
                    isExpanded: true,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 12.h,
                      ),
                    ),
                    items: items.map((item) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text(
                          item,
                          style: TextStyle(fontSize: 13.sp),
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    }).toList(),
                    onChanged: onDropdownChanged,
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            GestureDetector(
              onTap: onToggleCustom,
              child: Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  isCustom ? Icons.list_alt : Icons.edit_note,
                  size: 20.sp,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _removeEducation(int index) {
    setState(() {
      educationList.removeAt(index);
    });
  }

  void _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final userNotifier = ref.read(userProvider.notifier);
    final currentUser = ref.read(userProvider);

    if (currentUser != null) {
      // Calculate experience string from months
      final years = experienceMonths ~/ 12;
      final months = experienceMonths % 12;
      String experienceString;
      if (years == 0 && months == 0) {
        experienceString = "Fresher";
      } else if (years == 0) {
        experienceString = "$months month${months > 1 ? 's' : ''}";
      } else if (months == 0) {
        experienceString = "$years year${years > 1 ? 's' : ''}";
      } else {
        experienceString = "$years year${years > 1 ? 's' : ''} $months month${months > 1 ? 's' : ''}";
      }

      final updatedUser = UserModel(
        id: currentUser.id,
        name: nameController.text,
        email: currentUser.email,
        phone: currentUser.phone,
        targetRole: selectedRole ?? currentUser.targetRole,
        designation: designationController.text,
        experience: experienceMonths / 12, // Convert months to decimal years
        experienceString: experienceString,
        prepType: prepTypeController.text,
        skills: skillsController.text
            .split(',')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList(),
        weakAreas: currentUser.weakAreas,
        createdAt: currentUser.createdAt,
        updatedAt: DateTime.now(),
        totalInterviews: currentUser.totalInterviews,
        averageScore: currentUser.averageScore,
        categoryScores: currentUser.categoryScores,
        lastActive: DateTime.now(),
        isOnboarded: currentUser.isOnboarded,
        isActive: true,
        education: educationList,
      );

      await userNotifier.updateUser(updatedUser);
      setState(() {
        isEditing = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Profile updated successfully'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      );
    }
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  void _showAboutDialog() {
    final theme = Theme.of(context);

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Container(
            padding: EdgeInsets.all(24.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        theme.colorScheme.primary,
                        theme.colorScheme.secondary,
                      ],
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.rocket_launch,
                    size: 48.sp,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 20.h),
                Text(
                  'MockMate',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'Version 2.1.0',
                  style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                ),
                SizedBox(height: 16.h),
                Text(
                  'Built for Elite Interview Preparation\n\nAn offline-first interview simulator mobile application designed to help users practice and improve their interview skills.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12.sp, height: 1.5),
                ),
                SizedBox(height: 24.h),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 40.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                  ),
                  child: const Text('Close'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}