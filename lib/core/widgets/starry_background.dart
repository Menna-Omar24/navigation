import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../constants/app_colors.dart';

class StarryBackground extends StatelessWidget {
  final Widget child;

  const StarryBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: AppColors.getBackgroundGradient(),
          ),
        ),
        CustomPaint(
          painter: StarryPainter(),
          child: Container(),
        ),
        child,
      ],
    );
  }
}

class StarryPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(42);
    final paint = Paint()
      ..color = AppColors.white.withAlpha(64)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 60; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 2 + 0.5;
      canvas.drawCircle(Offset(x, y), radius, paint);
    }

    final glowPaint = Paint()
      ..color = AppColors.gradClrLeft.withAlpha(38)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 20; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 4 + 1.5;
      canvas.drawCircle(Offset(x, y), radius, glowPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
