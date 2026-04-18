import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../widgets/app_text_field.dart';
import '../widgets/amber_button.dart';
import '../widgets/loading_overlay.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _otpController = TextEditingController();
  late AnimationController _headerController;
  late Animation<double> _headerSlideAnimation;

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
    _headerSlideAnimation = Tween<double>(begin: -30.0, end: 0.0).animate(
      CurvedAnimation(parent: _headerController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _otpController.dispose();
    _headerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthViewModel>(
      builder: (context, vm, child) {
        return LoadingOverlay(
          isLoading: vm.isLoading,
          message: 'Logging in...',
          child: Scaffold(
            body: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.primaryPurpleDark,
                    AppColors.backgroundDark,
                  ],
                ),
              ),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildHeader(),
                      _buildLoginCard(vm),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return AnimatedBuilder(
      animation: _headerSlideAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _headerSlideAnimation.value),
          child: child,
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        child: Column(
          children: [
            // Logo
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'PLAY',
                    style: GoogleFonts.outfit(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  TextSpan(
                    text: 'CRYPTO',
                    style: GoogleFonts.outfit(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: AppColors.amber,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  TextSpan(
                    text: '365',
                    style: GoogleFonts.outfit(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: AppColors.amberLight,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Your Premium Crypto Gaming Platform',
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: AppColors.textSecondary,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginCard(AuthViewModel vm) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      decoration: BoxDecoration(
        color: const Color(0xFF260040),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.primaryPurpleLight.withOpacity(0.4),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.amber.withOpacity(0.08),
            blurRadius: 30,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'Login',
              style: GoogleFonts.outfit(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 20),

            // Tab switcher
            _buildTabSwitcher(vm),
            const SizedBox(height: 28),

            // Form fields
            if (vm.loginTabIndex == 0) ...[
              // Password login
              _buildUsernameField(),
              const SizedBox(height: 16),
              _buildPasswordField(vm),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.amber,
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 36),
                  ),
                  child: Text(
                    'Forgot Password?',
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      color: AppColors.amber,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ] else ...[
              // OTP login
              _buildUsernameField(label: 'Mobile Number'),
              const SizedBox(height: 16),
              AppTextField(
                controller: _otpController,
                label: 'OTP',
                hint: 'Enter OTP',
                keyboardType: TextInputType.number,
                icon: Icons.lock_clock_outlined,
                suffixWidget: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Send OTP',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: AppColors.amber,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],

            const SizedBox(height: 12),

            // Error message
            if (vm.errorMessage != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.error.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline,
                        color: AppColors.error, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        vm.errorMessage!,
                        style: GoogleFonts.outfit(
                          fontSize: 13,
                          color: AppColors.error,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Login Button
            AmberButton(
              label: vm.loginTabIndex == 0 ? 'Login' : 'Verify OTP',
              isLoading: vm.isLoading,
              onPressed: () => _handleLogin(vm),
            ),
            const SizedBox(height: 20),

            // Register CTA
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account? ",
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    vm.reset();
                    Navigator.pushNamed(context, AppRoutes.register);
                  },
                  child: Text(
                    'Register',
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      color: AppColors.amber,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabSwitcher(AuthViewModel vm) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundDark.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primaryPurpleLight.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          _buildTab('Login with Password', 0, vm),
          _buildTab('Login with OTP', 1, vm),
        ],
      ),
    );
  }

  Widget _buildTab(String label, int index, AuthViewModel vm) {
    final isSelected = vm.loginTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => vm.setLoginTab(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryPurple : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUsernameField({String? label}) {
    return AppTextField(
      controller: _usernameController,
      label: label ?? 'Mobile or Email',
      hint: label != null
          ? 'Enter ${label.toLowerCase()}'
          : 'Enter mobile or email',
      keyboardType: TextInputType.emailAddress,
      icon: Icons.mail_outline,
    );
  }

  Widget _buildPasswordField(AuthViewModel vm) {
    return AppTextField(
      controller: _passwordController,
      label: 'Password',
      hint: 'Please enter your password',
      icon: Icons.lock_outline,
      isPassword: true,
      isPasswordVisible: vm.isPasswordVisible,
      onToggleVisibility: vm.togglePasswordVisibility,
    );
  }

  Future<void> _handleLogin(AuthViewModel vm) async {
    vm.clearError();
    final success = await vm.login(
      usernameOrEmail: _usernameController.text.trim(),
      password: _passwordController.text,
    );
    if (success && mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }
}
