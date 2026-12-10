import 'dart:math';
import 'package:flutter/material.dart';

/// Logo "G" Google berwarna (gambar sederhana).
/// Untuk rilis, gunakan aset resmi sesuai panduan branding Google.
class GoogleLogo extends StatelessWidget {
  final double size;
  const GoogleLogo({super.key, this.size = 22});

  @override
  Widget build(BuildContext context) => SizedBox(width: size, height: size, child: CustomPaint(painter: _GPainter()));
}

class _GPainter extends CustomPainter {
  static const _blue = Color(0xFF4285F4), _red = Color(0xFFEA4335), _yellow = Color(0xFFFBBC05), _green = Color(0xFF34A853);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width * 0.2;
    final r = size.width / 2 - w / 2;
    final c = Offset(size.width / 2, size.height / 2);
    final rect = Rect.fromCircle(center: c, radius: r);
    void arc(Color color, double from, double to) => canvas.drawArc(
          rect,
          from * pi / 180,
          (to - from) * pi / 180,
          false,
          Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = w,
        );
    arc(_red, 205, 320);
    arc(_yellow, 135, 205);
    arc(_green, 45, 135);
    arc(_blue, -10, 45);
    canvas.drawRect(Rect.fromLTRB(c.dx, c.dy - w / 2, size.width, c.dy + w / 2), Paint()..color = _blue);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
} 