import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mockmate/constant/education_field_data.dart';
import 'package:mockmate/constant/skills_by_role.dart';
import 'package:mockmate/data/models/education_model.dart';
import 'package:uuid/uuid.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../data/models/user_model.dart';
import '../viewmodels/user_provider.dart';
import '../widgets/bottom_nav.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _controller = PageController();
  int currentPage = 0;

  // New state for rocket animation
  bool showRocketAndText = true;
  bool showForm = false;
  bool isAnimating = false;
  bool _isInitialized = false;

  // Education variables
  final List<Education> educationList = [];
  final TextEditingController degreeController = TextEditingController();
  final TextEditingController universityController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController percentageController = TextEditingController();

  // Personal info controllers
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();

  double exp = 0;
  List<String> skills = [];
  String selectedRole = 'Frontend Developer';
  final List<String> roles = [
    'Frontend Developer',
    'Backend Developer',
    'Full Stack Developer',
    'Mobile Developer (Flutter)',
    'Mobile Developer (React Native)',
    'iOS Developer',
    'Android Developer',
    'DevOps Engineer',
    'Cloud Architect',
    'Data Scientist',
    'Machine Learning Engineer',
    'UI/UX Designer',
    'Product Designer',
    'Product Manager',
    'Project Manager',
    'Scrum Master',
    'QA Engineer',
    'Software Architect',
    'Technical Lead',
    'Engineering Manager',
    'System Administrator',
    'Security Engineer',
    'Database Administrator',
    'Business Analyst',
    'Technical Writer',
  ];

  late AnimationController _floatController;
  late Animation<double> _floatAnimation;

  // Rocket animation controllers
  late AnimationController _rocketMoveController;
  late Animation<Offset> _rocketAnimation;

  double get progress => (currentPage + 1) / 5;
  String _searchQuery = '';

  List<String> get _filteredRoles {
    if (_searchQuery.isEmpty) return roles;
    return roles.where((role) =>
        role.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();
  }

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: 2.seconds,
    )..repeat(reverse: true);
    _floatAnimation = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOutSine),
    );

    // Initialize rocket controller without MediaQuery dependency
    _rocketMoveController = AnimationController(
      vsync: this,
      duration: 800.ms,
    );

    _rocketMoveController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          showRocketAndText = false;
          showForm = true;
          isAnimating = false;
        });
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Initialize rocket animation here, after MediaQuery is available
    if (!_isInitialized) {
      _isInitialized = true;

      // Get screen height safely now that MediaQuery is available
      final screenHeight = MediaQuery.of(context).size.height;

      _rocketAnimation = Tween<Offset>(
        begin: Offset.zero,
        end: Offset(0, -screenHeight * 0.3),
      ).animate(CurvedAnimation(
        parent: _rocketMoveController,
        curve: Curves.easeOutCubic,
      ));

      // Force a rebuild to ensure the animation is applied
      setState(() {});
    }
  }

  @override
  void dispose() {
    _floatController.dispose();
    _rocketMoveController.dispose();
    _controller.dispose();
    name.dispose();
    email.dispose();
    phone.dispose();
    degreeController.dispose();
    universityController.dispose();
    yearController.dispose();
    percentageController.dispose();
    super.dispose();
  }

  void startRocketAnimation() {
    if (!isAnimating && _rocketAnimation != null) {
      setState(() {
        isAnimating = true;
      });
      _rocketMoveController.forward();
    }
  }

  void next() {
    if (!validate()) return;

    if (currentPage < 4) {
      _controller.nextPage(
          duration: 500.ms, curve: Curves.easeOutCubic);
    } else {
      save();
    }
  }

  void back() {
    _controller.previousPage(
        duration: 500.ms, curve: Curves.easeInCubic);
  }

  bool validate() {
    if (currentPage == 0) {
      if (name.text.isEmpty ||
          email.text.isEmpty ||
          phone.text.isEmpty) {
        _snack("Please fill all fields");
        return false;
      }
      if (!email.text.contains('@')) {
        _snack("Enter a valid email address");
        return false;
      }
      if (phone.text.length < 10) {
        _snack("Enter a valid phone number");
        return false;
      }
    }
    if (currentPage == 3 && educationList.isEmpty) {
      _snack("Please add at least one education entry");
      return false;
    }
    if (currentPage == 4 && skills.isEmpty) {
      _snack("Please select at least one skill");
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    ScreenUtil.init(context, designSize: const Size(375, 812));

    return Scaffold(
      body: Stack(
        children: [
          /// BACKGROUND GRADIENT
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [Colors.grey[900]!, Colors.grey[850]!]
                    : [Colors.blue.shade50, Colors.indigo.shade50],
              ),
            ),
          ),

          /// DECORATIVE BOXES
          Positioned(
            bottom: -100,
            right: -100,
            child: Transform.rotate(
              angle: -.85,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      theme.colorScheme.primary.withValues(alpha: 0.15),
                      theme.colorScheme.secondary.withValues(alpha: 0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: theme.colorScheme.primary.withValues(alpha: 0.2),
                    width: 2,
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            top: -30,
            left: -30,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    theme.colorScheme.primary.withValues(alpha: 0.2),
                    theme.colorScheme.secondary.withValues(alpha: 0.05),
                  ],
                ),
                border: Border.all(
                  color: theme.colorScheme.primary.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
            ),
          ),

          Positioned(
            top: 40,
            right: 20,
            child: AnimatedContainer(
              duration: 3.seconds,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.primary.withValues(alpha: 0.25),
                      theme.colorScheme.secondary.withValues(alpha: 0.15),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: theme.colorScheme.primary.withValues(alpha: 0.2),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            left: 20,
            top: size.height * 0.4,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withValues(alpha: 0.2),
                    Colors.white.withValues(alpha: 0.05),
                  ],
                ),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Icon(
                Icons.stars,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),

          Positioned(
            bottom: 80,
            left: -30,
            child: Transform.rotate(
              angle: 0.5,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.secondary.withValues(alpha: 0.15),
                      theme.colorScheme.primary.withValues(alpha: 0.1),
                    ],
                  ),
                  border: Border.all(
                    color: theme.colorScheme.secondary.withValues(alpha: 0.3),
                    width: 2,
                  ),
                ),
              ),
            ),
          ),

          ...List.generate(8, (index) {
            return Positioned(
              left: 20 + (index * 50.0),
              top: 100 + (index * 30.0),
              child: AnimatedContainer(
                duration: Duration(seconds: 2 + index),
                curve: Curves.easeInOut,
                child: Container(
                  width: 8 + (index % 3),
                  height: 8 + (index % 3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: theme.colorScheme.primary.withValues(alpha: 0.3 + (index * 0.05)),
                  ),
                ),
              ),
            );
          }),

          /// ROCKET AND TEXT SECTION (shown first)
          if (showRocketAndText && _rocketAnimation != null)
            Center(
              child: SlideTransition(
                position: _rocketAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// ROCKET ICON WITH ANIMATION
                    AnimatedBuilder(
                      animation: _floatAnimation,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, _floatAnimation.value),
                          child: Container(
                            padding: EdgeInsets.all(20.w),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  theme.colorScheme.primary,
                                  theme.colorScheme.secondary,
                                ],
                              ),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: theme.colorScheme.primary.withValues(alpha: 0.5),
                                  blurRadius: 30,
                                  spreadRadius: 10,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.rocket_launch_rounded,
                              size: 80.sp,
                              color: Colors.white,
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 30.h),

                    /// MAIN TEXT
                    Text(
                      "Welcome to MockMate!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                        letterSpacing: 1.2,
                      ),
                    ).animate().fadeIn(duration: 600.ms).slideY(
                      begin: 0.2,
                      end: 0,
                    ),

                    SizedBox(height: 16.h),

                    /// SUBTEXT
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: Text(
                        "Let's prepare you for success!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ).animate().fadeIn(delay: 300.ms),

                    SizedBox(height: 40.h),

                    /// NEXT BUTTON
                    ElevatedButton(
                      onPressed: isAnimating ? null : startRocketAnimation,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 16.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        elevation: 5,
                        minimumSize: Size(200.w, 50.h),
                      ),
                      child: Text(
                        "Get Started",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ).animate().fadeIn(delay: 500.ms).scale(),
                  ],
                ),
              ),
            ),

          /// MAIN FORM CONTENT (shown after rocket animation)
          if (showForm)
            SafeArea(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// LEFT SIDE - ANIMATED BOX
                  Expanded(
                    flex: 3,
                    child: SingleChildScrollView(
                      child: _buildAnimatedSideBox(theme),
                    ),
                  ),

                  /// RIGHT SIDE - FORM CONTENT
                  Expanded(
                    flex: 7,
                    child: Column(
                      children: [
                        /// PROGRESS BAR
                        Padding(
                          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Step ${currentPage + 1} of 5",
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: theme.colorScheme.primary,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                  Text(
                                    "${(progress * 100).toInt()}%",
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: theme.colorScheme.secondary,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8.h),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10.r),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 8.h,
                                  backgroundColor: theme.colorScheme.surfaceVariant,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    theme.colorScheme.primary,
                                  ),
                                ),
                              ).animate().fadeIn(),
                            ],
                          ),
                        ),

                        SizedBox(height: 8.h),

                        /// PAGE VIEW
                        Expanded(
                          child: PageView(
                            controller: _controller,
                            physics: const NeverScrollableScrollPhysics(),
                            onPageChanged: (v) {
                              setState(() => currentPage = v);
                            },
                            children: [
                              _buildPage(_page1(), 0),
                              _buildPage(_page2(), 1),
                              _buildPage(_page3(), 2),
                              _buildPage(_page4(), 3),
                              _buildPage(_page5(), 4),
                            ],
                          ),
                        ),

                        /// BUTTONS
                        Padding(
                          padding: EdgeInsets.all(20.w),
                          child: Row(
                            children: [
                              if (currentPage > 0)
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: back,
                                    style: OutlinedButton.styleFrom(
                                      padding: EdgeInsets.symmetric(vertical: 12.h),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30.r),
                                      ),
                                      side: BorderSide(
                                          color: theme.colorScheme.primary),
                                    ),
                                    child: Text("Back", style: TextStyle(fontSize: 14.sp)),
                                  ).animate().fadeIn(delay: 100.ms),
                                ),
                              if (currentPage > 0)
                                SizedBox(width: 12.w),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: next,
                                  style: ElevatedButton.styleFrom(
                                    padding: EdgeInsets.symmetric(vertical: 12.h),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30.r),
                                    ),
                                    elevation: 2,
                                  ),
                                  child: Text(
                                    currentPage == 4 ? "Finish" : "Next",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ).animate().fadeIn(delay: 200.ms),
                              ),
                            ],
                          ),
                        ),

                        /// DOTS AT BOTTOM
                        Padding(
                          padding: EdgeInsets.only(bottom: 20.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(5, (i) {
                              return AnimatedContainer(
                                duration: 300.ms,
                                margin: EdgeInsets.symmetric(horizontal: 6.w),
                                width: currentPage == i ? 24.w : 8.w,
                                height: 8.h,
                                decoration: BoxDecoration(
                                  color: currentPage == i
                                      ? theme.colorScheme.primary
                                      : theme.colorScheme.primary
                                      .withValues(alpha: 0.3),
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAnimatedSideBox(ThemeData theme) {
    return Container(
      margin: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.secondary,
          ],
        ),
        borderRadius: BorderRadius.circular(40.r),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: 0.3),
            blurRadius: 30,
            spreadRadius: 5,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: AnimatedBuilder(
        animation: _floatAnimation,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(0, _floatAnimation.value),
            child: child,
          );
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.rocket_launch_rounded,
                size: 60.sp,
                color: Colors.white,
              ).animate().scale(duration: 800.ms).then().shimmer(
                duration: 1500.ms,
                color: Colors.white.withValues(alpha: 0.5),
              ),
              SizedBox(height: 20.h),

              Text(
                _getAnimatedText(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
                softWrap: true,
              ).animate().fadeIn(duration: 600.ms).slideY(
                begin: 0.2,
                end: 0,
              ),

              SizedBox(height: 12.h),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                constraints: BoxConstraints(
                  maxWidth: 240.w,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Text(
                  _getAnimatedSubtext(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
                  softWrap: true,
                  overflow: TextOverflow.visible,
                ),
              ).animate().fadeIn(delay: 300.ms),
            ],
          ),
        ),
      ),
    );
  }

  String _getAnimatedText() {
    const texts = [
      "Welcome\nAboard!",
      "Let's Get\nStarted",
      "Your\nExperience",
      "Your\nEducation",
      "You're\nAmazing!",
    ];
    return texts[currentPage];
  }

  String _getAnimatedSubtext() {
    const subtexts = [
      "Start your journey with us",
      "Tell us about yourself",
      "Share your expertise",
      "Add your educational background",
      "Complete your profile",
    ];
    return subtexts[currentPage];
  }

  Widget _buildPage(Widget child, int pageIndex) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              theme.colorScheme.surface.withValues(alpha: 0.9),
              theme.colorScheme.surface.withValues(alpha: 0.7),
            ],
          ),
          borderRadius: BorderRadius.circular(32.r),
          border: Border.all(
            color: theme.colorScheme.primary.withValues(alpha: 0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 20,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: AnimatedSwitcher(
            duration: 500.ms,
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: child,
          ),
        ),
      ).animate().fadeIn(duration: 400.ms).scale(
          begin: const Offset(0.98, 0.98),
          end: const Offset(1, 1),
          curve: Curves.easeOutCubic),
    );
  }

  Widget _page1() {
    final theme = Theme.of(context);
    return Column(
      key: const ValueKey('page1'),
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Personal Information",
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 20.sp,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          "Please enter your details to get started",
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            fontSize: 12.sp,
          ),
        ),
        SizedBox(height: 24.h),
        _buildTextField(
          controller: name,
          label: "Full Name",
          icon: Icons.person_outline,
          hint: "John Doe",
        ),
        SizedBox(height: 16.h),
        _buildTextField(
          controller: email,
          label: "Email Address",
          icon: Icons.email_outlined,
          hint: "john@example.com",
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 16.h),
        _buildTextField(
          controller: phone,
          label: "Phone Number",
          icon: Icons.phone_outlined,
          hint: "+91 9876543210",
          keyboardType: TextInputType.phone,
        ),
        SizedBox(height: 8.h),
      ],
    );
  }

  Widget _page2() {
    final theme = Theme.of(context);

    return Column(
      key: const ValueKey('page2'),
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Select Your Role",
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 20.sp,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          "Choose the role that best describes you",
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            fontSize: 12.sp,
          ),
        ),
        SizedBox(height: 16.h),

        TextField(
          onChanged: (value) => setState(() => _searchQuery = value),
          decoration: InputDecoration(
            hintText: "Search role...",
            hintStyle: TextStyle(fontSize: 12.sp),
            prefixIcon: Icon(Icons.search, size: 18.sp),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30.r),
            ),
            filled: true,
            fillColor: theme.colorScheme.surfaceVariant.withValues(alpha: 0.3),
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          ),
          style: TextStyle(fontSize: 12.sp),
        ),
        SizedBox(height: 16.h),

        SizedBox(
          height: 300.h, // Give it a fixed height or use constrained box
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _filteredRoles.length,
            itemBuilder: (context, index) {
              final role = _filteredRoles[index];
              return Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: _buildRoleCard(role),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRoleCard(String role) {
    final isSelected = selectedRole == role;
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => setState(() => selectedRole = role),
      child: AnimatedContainer(
        duration: 200.ms,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colorScheme.primary.withValues(alpha: 0.1)
              : theme.colorScheme.surfaceVariant.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(
              _getRoleIcon(role),
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface.withValues(alpha: 0.6),
              size: 18.sp,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                role,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: isSelected
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurface,
                  fontSize: 12.sp,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: theme.colorScheme.primary,
                size: 18.sp,
              ),
          ],
        ),
      ),
    );
  }

  IconData _getRoleIcon(String role) {
    final Map<String, IconData> roleIcons = {
      'Frontend Developer': Icons.web,
      'Backend Developer': Icons.storage,
      'Full Stack Developer': Icons.layers,
      'Mobile Developer (Flutter)': Icons.phone_android,
      'Mobile Developer (React Native)': Icons.phone_iphone,
      'iOS Developer': Icons.apple,
      'Android Developer': Icons.android,
      'DevOps Engineer': Icons.devices,
      'Cloud Architect': Icons.cloud,
      'Data Scientist': Icons.science,
      'Machine Learning Engineer': Icons.psychology,
      'UI/UX Designer': Icons.dashboard_customize,
      'Product Designer': Icons.design_services,
      'Product Manager': Icons.inventory_2,
      'Project Manager': Icons.manage_accounts_rounded,
      'Scrum Master': Icons.insights,
      'Software Architect': Icons.architecture,
      'Technical Lead': Icons.leaderboard,
      'Engineering Manager': Icons.engineering,
      'System Administrator': Icons.computer,
      'Security Engineer': Icons.security,
      'Database Administrator': Icons.storage,
      'Business Analyst': Icons.analytics,
      'QA Engineer': Icons.verified,
      'Technical Writer': Icons.description,
    };

    return roleIcons[role] ?? Icons.work_outline;
  }

  Widget _page3() {
    final theme = Theme.of(context);

    // Calculate years and months from exp (which is stored in years as decimal)
    int years = exp.floor();
    double monthsDecimal = (exp - years) * 12;
    int months = monthsDecimal.round();

    // Ensure months is between 0-11
    if (months >= 12) {
      years += 1;
      months = 0;
    }

    // Format the display text
    String getExperienceText() {
      if (years == 0 && months == 0) return "Fresher";
      if (years == 0) return "$months month${months > 1 ? 's' : ''}";
      if (months == 0) return "$years year${years > 1 ? 's' : ''}";
      return "$years year${years > 1 ? 's' : ''} $months month${months > 1 ? 's' : ''}";
    }

    return SingleChildScrollView(
      child: Column(
        key: const ValueKey('page3'),
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Experience Level",
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 20.sp,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            "How many years of experience do you have?",
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              fontSize: 12.sp,
            ),
          ),
          SizedBox(height: 24.h),

          // Experience Display Card
          Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  theme.colorScheme.primary.withValues(alpha: 0.1),
                  theme.colorScheme.secondary.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                // Experience Icon
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.work_history_rounded,
                    size: 32.sp,
                    color: theme.colorScheme.primary,
                  ),
                ),
                SizedBox(height: 16.h),

                // Experience Text
                Text(
                  getExperienceText(),
                  style: theme.textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                    fontSize: 28.sp,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 20.h),

                // Years Slider
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Years",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          "${years} year${years != 1 ? 's' : ''}",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Slider(
                      value: years.toDouble(),
                      min: 0,
                      max: 30,
                      divisions: 30,
                      activeColor: theme.colorScheme.primary,
                      inactiveColor: theme.colorScheme.primary.withValues(alpha: 0.2),
                      onChanged: (v) {
                        setState(() {
                          // Store as years + months/12
                          exp = v + (months / 12);
                        });
                      },
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                // Months Slider
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Months",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          "$months month${months != 1 ? 's' : ''}",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Slider(
                      value: months.toDouble(),
                      min: 0,
                      max: 11,
                      divisions: 11,
                      activeColor: theme.colorScheme.secondary,
                      inactiveColor: theme.colorScheme.secondary.withValues(alpha: 0.2),
                      onChanged: (v) {
                        setState(() {
                          // Store as years + months/12
                          exp = years + (v / 12);
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 24.h),

          // Experience Level Tags
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              _buildExperienceTag(
                context,
                label: "Fresher",
                isActive: years == 0 && months == 0,
                onTap: () => setState(() => exp = 0),
              ),
              _buildExperienceTag(
                context,
                label: "Beginner",
                isActive: years >= 1 && years < 3,
                onTap: () => setState(() => exp = 2),
              ),
              _buildExperienceTag(
                context,
                label: "Intermediate",
                isActive: years >= 3 && years < 5,
                onTap: () => setState(() => exp = 4),
              ),
              _buildExperienceTag(
                context,
                label: "Expert",
                isActive: years >= 5,
                onTap: () => setState(() => exp = 6),
              ),
            ],
          ),

          SizedBox(height: 16.h),
        ],
      ),
    );
  }


  Widget _buildExperienceTag(
      BuildContext context, {
        required String label,
        required bool isActive,
        required VoidCallback onTap,
      }) {
    final theme = Theme.of(context);

    return Flexible(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: isActive
                ? theme.colorScheme.primary
                : theme.colorScheme.surfaceVariant.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: isActive
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outline.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive
                  ? Colors.white
                  : theme.colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }

  Widget _page4() {
    final theme = Theme.of(context);

    // Get data lists from EducationField class
    final List<String> allDegrees = EducationField.getAllIndianDegrees();
    final List<String> allUniversities = EducationField.getTopIndianUniversities();
    final List<String> yearRange = EducationField.getYearRange();

    return SingleChildScrollView(
      child: Column(
        key: const ValueKey('page4'),
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Education",
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 20.sp,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            "Add your educational qualifications",
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              fontSize: 12.sp,
            ),
          ),
          SizedBox(height: 16.h),

          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceVariant.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              children: [
                // Degree Dropdown with search
                _buildSearchableDropdown(
                  context: context,
                  label: "Degree",
                  hint: "Select or type your degree",
                  items: allDegrees,
                  controller: degreeController,
                  icon: Icons.school,
                ),

                SizedBox(height: 12.h),

                // University/College Dropdown with search
                _buildSearchableDropdown(
                  context: context,
                  label: "University/Institute",
                  hint: "Select or type your university",
                  items: allUniversities,
                  controller: universityController,
                  icon: Icons.business,
                ),

                SizedBox(height: 12.h),

                // Year Dropdown and Percentage field in Row
                Row(
                  children: [
                    Expanded(
                      child: _buildSearchableDropdown(
                        context: context,
                        label: "Year",
                        hint: "Select year",
                        items: yearRange,
                        controller: yearController,
                        icon: Icons.calendar_today,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: TextField(
                        controller: percentageController,
                        decoration: InputDecoration(
                          labelText: "Percentage/CGPA (Optional)",
                          hintText: "85% or 8.5",
                          labelStyle: TextStyle(fontSize: 12.sp),
                          hintStyle: TextStyle(fontSize: 12.sp),
                          prefixIcon: Icon(Icons.percent, size: 18.sp),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                        ),
                        style: TextStyle(fontSize: 12.sp),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 12.h),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _addEducation,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                    ),
                    child: Text("Add Education", style: TextStyle(fontSize: 12.sp)),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 16.h),

          // Education List - Changed from Expanded to SizedBox
          SizedBox(
            height: 200.h, // Fixed height for the education list
            child: educationList.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.school_outlined,
                    size: 48.sp,
                    color: theme.colorScheme.primary.withValues(alpha: 0.5),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "No education added yet",
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12.sp),
                  ),
                  Text(
                    "Click 'Add Education' to add your qualifications",
                    style: theme.textTheme.bodySmall?.copyWith(fontSize: 10.sp),
                  ),
                ],
              ),
            )
                : ListView.builder(
              shrinkWrap: true,
              itemCount: educationList.length,
              itemBuilder: (context, index) {
                final edu = educationList[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 8.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: ListTile(
                    leading: Icon(Icons.school, size: 20.sp, color: theme.colorScheme.primary),
                    title: Text(
                      edu.degree,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          edu.university,
                          style: TextStyle(fontSize: 11.sp),
                        ),
                        Text(
                          "Year: ${edu.year}${edu.percentage != null ? ' | ${edu.percentage}' : ''}",
                          style: TextStyle(fontSize: 10.sp, color: Colors.grey),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.delete_outline, size: 18.sp, color: Colors.red),
                      onPressed: () => _removeEducation(index),
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 16.h),
        ],
      ),
    );
  }
