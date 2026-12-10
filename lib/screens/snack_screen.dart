import 'package:flutter/material.dart';
import '../core/format.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../data/models.dart';
import 'payment_screen.dart';

class SnackScreen extends StatefulWidget {
  final Booking booking;
  const SnackScreen({super.key, required this.booking});
  @override
  State<SnackScreen> createState() => _SnackScreenState();
}

class _SnackScreenState extends State<SnackScreen> {
  final _qty = <Snack, int>{};

  int get _total => _qty.entries.fold(0, (s, e) => s + e.key.price * e.value);

  void _go(bool withSnacks) {
    final picked = Map<Snack, int>.fromEntries(_qty.entries.where((e) => e.value > 0));
    Navigator.push(context, MaterialPageRoute(builder: (_) => PaymentScreen(booking: widget.booking.copy(snacks: withSnacks ? picked : const {}))));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Tambah Makanan', style: TextStyle(fontWeight: FontWeight.w800))),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          for (final s in snacks)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
              child: Row(children: [
                CircleAvatar(radius: 24, backgroundColor: AppColors.soft, child: Icon(s.icon, color: AppColors.primary)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(s.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                  Text(rp(s.price), style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                ])),
                IconButton(tooltip: 'Kurangi ${s.name}', onPressed: (_qty[s] ?? 0) == 0 ? null : () => setState(() => _qty[s] = _qty[s]! - 1), icon: const Icon(Icons.remove_circle_outline)),
                Text('${_qty[s] ?? 0}', style: const TextStyle(fontWeight: FontWeight.w800)),
                IconButton(tooltip: 'Tambah ${s.name}', onPressed: () => setState(() => _qty[s] = (_qty[s] ?? 0) + 1), icon: const Icon(Icons.add_circle, color: AppColors.primary)),
              ]),
            ),
        ]),
        bottomNavigationBar: Container(
          padding: EdgeInsets.fromLTRB(20, 14, 20, MediaQuery.of(context).padding.bottom + 14),
          decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.line))),
          child: Row(children: [
            TextButton(onPressed: () => _go(false), child: const Text('Lewati', style: TextStyle(fontWeight: FontWeight.w800))),
            const Spacer(),
            Text(rp(_total), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(width: 14),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(130, 48), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              onPressed: _total == 0 ? null : () => _go(true),
              child: const Text('Lanjut', style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          ]),
        ),
      );
}