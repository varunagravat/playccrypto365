import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';
import '../../core/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _glowController;
  late AnimationController _fadeController;
  late AnimationController _scaleController;

  late Animation<double> _rotationAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Rotation controller for the spinning arc
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _rotationAnimation = CurvedAnimation(
      parent: _rotationController,
      curve: Curves.decelerate,
    );

    // Glow pulse controller
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _glowAnimation = Tween<double>(begin: 8.0, end: 20.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    // Fade in controller for logo
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    // Scale pulse for the circle
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _scaleAnimation = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    _startAnimation();
  }

  Future<void> _startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _scaleController.forward();
    _rotationController.forward();
    await Future.delayed(const Duration(milliseconds: 400));
    _fadeController.forward();

    // Navigate after animation completes
    await Future.delayed(const Duration(milliseconds: 2800));
    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _glowController.dispose();
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.2,
            colors: [
              Color(0xFF3D0066),
              Color(0xFF1A0030),
            ],
          ),
        ),
        child: Center(
          child: AnimatedBuilder(
            animation: Listenable.merge([
              _rotationAnimation,
              _glowAnimation,
              _fadeAnimation,
              _scaleAnimation,
            ]),
            builder: (context, child) {
              return ScaleTransition(
                scale: _scaleAnimation,
                child: SizedBox(
                  width: 220,
                  height: 220,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Outer glow ring (static)
                      Container(
                        width: 220,
                        height: 220,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.amber
                                  .withOpacity(0.15 + _glowAnimation.value * 0.005),
                              blurRadius: _glowAnimation.value * 2.5,
                              spreadRadius: _glowAnimation.value * 0.5,
                            ),
                          ],
                        ),
                      ),

                      // Dark filled circle (background of loader)
                      Container(
                        width: 200,
                        height: 200,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF2D004D),
                        ),
                      ),

                      // Spinning arc painted with custom painter
                      SizedBox(
                        width: 206,
                        height: 206,
                        child: CustomPaint(
                          painter: _ArcPainter(
                            progress: _rotationAnimation.value,
                            glowRadius: _glowAnimation.value,
                          ),
                        ),
                      ),

                      // Logo text center
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: _buildLogoText(),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLogoText() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'PLAY',
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 1.0,
                ),
              ),
              TextSpan(
                text: 'CRYPTO',
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: AppColors.amber,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
        Text(
          '365',
          style: GoogleFonts.outfit(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.amberLight,
            letterSpacing: 3.0,
          ),
        ),
      ],
    );
  }
}

class _ArcPainter extends CustomPainter {
  final double progress;
  final double glowRadius;

  _ArcPainter({required this.progress, required this.glowRadius});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 3;

    // Background ring (dim)
    final bgPaint = Paint()
      ..color = AppColors.primaryPurpleLight.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    // Sweep arc (amber glow)
    final sweepAngle = progress * 2 * math.pi * 0.95;

    // Glow paint
    final glowPaint = Paint()
      ..shader = SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: sweepAngle - math.pi / 2,
        colors: const [
          Color(0xFFFF8C00),
          Color(0xFFFFBB00),
          Color(0xFFFFD140),
        ],
      ).createShader(
        Rect.fromCircle(center: center, radius: radius),
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, glowRadius / 2);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      glowPaint,
    );

    // Solid arc on top
    final arcPaint = Paint()
      ..shader = SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: sweepAngle - math.pi / 2,
        colors: const [
          Color(0xFFFF8C00),
          Color(0xFFFFBB00),
          Color(0xFFFFD140),
        ],
      ).createShader(
        Rect.fromCircle(center: center, radius: radius),
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      arcPaint,
    );

    // Bright dot at the tip of the arc
    if (progress > 0.05) {
      final tipAngle = sweepAngle - math.pi / 2;
      final tipX = center.dx + radius * math.cos(tipAngle);
      final tipY = center.dy + radius * math.sin(tipAngle);

      final dotPaint = Paint()
        ..color = const Color(0xFFFFD140)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
      canvas.drawCircle(Offset(tipX, tipY), 5, dotPaint);

      final dotSolidPaint = Paint()..color = Colors.white;
      canvas.drawCircle(Offset(tipX, tipY), 2.5, dotSolidPaint);
    }
  }

  @override
  bool shouldRepaint(_ArcPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.glowRadius != glowRadius;
  }
}