// Helper widget for searchable dropdown
  Widget _buildSearchableDropdown({
    required BuildContext context,
    required String label,
    required String hint,
    required List<String> items,
    required TextEditingController controller,
    required IconData icon,
  }) {
    final theme = Theme.of(context);

    return Autocomplete<String>(
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text.isEmpty) {
          return items;
        }
        return items.where((item) => item
            .toLowerCase()
            .contains(textEditingValue.text.toLowerCase()));
      },
      onSelected: (String selection) {
        controller.text = selection;
      },
      fieldViewBuilder: (BuildContext context,
          TextEditingController fieldController,
          FocusNode focusNode,
          VoidCallback onFieldSubmitted) {
        // Sync controllers
        fieldController.text = controller.text;

        return TextField(
          controller: fieldController,
          focusNode: focusNode,
          decoration: InputDecoration(
            labelText: label,
            hintText: hint,
            labelStyle: TextStyle(fontSize: 12.sp),
            hintStyle: TextStyle(fontSize: 12.sp),
            prefixIcon: Icon(icon, size: 18.sp),
            suffixIcon: Icon(Icons.arrow_drop_down, size: 18.sp),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          ),
          style: TextStyle(fontSize: 12.sp),
          onChanged: (value) {
            controller.text = value;
          },
        );
      },
      optionsViewBuilder: (BuildContext context,
          AutocompleteOnSelected<String> onSelected,
          Iterable<String> options) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(12.r),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: 200.h,
                maxWidth: MediaQuery.of(context).size.width * 0.7,
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: options.length,
                itemBuilder: (BuildContext context, int index) {
                  final String option = options.elementAt(index);
                  return InkWell(
                    onTap: () {
                      onSelected(option);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                      child: Text(
                        option,
                        style: TextStyle(fontSize: 12.sp),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }



  Widget _page5() {
    final theme = Theme.of(context);
    List<String> allSkills = RoleSkills.getSkillsForRole(selectedRole);

    return SingleChildScrollView(
      child: Column(
        key: const ValueKey('page5'),
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Your Skills",
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 20.sp,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            "Select the skills you're proficient in",
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              fontSize: 12.sp,
            ),
          ),
          SizedBox(height: 12.h),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 14.sp,
                  color: theme.colorScheme.primary,
                ),
                SizedBox(width: 6.w),
                Expanded(
                  child: Text(
                    "${allSkills.length} skills available for $selectedRole",
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontSize: 10.sp,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 16.h),

          // Skills Grid - Dynamic height
          allSkills.isEmpty
              ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  size: 40.sp,
                  color: theme.colorScheme.primary.withValues(alpha: 0.5),
                ),
                SizedBox(height: 12.h),
                Text(
                  "No predefined skills for this role",
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12.sp),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 6.h),
                Text(
                  "You can still add your skills manually",
                  style: theme.textTheme.bodySmall?.copyWith(fontSize: 10.sp),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          )
              : GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(), // Important to prevent nested scrolling
            crossAxisCount: 2,
            crossAxisSpacing: 10.w,
            mainAxisSpacing: 10.h,
            childAspectRatio: 2.8,
            children: List.generate(allSkills.length, (index) {
              final skill = allSkills[index];
              final selected = skills.contains(skill);
              return FilterChip(
                label: Text(
                  skill,
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                selected: selected,
                onSelected: (_) {
                  setState(() {
                    selected ? skills.remove(skill) : skills.add(skill);
                  });
                },
                backgroundColor: theme.colorScheme.surfaceVariant,
                selectedColor: theme.colorScheme.primary.withValues(alpha: 0.2),
                checkmarkColor: theme.colorScheme.primary,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                  side: BorderSide(
                    color: selected
                        ? theme.colorScheme.primary
                        : Colors.transparent,
                    width: 1,
                  ),
                ),
              ).animate().fadeIn(delay: (index * 30).ms);
            }),
          ),

          SizedBox(height: 16.h),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? hint,
    TextInputType? keyboardType,
  }) {
    final theme = Theme.of(context);
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: TextStyle(fontSize: 12.sp),
        hintStyle: TextStyle(fontSize: 12.sp),
        prefixIcon: Icon(icon, color: theme.colorScheme.primary, size: 18.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: theme.colorScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: theme.colorScheme.outline.withValues(alpha: 0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: theme.colorScheme.primary, width: 2),
        ),
        filled: true,
        fillColor: theme.colorScheme.surfaceVariant.withValues(alpha: 0.3),
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      ),
      style: TextStyle(fontSize: 12.sp),
    );
  }

  void _addEducation() {
    if (degreeController.text.isEmpty ||
        universityController.text.isEmpty ||
        yearController.text.isEmpty) {
      _snack("Please fill degree, university, and year fields");
      return;
    }

    setState(() {
      educationList.add(
        Education(
          degree: degreeController.text,
          university: universityController.text,
          year: yearController.text,
          percentage: percentageController.text.isNotEmpty ? percentageController.text : null,
        ),
      );
      degreeController.clear();
      universityController.clear();
      yearController.clear();
      percentageController.clear();
    });
  }

  void _removeEducation(int index) {
    setState(() {
      educationList.removeAt(index);
    });
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: TextStyle(fontSize: 12.sp)),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        margin: EdgeInsets.all(16.w),
      ),
    );
  }


  void save() async {
    final notifier = ref.read(userProvider.notifier);

    // Calculate years and months from exp
    int years = exp.floor();
    double monthsDecimal = (exp - years) * 12;
    int months = monthsDecimal.round();

    // Ensure months is between 0-11
    if (months >= 12) {
      years += 1;
      months = 0;
    }

    // Format experience string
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

    final user = UserModel(
      id: const Uuid().v4(),
      name: name.text,
      email: email.text,
      phone: phone.text,
      targetRole: selectedRole,
      designation: "",
      experience: exp, // Store as decimal for calculations
      experienceString: experienceString, // Store formatted string for display
      prepType: "", // Will be set later in profile
      skills: skills,
      weakAreas: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      totalInterviews: 0,
      averageScore: 0,
      categoryScores: {},
      lastActive: DateTime.now(),
      isOnboarded: true,
      isActive: true,
      education: educationList.isNotEmpty ? educationList : null,
    );

    try {
      await notifier.saveUser(user);

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const BottomBar()),
        );
      }
    } catch (e) {
      print(e);
      _snack("Error saving data: $e");
    }
  }
}