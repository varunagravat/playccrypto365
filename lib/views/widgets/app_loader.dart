import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class AppLoader extends StatefulWidget {
  final double size;
  final double strokeWidth;
  final bool showOuterGlow;

  const AppLoader({
    super.key,
    this.size = 80,
    this.strokeWidth = 4,
    this.showOuterGlow = true,
  });

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader> with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _glowController;
  late Animation<double> _rotationAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    _rotationAnimation = CurvedAnimation(
      parent: _rotationController,
      curve: Curves.linear,
    );

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 8.0, end: 16.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_rotationAnimation, _glowAnimation]),
      builder: (context, child) {
        return SizedBox(
          width: widget.size * 1.2,
          height: widget.size * 1.2,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (widget.showOuterGlow)
                Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.amber.withOpacity(0.1 + _glowAnimation.value * 0.005),
                        blurRadius: _glowAnimation.value * 1.5,
                        spreadRadius: _glowAnimation.value * 0.2,
                      ),
                    ],
                  ),
                ),
              SizedBox(
                width: widget.size,
                height: widget.size,
                child: CustomPaint(
                  painter: _ArcPainter(
                    progress: _rotationAnimation.value,
                    glowRadius: _glowAnimation.value,
                    strokeWidth: widget.strokeWidth,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ArcPainter extends CustomPainter {
  final double progress;
  final double glowRadius;
  final double strokeWidth;

  _ArcPainter({
    required this.progress,
    required this.glowRadius,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - strokeWidth;

    // Background ring
    final bgPaint = Paint()
      ..color = AppColors.primaryPurpleLight.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    // Continuous rotation
    final startAngle = progress * 2 * math.pi;
    final sweepAngle = 0.6 * 2 * math.pi; // Use a fixed sweep for the loading circle

    // Glow paint
    final glowPaint = Paint()
      ..shader = SweepGradient(
        startAngle: startAngle,
        endAngle: startAngle + sweepAngle,
        colors: const [
          Colors.transparent,
          Color(0xFFFF8C00),
          Color(0xFFFFD140),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, glowRadius / 3);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      glowPaint,
    );

    // Solid arc
    final arcPaint = Paint()
      ..shader = SweepGradient(
        startAngle: startAngle,
        endAngle: startAngle + sweepAngle,
        colors: const [
          Colors.transparent,
          Color(0xFFFF8C00),
          Color(0xFFFFD140),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      arcPaint,
    );

    // Bright tip
    final tipAngle = startAngle + sweepAngle;
    final tipX = center.dx + radius * math.cos(tipAngle);
    final tipY = center.dy + radius * math.sin(tipAngle);

    final dotPaint = Paint()
      ..color = const Color(0xFFFFD140)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
    canvas.drawCircle(Offset(tipX, tipY), strokeWidth + 1, dotPaint);

    final dotSolidPaint = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(tipX, tipY), strokeWidth / 2, dotSolidPaint);
  }

  @override
  bool shouldRepaint(_ArcPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.glowRadius != glowRadius;
  }
}
