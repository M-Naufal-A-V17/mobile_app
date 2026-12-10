import 'dart:async';
import 'package:flutter/material.dart';

/// Teks hitung mundur mm:ss. [onExpired] dipanggil sekali saat waktu habis.
class Countdown extends StatefulWidget {
  final int seconds;
  final VoidCallback onExpired;
  final TextStyle? style;
  const Countdown({super.key, required this.seconds, required this.onExpired, this.style});
  @override
  State<Countdown> createState() => _CountdownState();
}

class _CountdownState extends State<Countdown> {
  late int _left = widget.seconds;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_left <= 1) {
        _t?.cancel();
        widget.onExpired();
        return;
      }
      setState(() => _left--);
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      Text('${(_left ~/ 60).toString().padLeft(2, '0')}:${(_left % 60).toString().padLeft(2, '0')}', style: widget.style);
}

/// Dipakai saat batas waktu pembayaran habis: kembali ke beranda.
void expirePayment(BuildContext context) {
  final m = ScaffoldMessenger.of(context);
  Navigator.popUntil(context, (r) => r.isFirst);
  m.showSnackBar(const SnackBar(content: Text('Waktu pembayaran habis, silakan pesan ulang')));
}