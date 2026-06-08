import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  String selectedRole = 'student';
  bool agreeTerms = false;
  bool isLoading = false;

  // Focus nodes for field highlighting
  final FocusNode _fullNameFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _phoneFocusNode = FocusNode();
  final FocusNode _varsityNameFocusNode = FocusNode(); // নতুন
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _confirmPasswordFocusNode = FocusNode();

  // Controllers
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _varsityNameController =
      TextEditingController(); // নতুন
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // Firebase services
  final AuthService _auth = AuthService();
  final UserService _userService = UserService();

  // Define colors - Using CampusEats green color everywhere
  static const Color primaryGreen = Color(0xFF0B6B3A);
  static const Color lightGreen = Color(0xFF67C5A8);

  @override
  void initState() {
    super.initState();
    // Add listeners for focus changes to trigger rebuild
    _fullNameFocusNode.addListener(() => setState(() {}));
    _emailFocusNode.addListener(() => setState(() {}));
    _phoneFocusNode.addListener(() => setState(() {}));
    _varsityNameFocusNode.addListener(() => setState(() {})); // নতুন
    _passwordFocusNode.addListener(() => setState(() {}));
    _confirmPasswordFocusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _fullNameFocusNode.dispose();
    _emailFocusNode.dispose();
    _phoneFocusNode.dispose();
    _varsityNameFocusNode.dispose(); // নতুন
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _varsityNameController.dispose(); // নতুন
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _createAccount() async {
    // Validation checks
    if (_fullNameController.text.trim().isEmpty) {
      _showError('Please enter your full name');
      return;
    }

    if (_emailController.text.trim().isEmpty) {
      _showError('Please enter your email');
      return;
    }

    if (!_isValidEmail(_emailController.text.trim())) {
      _showError('Please enter a valid university email');
      return;
    }

    if (_phoneController.text.trim().isEmpty) {
      _showError('Please enter your phone number');
      return;
    }

    // ✅ University Name validation (mandatory)
    if (_varsityNameController.text.trim().isEmpty) {
      _showError('Please enter your university name');
      return;
    }

    if (_passwordController.text.isEmpty) {
      _showError('Please enter your password');
      return;
    }

    if (_passwordController.text.length < 6) {
      _showError('Password must be at least 6 characters');
      return;
    }

    if (!_isPasswordStrong(_passwordController.text)) {
      _showError(
          'Password must contain at least one uppercase letter and one number');
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      _showError('Passwords do not match');
      return;
    }

    if (!agreeTerms) {
      _showError('Please accept Terms and Privacy Policy');
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      User? user = await _auth.signUpWithEmailPassword(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      if (user != null) {
        // ✅ Save user data with university name
        await _userService.saveUserToFirestoreWithRole(
          _fullNameController.text.trim(),
          _emailController.text.trim(),
          _phoneController.text.trim(),
          selectedRole,
          additionalData: {
            'varsityName': _varsityNameController.text.trim(),
          },
        );

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Account created successfully!'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );

          String route = '/home';
          if (selectedRole == 'vendor') {
            route = '/vendor-dashboard';
          } else if (selectedRole == 'delivery') {
            route = '/delivery-dashboard';
          }

          Navigator.pushReplacementNamed(context, route);
        }
      }
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'weak-password':
          message = 'The password provided is too weak.';
          break;
        case 'email-already-in-use':
          message = 'An account already exists for that email.';
          break;
        case 'invalid-email':
          message = 'Please enter a valid email address.';
          break;
        default:
          message = e.message ?? 'Registration failed';
      }
      _showError(message);
    } catch (e) {
      print('Error: $e');
      _showError('Something went wrong. Try again.');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  bool _isPasswordStrong(String password) {
    return password.length >= 6 &&
        password.contains(RegExp(r'[A-Z]')) &&
        password.contains(RegExp(r'[0-9]'));
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Responsive Screen Size Check
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1200;

    // Responsive Dimensions
    final headerHeight = isSmallScreen ? 70.0 : (isTablet ? 80.0 : 86.0);
    final headerIconSize = isSmallScreen ? 24.0 : (isTablet ? 26.0 : 28.0);
    final headerLogoSize = isSmallScreen ? 38.0 : (isTablet ? 42.0 : 46.0);
    final headerLogoIconSize = isSmallScreen ? 18.0 : (isTablet ? 20.0 : 22.0);
    final headerTitleSize = isSmallScreen ? 22.0 : (isTablet ? 24.0 : 26.0);

    final formPadding = isSmallScreen ? 20.0 : (isTablet ? 24.0 : 28.0);
    final titleSize = isSmallScreen ? 26.0 : (isTablet ? 28.0 : 30.0);
    final subtitleSize = isSmallScreen ? 14.0 : (isTablet ? 15.0 : 16.0);
    final sectionTitleSize = isSmallScreen ? 16.0 : (isTablet ? 17.0 : 18.0);

    final fieldHeight = isSmallScreen ? 62.0 : (isTablet ? 68.0 : 74.0);
    final fieldRadius = isSmallScreen ? 16.0 : (isTablet ? 18.0 : 20.0);

    final buttonHeight = isSmallScreen ? 56.0 : (isTablet ? 60.0 : 66.0);
    final buttonFontSize = isSmallScreen ? 18.0 : (isTablet ? 19.0 : 20.0);

    final roleCardPadding = isSmallScreen ? 14.0 : (isTablet ? 16.0 : 18.0);
    final roleIconSize = isSmallScreen ? 26.0 : (isTablet ? 28.0 : 30.0);
    final roleIconContainerSize =
        isSmallScreen ? 48.0 : (isTablet ? 52.0 : 56.0);
    final roleTitleSize = isSmallScreen ? 17.0 : (isTablet ? 18.0 : 19.0);
    final roleSubtitleSize = isSmallScreen ? 13.0 : (isTablet ? 14.0 : 15.0);

    final spacingSmall = isSmallScreen ? 8.0 : (isTablet ? 10.0 : 12.0);
    final spacingMedium = isSmallScreen ? 18.0 : (isTablet ? 20.0 : 22.0);
    final spacingLarge = isSmallScreen ? 24.0 : (isTablet ? 28.0 : 32.0);
    final spacingXLarge = isSmallScreen ? 30.0 : (isTablet ? 34.0 : 38.0);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header with Cross button left and logo center
              Container(
                height: headerHeight,
                padding:
                    EdgeInsets.symmetric(horizontal: isSmallScreen ? 16 : 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    bottom: BorderSide(
                      color: Color(0xFFEAEAEA),
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Close (Cross) Button
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.close,
                        color: primaryGreen,
                        size: headerIconSize,
                      ),
                    ),
                    // Logo in Center
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: headerLogoSize - 8,
                          height: headerLogoSize - 8,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF7EF),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.restaurant,
                            size: headerLogoIconSize,
                            color: lightGreen,
                          ),
                        ),
                        SizedBox(width: spacingSmall),
                        Text(
                          "CampusEats",
                          style: TextStyle(
                            fontSize: headerTitleSize,
                            fontWeight: FontWeight.w700,
                            color: primaryGreen,
                          ),
                        ),
                      ],
                    ),
                    // Empty SizedBox to balance the row
                    SizedBox(width: headerIconSize),
                  ],
                ),
              ),

              // Form
              Padding(
                padding: EdgeInsets.all(formPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: titleSize,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: spacingSmall),
                    Text(
                      "Join your campus food network",
                      style: TextStyle(
                        fontSize: subtitleSize,
                        color: const Color(0xFF444444),
                      ),
                    ),

                    SizedBox(height: spacingXLarge),

                    // Full Name Field
                    _buildFloatingTextField(
                      icon: Icons.person_outline,
                      labelText: "Full Name",
                      controller: _fullNameController,
                      focusNode: _fullNameFocusNode,
                      fieldHeight: fieldHeight,
                      fieldRadius: fieldRadius,
                      isSmallScreen: isSmallScreen,
                    ),

                    SizedBox(height: spacingMedium),

                    // Email Field
                    _buildFloatingTextField(
                      icon: Icons.mail_outline,
                      labelText: "Email",
                      controller: _emailController,
                      focusNode: _emailFocusNode,
                      fieldHeight: fieldHeight,
                      fieldRadius: fieldRadius,
                      isSmallScreen: isSmallScreen,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    SizedBox(height: spacingSmall),

                    Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Text(
                        "Use your university email for verification",
                        style: TextStyle(
                          fontSize: isSmallScreen ? 11 : 13,
                          color: const Color(0xFF666666),
                        ),
                      ),
                    ),

                    SizedBox(height: spacingMedium),

                    // Phone Field
                    _buildFloatingTextField(
                      icon: Icons.phone_outlined,
                      labelText: "Phone",
                      controller: _phoneController,
                      focusNode: _phoneFocusNode,
                      fieldHeight: fieldHeight,
                      fieldRadius: fieldRadius,
                      isSmallScreen: isSmallScreen,
                      keyboardType: TextInputType.phone,
                    ),

                    SizedBox(height: spacingMedium),

                    // ✅ NEW: University Name Field (Mandatory)
                    _buildFloatingTextField(
                      icon: Icons.school_outlined,
                      labelText: "University Name",
                      controller: _varsityNameController,
                      focusNode: _varsityNameFocusNode,
                      fieldHeight: fieldHeight,
                      fieldRadius: fieldRadius,
                      isSmallScreen: isSmallScreen,
                    ),

                    SizedBox(height: spacingLarge),

                    // Password Field
                    _buildFloatingPasswordField(
                      labelText: "Password",
                      controller: _passwordController,
                      focusNode: _passwordFocusNode,
                      obscureText: obscurePassword,
                      fieldHeight: fieldHeight,
                      fieldRadius: fieldRadius,
                      isSmallScreen: isSmallScreen,
                      onToggle: () {
                        setState(() {
                          obscurePassword = !obscurePassword;
                        });
                      },
                    ),

                    SizedBox(height: spacingLarge),

                    // Confirm Password Field
                    _buildFloatingPasswordField(
                      labelText: "Confirm Password",
                      controller: _confirmPasswordController,
                      focusNode: _confirmPasswordFocusNode,
                      obscureText: obscureConfirmPassword,
                      fieldHeight: fieldHeight,
                      fieldRadius: fieldRadius,
                      isSmallScreen: isSmallScreen,
                      onToggle: () {
                        setState(() {
                          obscureConfirmPassword = !obscureConfirmPassword;
                        });
                      },
                    ),

                    SizedBox(height: spacingXLarge + 4),

                    Text(
                      "I want to join as",
                      style: TextStyle(
                        fontSize: sectionTitleSize,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    SizedBox(height: spacingMedium),

                    _roleCard(
                      role: 'student',
                      title: 'Student',
                      subtitle: 'Order food from campus\nrestaurants',
                      icon: Icons.school_outlined,
                      selected: selectedRole == 'student',
                      roleCardPadding: roleCardPadding,
                      roleIconContainerSize: roleIconContainerSize,
                      roleIconSize: roleIconSize,
                      roleTitleSize: roleTitleSize,
                      roleSubtitleSize: roleSubtitleSize,
                      isSmallScreen: isSmallScreen,
                    ),

                    SizedBox(height: spacingMedium),

                    _roleCard(
                      role: 'vendor',
                      title: 'Vendor',
                      subtitle: 'Sell food from your shop',
                      icon: Icons.storefront_outlined,
                      badge: 'BUSINESS VERIFICATION\nREQUIRED',
                      selected: selectedRole == 'vendor',
                      roleCardPadding: roleCardPadding,
                      roleIconContainerSize: roleIconContainerSize,
                      roleIconSize: roleIconSize,
                      roleTitleSize: roleTitleSize,
                      roleSubtitleSize: roleSubtitleSize,
                      isSmallScreen: isSmallScreen,
                    ),

                    SizedBox(height: spacingMedium),

                    _roleCard(
                      role: 'delivery',
                      title: 'Delivery\nBoy',
                      subtitle: 'Deliver food to fellow students',
                      icon: Icons.pedal_bike_outlined,
                      badge: 'STUDENT ID\nREQUIRED',
                      selected: selectedRole == 'delivery',
                      roleCardPadding: roleCardPadding,
                      roleIconContainerSize: roleIconContainerSize,
                      roleIconSize: roleIconSize,
                      roleTitleSize: roleTitleSize,
                      roleSubtitleSize: roleSubtitleSize,
                      isSmallScreen: isSmallScreen,
                    ),

                    SizedBox(height: spacingLarge),

                    // Terms and Conditions
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Transform.scale(
                          scale: isSmallScreen ? 0.9 : 1.0,
                          child: Checkbox(
                            value: agreeTerms,
                            onChanged: (v) {
                              setState(() {
                                agreeTerms = v!;
                              });
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            activeColor: primaryGreen,
                          ),
                        ),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: isSmallScreen ? 13 : 15,
                                color: Colors.black87,
                              ),
                              children: [
                                const TextSpan(text: 'I agree to the '),
                                TextSpan(
                                  text: 'Terms of Service',
                                  style: TextStyle(
                                    color: primaryGreen,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const TextSpan(text: ' and '),
                                TextSpan(
                                  text: 'Privacy Policy',
                                  style: TextStyle(
                                    color: primaryGreen,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: spacingLarge),

                    // Sign Up Button
                    SizedBox(
                      width: double.infinity,
                      height: buttonHeight,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _createAccount,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryGreen,
                          elevation: 4,
                          shadowColor: Colors.black26,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(fieldRadius),
                          ),
                        ),
                        child: isLoading
                            ? SizedBox(
                                height: isSmallScreen ? 22 : 24,
                                width: isSmallScreen ? 22 : 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: isSmallScreen ? 2 : 2.5,
                                ),
                              )
                            : Text(
                                "Sign Up",
                                style: TextStyle(
                                  fontSize: buttonFontSize,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),

                    SizedBox(height: spacingLarge),

                    // Login Link
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: isSmallScreen ? 14 : 16,
                              color: Colors.black87,
                            ),
                            children: [
                              const TextSpan(
                                text: "Already have an account? ",
                              ),
                              TextSpan(
                                text: "Login",
                                style: TextStyle(
                                  color: primaryGreen,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: isSmallScreen ? 24 : 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingTextField({
    required IconData icon,
    required String labelText,
    required TextEditingController controller,
    required FocusNode focusNode,
    required double fieldHeight,
    required double fieldRadius,
    required bool isSmallScreen,
    TextInputType? keyboardType,
  }) {
    final isFocused = focusNode.hasFocus;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: fieldHeight,
          decoration: BoxDecoration(
            color: const Color(0xFFF1F1F1),
            borderRadius: BorderRadius.circular(fieldRadius),
            border: Border.all(
              color: isFocused ? primaryGreen : Colors.transparent,
              width: isFocused ? 1.8 : 0,
            ),
            boxShadow: isFocused
                ? [
                    BoxShadow(
                      color: primaryGreen.withOpacity(0.15),
                      blurRadius: 8,
                      spreadRadius: 1,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            keyboardType: keyboardType,
            style: TextStyle(
              fontSize: isSmallScreen ? 15 : 16,
              color: Colors.black87,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              prefixIcon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  icon,
                  key: ValueKey(isFocused),
                  color: isFocused ? primaryGreen : const Color(0xFF768176),
                  size: isSmallScreen ? 22 : 24,
                ),
              ),
              labelText: labelText,
              labelStyle: TextStyle(
                color: isFocused ? primaryGreen : const Color(0xFF768176),
                fontSize: isSmallScreen ? 14 : 15,
                fontWeight: isFocused ? FontWeight.w600 : FontWeight.w500,
              ),
              floatingLabelBehavior: FloatingLabelBehavior.auto,
              contentPadding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 16 : 18,
                vertical: isSmallScreen ? 18 : 20,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingPasswordField({
    required String labelText,
    required TextEditingController controller,
    required FocusNode focusNode,
    required bool obscureText,
    required double fieldHeight,
    required double fieldRadius,
    required bool isSmallScreen,
    required VoidCallback onToggle,
  }) {
    final isFocused = focusNode.hasFocus;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: fieldHeight,
          decoration: BoxDecoration(
            color: const Color(0xFFF1F1F1),
            borderRadius: BorderRadius.circular(fieldRadius),
            border: Border.all(
              color: isFocused ? primaryGreen : Colors.transparent,
              width: isFocused ? 1.8 : 0,
            ),
            boxShadow: isFocused
                ? [
                    BoxShadow(
                      color: primaryGreen.withOpacity(0.15),
                      blurRadius: 8,
                      spreadRadius: 1,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            obscureText: obscureText,
            style: TextStyle(
              fontSize: isSmallScreen ? 15 : 16,
              color: Colors.black87,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              prefixIcon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  Icons.lock_outline,
                  key: ValueKey(isFocused),
                  color: isFocused ? primaryGreen : const Color(0xFF768176),
                  size: isSmallScreen ? 22 : 24,
                ),
              ),
              labelText: labelText,
              labelStyle: TextStyle(
                color: isFocused ? primaryGreen : const Color(0xFF768176),
                fontSize: isSmallScreen ? 14 : 15,
                fontWeight: isFocused ? FontWeight.w600 : FontWeight.w500,
              ),
              floatingLabelBehavior: FloatingLabelBehavior.auto,
              contentPadding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 16 : 18,
                vertical: isSmallScreen ? 18 : 20,
              ),
              suffixIcon: IconButton(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    obscureText
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    key: ValueKey(obscureText),
                    color: const Color(0xFF768176),
                    size: isSmallScreen ? 20 : 22,
                  ),
                ),
                onPressed: onToggle,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _roleCard({
    required String role,
    required String title,
    required String subtitle,
    required IconData icon,
    String? badge,
    required bool selected,
    required double roleCardPadding,
    required double roleIconContainerSize,
    required double roleIconSize,
    required double roleTitleSize,
    required double roleSubtitleSize,
    required bool isSmallScreen,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = role;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.all(roleCardPadding),
        decoration: BoxDecoration(
          color: selected
              ? primaryGreen.withOpacity(0.1)
              : const Color(0xFFF4F4F4),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? primaryGreen : const Color(0xFFDADADA),
            width: selected ? 2 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: primaryGreen.withOpacity(0.1),
                    blurRadius: 6,
                    spreadRadius: 1,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            Container(
              width: roleIconContainerSize,
              height: roleIconContainerSize,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: selected ? primaryGreen : const Color(0xFF3F4C3F),
                size: roleIconSize,
              ),
            ),
            SizedBox(width: isSmallScreen ? 12 : 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: roleTitleSize,
                          fontWeight: FontWeight.w700,
                          color: selected ? primaryGreen : Colors.black87,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (badge != null)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: isSmallScreen ? 8 : 10,
                            vertical: isSmallScreen ? 4 : 5,
                          ),
                          decoration: BoxDecoration(
                            color: lightGreen,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            badge,
                            style: TextStyle(
                              fontSize: isSmallScreen ? 8 : 9,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: roleSubtitleSize,
                      color: const Color(0xFF555555),
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  Icons.check_circle,
                  key: ValueKey(selected),
                  color: primaryGreen,
                  size: isSmallScreen ? 24 : 28,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
