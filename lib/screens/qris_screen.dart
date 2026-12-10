import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../core/format.dart';
import '../core/theme.dart';
import '../data/models.dart';
import '../widgets/countdown.dart';
import 'payment_success_screen.dart';

/// Pembayaran QRIS (DEMO, QR hanya contoh dan tidak bisa dibayar sungguhan).
class QrisScreen extends StatefulWidget {
  final Booking booking;
  final int total;
  const QrisScreen({super.key, required this.booking, required this.total});
  @override
  State<QrisScreen> createState() => _QrisScreenState();
}

class _QrisScreenState extends State<QrisScreen> {
  bool _checking = false;
  late final String _data = 'TIKETIN-DEMO-QRIS|${widget.total}|${DateTime.now().millisecondsSinceEpoch}';

  Future<void> _check() async {
    setState(() => _checking = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;
    setState(() => _checking = false);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pembayaran belum diterima. Pindai QR lalu cek lagi.')));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('QRIS', style: TextStyle(fontWeight: FontWeight.w800))),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.soft, borderRadius: BorderRadius.circular(14)),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Bayar sebelum', style: TextStyle(fontWeight: FontWeight.w700)),
              Countdown(seconds: 15 * 60, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary), onExpired: () { if (mounted) expirePayment(context); }),
            ]),
          ),
          const SizedBox(height: 24),
          Center(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
              child: QrImageView(data: _data, size: 220),
            ),
          ),
          const SizedBox(height: 16),
          Center(child: Text(rp(widget.total), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800))),
          const SizedBox(height: 4),
          const Center(child: Text('Pindai dari aplikasi bank atau dompet digital', style: TextStyle(color: AppColors.muted))),
          const SizedBox(height: 24),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
            onPressed: _checking ? null : _check,
            child: _checking ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Cek status pembayaran', style: TextStyle(fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
            onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => PaymentSuccessScreen(booking: widget.booking, method: 'QRIS', total: widget.total))),
            child: const Text('Simulasikan pembayaran (demo)', style: TextStyle(fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 8),
          const Text('Mode demo: QR ini hanya contoh dan tidak bisa dibayar sungguhan.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.muted)),
        ]),
      );
}