import 'package:flutter/material.dart';
import '../../core/theme/aegis_colors.dart';

/// RadialProgress — Design System Spec §5: circular ring with a centered
/// large value and a small caption below it. Used identically for Mission
/// Progress, Mission Alignment, and any other 0-100 ring display.
class RadialProgress extends StatelessWidget {
  const RadialProgress({
    required this.percent,
    required this.centerLabel,
    super.key,
    this.caption,
    this.color = AegisColors.violet400,
    this.size = 120,
    this.strokeWidth = 10,
  });

  /// 0.0 - 1.0
  final double percent;
  final String centerLabel;
  final String? caption;
  final Color color;
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: percent.clamp(0.0, 1.0)),
            duration: AegisMotion.ring,
            curve: Curves.easeOut,
            builder: (context, animatedValue, _) {
              return CustomPaint(
                size: Size(size, size),
                painter: _RingPainter(
                  percent: animatedValue,
                  color: color,
                  strokeWidth: strokeWidth,
                ),
              );
            },
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                centerLabel,
                style: const TextStyle(
                  fontFamily: 'JetBrainsMono',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AegisColors.textPrimary,
                ),
              ),
              if (caption != null)
                Text(
                  caption!,
                  style: TextStyle(fontSize: 11, color: color),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.percent,
    required this.color,
    required this.strokeWidth,
  });

  final double percent;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = AegisColors.borderSubtle
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    const startAngle = -1.5707963267948966; // -90 degrees, in radians.
    final sweepAngle = 6.283185307179586 * percent; // 2*pi * percent.

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      fillPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.percent != percent ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
