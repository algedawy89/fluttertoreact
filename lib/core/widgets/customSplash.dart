import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Splash screen متحرك للمطعم - بدون أي ملفات خارجية (Lottie/SVG/GIF)
/// كل الرسم والحركة native بـ Flutter عبر CustomPainter + AnimationController
class RestaurantSplashScreen extends StatefulWidget {
  final Widget nextScreen;
  const RestaurantSplashScreen({super.key, required this.nextScreen});

  @override
  State<RestaurantSplashScreen> createState() => _RestaurantSplashScreenState();
}

class _RestaurantSplashScreenState extends State<RestaurantSplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _controller;

  // نسبة زمنية لكل مرحلة من الحركة (0.0 -> 1.0 من المدة الكلية)
  late final Animation<double> _domeAnim;
  late final Animation<double> _leafAnim;
  late final Animation<double> _bar1Anim;
  late final Animation<double> _bar2Anim;
  late final Animation<double> _bar3Anim;
  late final Animation<double> _titleAnim;
  late final Animation<double> _lineAnim;
  late final Animation<double> _subtitleAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );

    _domeAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.38, curve: Curves.elasticOut),
    );
    _leafAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.20, 0.50, curve: Curves.easeOutBack),
    );
    _bar1Anim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 0.50, curve: Curves.easeOut),
    );
    _bar2Anim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.42, 0.58, curve: Curves.easeOut),
    );
    _bar3Anim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.48, 0.65, curve: Curves.easeOut),
    );
    _titleAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.55, 0.75, curve: Curves.easeOut),
    );
    _lineAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.72, 0.85, curve: Curves.easeOut),
    );
    _subtitleAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.80, 1.0, curve: Curves.easeOut),
    );

    _controller.forward();

    // بعد انتهاء الأنيميشن + وقت انتظار بسيط -> ينتقل للشاشة التالية
    Future.delayed(const Duration(milliseconds: 3200), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => widget.nextScreen,
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 240,
                  height: 240,
                  child: CustomPaint(
                    painter: _LogoPainter(
                      domeProgress: _domeAnim.value,
                      leafProgress: _leafAnim.value,
                      bar1Progress: _bar1Anim.value,
                      bar2Progress: _bar2Anim.value,
                      bar3Progress: _bar3Anim.value,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Opacity(
                  opacity: _titleAnim.value.clamp(0.0, 1.0),
                  child: Transform.translate(
                    offset: Offset(0, 12 * (1 - _titleAnim.value)),
                    child: const Text(
                      'مطاعم القرموشي',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0B3D7A),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ClipRect(
                  child: Align(
                    alignment: Alignment.center,
                    widthFactor: _lineAnim.value.clamp(0.0, 1.0),
                    child: Container(
                      width: 180,
                      height: 6,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E7D4F),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Opacity(
                  opacity: _subtitleAnim.value.clamp(0.0, 1.0),
                  child: Transform.translate(
                    offset: Offset(0, 10 * (1 - _subtitleAnim.value)),
                    child: const Text(
                      'للفول والجرة والتميز',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5A2D0C),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  final double domeProgress;
  final double leafProgress;
  final double bar1Progress;
  final double bar2Progress;
  final double bar3Progress;

  _LogoPainter({
    required this.domeProgress,
    required this.leafProgress,
    required this.bar1Progress,
    required this.bar2Progress,
    required this.bar3Progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // ---- القبة (Dome) ----
    if (domeProgress > 0) {
      canvas.save();
      final scale = domeProgress.clamp(0.0, 1.3);
      canvas.translate(w / 2, h * 0.62);
      canvas.scale(scale);
      canvas.translate(-w / 2, -h * 0.62);

      final domePaint = Paint()..color = const Color(0xFF2E7D4F);
      final domeOuter = Path()
        ..moveTo(w * 0.20, h * 0.55)
        ..quadraticBezierTo(w * 0.20, h * 0.23, w * 0.50, h * 0.23)
        ..quadraticBezierTo(w * 0.80, h * 0.23, w * 0.80, h * 0.55)
        ..close();
      canvas.drawPath(domeOuter, domePaint);

      final innerPaint = Paint()..color = const Color(0xFFF5F8F4);
      final domeInner = Path()
        ..moveTo(w * 0.25, h * 0.53)
        ..quadraticBezierTo(w * 0.25, h * 0.28, w * 0.50, h * 0.28)
        ..quadraticBezierTo(w * 0.75, h * 0.28, w * 0.75, h * 0.53)
        ..close();
      canvas.drawPath(domeInner, innerPaint);

      final basePaint = Paint()..color = const Color(0xFF2E7D4F);
      final baseRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.18, h * 0.545, w * 0.64, h * 0.05),
        const Radius.circular(6),
      );
      canvas.drawRRect(baseRect, basePaint);

      canvas.restore();
    }

    // ---- الورقة (Leaf) ----
    if (leafProgress > 0) {
      canvas.save();
      final leafOrigin = Offset(w * 0.36, h * 0.30);
      canvas.translate(leafOrigin.dx, leafOrigin.dy);
      canvas.scale(leafProgress.clamp(0.0, 1.0));
      canvas.rotate((1 - leafProgress) * -0.5);
      canvas.translate(-leafOrigin.dx, -leafOrigin.dy);

      final leafPaint = Paint()..color = const Color(0xFF4CAF6E);
      final leafPath = Path()
        ..moveTo(w * 0.36, h * 0.31)
        ..cubicTo(w * 0.30, h * 0.26, w * 0.29, h * 0.18, w * 0.33, h * 0.13)
        ..cubicTo(w * 0.37, h * 0.18, w * 0.39, h * 0.26, w * 0.36, h * 0.31)
        ..close();
      canvas.drawPath(leafPath, leafPaint);

      final stemPaint = Paint()
        ..color = const Color(0xFF3A9B5C)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round;
      final stemPath = Path()
        ..moveTo(w * 0.36, h * 0.31)
        ..cubicTo(w * 0.39, h * 0.24, w * 0.36, h * 0.15, w * 0.30, h * 0.12);
      canvas.drawPath(stemPath, stemPaint);

      canvas.restore();
    }

    // ---- إشارات الواي فاي (الأقواس) ----
    final barPaint = Paint()
      ..color = const Color(0xFF2E7D4F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    void drawArc(double progress, double dy, double radius) {
      if (progress <= 0) return;
      canvas.save();
      canvas.translate(0, 0);
      final center = Offset(w * 0.62, h * 0.44 - dy);
      final rect = Rect.fromCircle(center: center, radius: radius);
      canvas.drawArc(
        rect,
        math.pi + 0.5,
        math.pi - 1.0,
        false,
        barPaint..color = barPaint.color.withOpacity(progress.clamp(0.0, 1.0)),
      );
      canvas.restore();
    }

    drawArc(bar1Progress, 0, 14);
    drawArc(bar2Progress, 20, 24);
    drawArc(bar3Progress, 40, 34);
  }

  @override
  bool shouldRepaint(covariant _LogoPainter oldDelegate) {
    return oldDelegate.domeProgress != domeProgress ||
        oldDelegate.leafProgress != leafProgress ||
        oldDelegate.bar1Progress != bar1Progress ||
        oldDelegate.bar2Progress != bar2Progress ||
        oldDelegate.bar3Progress != bar3Progress;
  }
}