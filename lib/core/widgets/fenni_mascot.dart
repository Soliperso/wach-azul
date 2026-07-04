import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Fenni's moods — one mascot, reused everywhere so the character stays
/// consistent (PRD §5: design once, use everywhere).
enum FenniMood { happy, cheering, listening, sleepy }

/// Fenni the fennec fox 🦊 — the app's guide, drawn from simple shapes so
/// it stays crisp at any size until a commissioned character replaces it.
class FenniMascot extends StatelessWidget {
  const FenniMascot({super.key, this.size = 120, this.mood = FenniMood.happy});

  final double size;
  final FenniMood mood;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _FenniPainter(mood),
    );
  }
}

class _FenniPainter extends CustomPainter {
  const _FenniPainter(this.mood);

  final FenniMood mood;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final fur = Paint()..color = AppColors.amazighYellow;
    final furDark = Paint()..color = AppColors.amazighYellowDark;
    final innerEar = Paint()..color = AppColors.terracottaTint;
    final ink = Paint()..color = AppColors.ink;
    final snout = Paint()..color = AppColors.sand;

    // Oversized ears — the fennec's signature.
    final leftEar = Path()
      ..moveTo(w * 0.14, h * 0.52)
      ..quadraticBezierTo(w * 0.02, h * 0.10, w * 0.30, h * 0.02)
      ..quadraticBezierTo(w * 0.46, h * 0.14, w * 0.44, h * 0.42)
      ..close();
    final rightEar = Path()
      ..moveTo(w * 0.86, h * 0.52)
      ..quadraticBezierTo(w * 0.98, h * 0.10, w * 0.70, h * 0.02)
      ..quadraticBezierTo(w * 0.54, h * 0.14, w * 0.56, h * 0.42)
      ..close();
    canvas.drawPath(leftEar, furDark);
    canvas.drawPath(rightEar, furDark);

    final leftInner = Path()
      ..moveTo(w * 0.20, h * 0.46)
      ..quadraticBezierTo(w * 0.12, h * 0.16, w * 0.29, h * 0.09)
      ..quadraticBezierTo(w * 0.38, h * 0.18, w * 0.37, h * 0.40)
      ..close();
    final rightInner = Path()
      ..moveTo(w * 0.80, h * 0.46)
      ..quadraticBezierTo(w * 0.88, h * 0.16, w * 0.71, h * 0.09)
      ..quadraticBezierTo(w * 0.62, h * 0.18, w * 0.63, h * 0.40)
      ..close();
    canvas.drawPath(leftInner, innerEar);
    canvas.drawPath(rightInner, innerEar);

    // Head.
    final headCenter = Offset(w * 0.5, h * 0.62);
    canvas.drawOval(
      Rect.fromCenter(center: headCenter, width: w * 0.72, height: h * 0.62),
      fur,
    );

    // Snout patch.
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.76),
        width: w * 0.34,
        height: h * 0.24,
      ),
      snout,
    );

    // Eyes.
    final eyeY = h * 0.58;
    if (mood == FenniMood.sleepy || mood == FenniMood.listening) {
      // Closed eyes: gentle arcs.
      final stroke = Paint()
        ..color = AppColors.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.035
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(w * 0.36, eyeY),
          width: w * 0.13,
          height: h * 0.09,
        ),
        0.3,
        2.5,
        false,
        stroke,
      );
      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(w * 0.64, eyeY),
          width: w * 0.13,
          height: h * 0.09,
        ),
        0.3,
        2.5,
        false,
        stroke,
      );
    } else {
      canvas.drawCircle(Offset(w * 0.36, eyeY), w * 0.045, ink);
      canvas.drawCircle(Offset(w * 0.64, eyeY), w * 0.045, ink);
    }

    // Nose.
    canvas.drawCircle(Offset(w * 0.5, h * 0.72), w * 0.035, ink);

    // Mouth.
    final mouth = Paint()
      ..color = AppColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.03
      ..strokeCap = StrokeCap.round;
    if (mood == FenniMood.cheering) {
      // Open happy mouth.
      final open = Path()
        ..moveTo(w * 0.42, h * 0.79)
        ..quadraticBezierTo(w * 0.5, h * 0.90, w * 0.58, h * 0.79)
        ..close();
      canvas.drawPath(open, Paint()..color = AppColors.terracotta);
    } else {
      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(w * 0.5, h * 0.79),
          width: w * 0.16,
          height: h * 0.08,
        ),
        0.4,
        2.3,
        false,
        mouth,
      );
    }
  }

  @override
  bool shouldRepaint(_FenniPainter oldDelegate) => oldDelegate.mood != mood;
}
