import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/format.dart';
import '../core/theme.dart';
import '../data/models.dart';
import '../widgets/countdown.dart';
import 'payment_success_screen.dart';

/// Pembayaran Transfer Bank via Virtual Account (DEMO, tanpa server).
class VirtualAccountScreen extends StatefulWidget {
  final Booking booking;
  final int total;
  const VirtualAccountScreen({super.key, required this.booking, required this.total});
  @override
  State<VirtualAccountScreen> createState() => _VirtualAccountScreenState();
}

class _VirtualAccountScreenState extends State<VirtualAccountScreen> {
  static const _banks = {'BCA': '1001', 'BNI': '1002', 'Mandiri': '1003'};
  late final String _tail = (DateTime.now().millisecondsSinceEpoch % 100000000000).toString().padLeft(11, '0');
  String _bank = 'BCA';
  bool _checking = false;

  String get _va => '${_banks[_bank]}$_tail';

  void _copy(String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$label disalin')));
  }

  Future<void> _check() async {
    setState(() => _checking = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;
    setState(() => _checking = false);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pembayaran belum diterima. Selesaikan transfer lalu cek lagi.')));
  }

  void _simulatePaid() => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => PaymentSuccessScreen(booking: widget.booking, method: 'Transfer Bank ($_bank)', total: widget.total)));

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Virtual Account', style: TextStyle(fontWeight: FontWeight.w800))),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.soft, borderRadius: BorderRadius.circular(14)),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Bayar sebelum', style: TextStyle(fontWeight: FontWeight.w700)),
              Countdown(seconds: 15 * 60, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary), onExpired: () { if (mounted) expirePayment(context); }),
            ]),
          ),
          const SizedBox(height: 20),
          const Text('Pilih bank', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, children: [for (final b in _banks.keys) ChoiceChip(label: Text(b), selected: _bank == b, onSelected: (_) => setState(() => _bank = b))]),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Nomor Virtual Account', style: TextStyle(fontSize: 12, color: AppColors.muted)),
              Row(children: [
                Expanded(child: Text(_va, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: 1))),
                TextButton(onPressed: () => _copy(_va, 'Nomor VA'), child: const Text('Salin')),
              ]),
              const Divider(height: 24),
              const Text('Total pembayaran', style: TextStyle(fontSize: 12, color: AppColors.muted)),
              Row(children: [
                Expanded(child: Text(rp(widget.total), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800))),
                TextButton(onPressed: () => _copy('${widget.total}', 'Nominal'), child: const Text('Salin')),
              ]),
            ]),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
            clipBehavior: Clip.antiAlias,
            child: const ExpansionTile(
              shape: Border(),
              title: Text('Cara bayar lewat m-banking', style: TextStyle(fontWeight: FontWeight.w700)),
              childrenPadding: EdgeInsets.fromLTRB(16, 0, 16, 14),
              expandedAlignment: Alignment.centerLeft,
              children: [Text('1. Buka aplikasi m-banking.\n2. Pilih Transfer, lalu Virtual Account.\n3. Masukkan nomor VA di atas.\n4. Periksa nominal, lalu konfirmasi dengan PIN.', style: TextStyle(color: AppColors.muted, height: 1.6))],
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
            onPressed: _checking ? null : _check,
            child: _checking ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Cek status pembayaran', style: TextStyle(fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 10),
          OutlinedButton(style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), onPressed: _simulatePaid, child: const Text('Simulasikan pembayaran (demo)', style: TextStyle(fontWeight: FontWeight.w800))),
          const SizedBox(height: 8),
          const Text('Mode demo: tidak ada transfer sungguhan. Tombol simulasi menganggap pembayaran sudah diterima.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.muted)),
        ]),
      );
}