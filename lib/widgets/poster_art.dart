import 'dart:math';
import 'package:flutter/material.dart';

/// Gambar poster hasil generate: gradasi + lingkaran lembut (tanpa file asset).
class PosterArt extends StatelessWidget {
  final List<Color> colors;
  final int seed;
  final double radius;
  final Widget? child;

  /// Path gambar di assets (opsional). Jika kosong atau file tidak ditemukan,
  /// dipakai gambar hasil generate.
  final String? image;
  const PosterArt({super.key, required this.colors, required this.seed, this.radius = 16, this.child, this.image});

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: image == null
            ? CustomPaint(painter: _ArtPainter(colors, seed), child: child ?? const SizedBox.expand())
            : Stack(fit: StackFit.expand, children: [
                Image.asset(
                  image!,
                  fit: BoxFit.cover,
                  cacheWidth: 800, // kecilkan ukuran decode agar gambar besar tidak memberatkan memori
                  errorBuilder: (_, error, __) {
                    // Pesan ini muncul di terminal bila gambar gagal dimuat (nama/lokasi file salah).
                    debugPrint('PosterArt: gagal memuat $image -> $error');
                    return CustomPaint(painter: _ArtPainter(colors, seed));
                  },
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0x00000000), Color(0x99000000)])),
                ),
                child ?? const SizedBox.shrink(),
              ]),
      );
}

class _ArtPainter extends CustomPainter {
  final List<Color> colors;
  final int seed;
  _ArtPainter(this.colors, this.seed);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..shader = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors).createShader(rect));
    final r = Random(seed);
    for (var i = 0; i < 3; i++) {
      final c = Offset(r.nextDouble() * size.width, r.nextDouble() * size.height);
      canvas.drawCircle(c, size.shortestSide * (0.25 + r.nextDouble() * 0.35), Paint()..color = Colors.white.withOpacity(0.05 + r.nextDouble() * 0.04));
    }
  }

  @override
  bool shouldRepaint(covariant _ArtPainter old) => old.seed != seed || old.colors != colors;
}