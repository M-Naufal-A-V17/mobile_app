import 'dart:async';
import 'package:flutter/material.dart';
import '../core/format.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../data/models.dart';
import 'card_form_screen.dart';
import 'payment_verify_screen.dart';
import 'qris_screen.dart';
import 'virtual_account_screen.dart';

class PaymentScreen extends StatefulWidget {
  final Booking booking;
  const PaymentScreen({super.key, required this.booking});
  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  static const _fee = 2500;
  static const _methods = ['Dompet Digital', 'Transfer Bank', 'QRIS', 'Kartu Kredit/Debit'];
  final _voucher = TextEditingController();
  Timer? _timer;
  int _method = 0, _left = 15 * 60, _pct = 0;
  String? _applied;
  bool _loading = false;

  Booking get _b => widget.booking;
  int get _discount => _pct == 0 ? 0 : ((_b.ticketTotal * _pct / 100).round()).clamp(0, 25000);
  int get _total => _b.ticketTotal + _b.snackTotal + _fee - _discount;
  String get _clock => '${(_left ~/ 60).toString().padLeft(2, '0')}:${(_left % 60).toString().padLeft(2, '0')}';

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_left <= 1) {
        _timer?.cancel();
        if (!mounted) return;
        final m = ScaffoldMessenger.of(context);
        Navigator.popUntil(context, (r) => r.isFirst);
        m.showSnackBar(const SnackBar(content: Text('Waktu pembayaran habis, silakan pesan ulang')));
        return;
      }
      setState(() => _left--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _voucher.dispose();
    super.dispose();
  }

  void _apply() {
    final code = _voucher.text.trim().toUpperCase();
    final pct = vouchers[code];
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pct == null ? 'Kode voucher tidak valid' : 'Voucher $code dipakai (diskon $pct%)')));
    setState(() { _pct = pct ?? 0; _applied = pct == null ? null : code; });
  }

  Future<void> _pay() async {
    final ok = await showModalBottomSheet<bool>(context: context, builder: (_) => _ConfirmSheet(method: _methods[_method], total: _total));
    if (ok != true || !mounted) return;
    final Widget next = switch (_methods[_method]) {
      'Dompet Digital' => PaymentVerifyScreen(booking: _b, method: 'Dompet Digital', total: _total),
      'Transfer Bank' => VirtualAccountScreen(booking: _b, total: _total),
      'QRIS' => QrisScreen(booking: _b, total: _total),
      _ => CardFormScreen(booking: _b, total: _total),
    };
    Navigator.push(context, MaterialPageRoute(builder: (_) => next));
  }

  Widget _line(String a, int v, {bool minus = false}) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(a), Text('${minus ? '-' : ''}${rp(v)}')]),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Pembayaran', style: TextStyle(fontWeight: FontWeight.w800)),
          Text('Selesaikan dalam $_clock', style: const TextStyle(fontSize: 12)),
        ])),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(_b.movie.title, style: const TextStyle(fontWeight: FontWeight.w800)),
              Text('${_b.cinema.name} · ${_b.dateLabel} ${_b.time} · Kursi ${_b.seats.join(', ')}', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
            ]),
          ),
          const SizedBox(height: 20),
          const Text('Kode voucher', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: TextField(controller: _voucher, textCapitalization: TextCapitalization.characters, decoration: InputDecoration(hintText: 'Contoh: HEMAT30', filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))))),
            const SizedBox(width: 8),
            FilledButton(style: FilledButton.styleFrom(minimumSize: const Size(80, 52)), onPressed: _apply, child: const Text('Pakai')),
          ]),
          const SizedBox(height: 20),
          const Text('Metode pembayaran', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          for (var i = 0; i < _methods.length; i++)
            GestureDetector(
              onTap: () => setState(() => _method = i),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: i == _method ? AppColors.soft : Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: i == _method ? AppColors.primary : AppColors.line)),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(_methods[i], style: const TextStyle(fontWeight: FontWeight.w700)),
                  Icon(i == _method ? Icons.radio_button_checked : Icons.radio_button_off, color: i == _method ? AppColors.primary : const Color(0xFFCBD5E1)),
                ]),
              ),
            ),
          const SizedBox(height: 14),
          _line('Tiket × ${_b.seats.length}', _b.ticketTotal),
          for (final e in _b.snacks.entries) _line('${e.key.name} × ${e.value}', e.key.price * e.value),
          _line('Biaya layanan', _fee),
          if (_applied != null) _line('Voucher $_applied', _discount, minus: true),
        ]),
        bottomNavigationBar: Container(
          padding: EdgeInsets.fromLTRB(20, 14, 20, MediaQuery.of(context).padding.bottom + 14),
          decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.line))),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Total', style: TextStyle(fontSize: 12, color: AppColors.muted)),
              Text(rp(_total), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
            ]),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(160, 52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              onPressed: _loading ? null : _pay,
              child: _loading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('Bayar', style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          ]),
        ),
      );
}

class _ConfirmSheet extends StatelessWidget {
  final String method;
  final int total;
  const _ConfirmSheet({required this.method, required this.total});

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Konfirmasi pembayaran', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text('Kamu akan membayar ${rp(total)} dengan $method. Periksa kembali pesananmu sebelum melanjutkan.', style: const TextStyle(color: AppColors.muted, height: 1.4)),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(child: OutlinedButton(style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(50)), onPressed: () => Navigator.pop(context, false), child: const Text('Batal'))),
              const SizedBox(width: 12),
              Expanded(child: FilledButton(style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(50)), onPressed: () => Navigator.pop(context, true), child: const Text('Lanjutkan', style: TextStyle(fontWeight: FontWeight.w800)))),
            ]),
          ]),
        ),
      );
}