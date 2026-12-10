import 'package:flutter/material.dart';
import '../core/format.dart';
import '../core/theme.dart';
import '../data/models.dart';
import 'payment_success_screen.dart';

/// Simulasi PIN dompet digital / OTP kartu. DEMO: kode yang benar adalah 123456.
class PaymentVerifyScreen extends StatefulWidget {
  final Booking booking;
  final String method;
  final int total;
  const PaymentVerifyScreen({super.key, required this.booking, required this.method, required this.total});
  @override
  State<PaymentVerifyScreen> createState() => _PaymentVerifyScreenState();
}

class _PaymentVerifyScreenState extends State<PaymentVerifyScreen> {
  static const _demoCode = '123456';
  static const _maxTry = 3;
  String _code = '';
  int _tries = 0;
  bool _checking = false;
  String? _error;

  bool get _isPin => widget.method == 'Dompet Digital';

  void _tap(String d) {
    if (_checking) return;
    if (d == '<') {
      if (_code.isNotEmpty) setState(() => _code = _code.substring(0, _code.length - 1));
      return;
    }
    if (_code.length >= 6) return;
    setState(() {
      _code += d;
      _error = null;
    });
    if (_code.length == 6) _verify();
  }

  Future<void> _verify() async {
    setState(() => _checking = true);
    await Future.delayed(const Duration(milliseconds: 900)); // TODO: verifikasi ke server
    if (!mounted) return;
    if (_code == _demoCode) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => PaymentSuccessScreen(booking: widget.booking, method: widget.method, total: widget.total)));
      return;
    }
    _tries++;
    if (_tries >= _maxTry) {
      final m = ScaffoldMessenger.of(context);
      Navigator.pop(context);
      m.showSnackBar(const SnackBar(content: Text('Verifikasi gagal 3 kali. Silakan coba lagi.')));
      return;
    }
    setState(() {
      _checking = false;
      _code = '';
      _error = 'Kode salah. Sisa percobaan: ${_maxTry - _tries}';
    });
  }

  Widget _key(String k) => k.isEmpty
      ? const SizedBox.shrink()
      : InkWell(
          onTap: () => _tap(k),
          borderRadius: BorderRadius.circular(16),
          child: Center(child: k == '<' ? const Icon(Icons.backspace_outlined) : Text(k, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700))),
        );

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: !_checking,
        child: Scaffold(
          appBar: AppBar(title: Text(_isPin ? 'Dompet Digital' : 'Verifikasi Kartu', style: const TextStyle(fontWeight: FontWeight.w800))),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              Text(_isPin ? 'Masukkan PIN' : 'Masukkan kode OTP', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(_isPin ? 'Masukkan 6 digit PIN dompet digitalmu untuk membayar ${rp(widget.total)}.' : 'Masukkan kode OTP yang dikirim lewat SMS untuk membayar ${rp(widget.total)}.', textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted, height: 1.4)),
              const SizedBox(height: 24),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                for (var i = 0; i < 6; i++)
                  Container(
                    width: 44,
                    height: 52,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: i == _code.length ? AppColors.primary : AppColors.line, width: i == _code.length ? 2 : 1)),
                    child: Text(i < _code.length ? (_isPin ? '●' : _code[i]) : '', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  ),
              ]),
              const SizedBox(height: 12),
              SizedBox(height: 20, child: _checking ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : Text(_error ?? '', style: const TextStyle(color: Color(0xFFB91C1C), fontWeight: FontWeight.w700))),
              const SizedBox(height: 4),
              const Text('Mode demo: gunakan kode 123456', style: TextStyle(fontSize: 12, color: AppColors.muted)),
              const Spacer(),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                childAspectRatio: 1.9,
                physics: const NeverScrollableScrollPhysics(),
                children: [for (final k in ['1', '2', '3', '4', '5', '6', '7', '8', '9', '', '0', '<']) _key(k)],
              ),
            ]),
          ),
        ),
      );
}