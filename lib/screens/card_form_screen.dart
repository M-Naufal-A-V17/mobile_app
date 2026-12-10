import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/format.dart';
import '../core/theme.dart';
import '../data/models.dart';
import 'payment_verify_screen.dart';

/// Form kartu kredit/debit (DEMO). Kartu uji: 4111 1111 1111 1111, berlaku di masa depan, CVV bebas 3 digit.
class CardFormScreen extends StatefulWidget {
  final Booking booking;
  final int total;
  const CardFormScreen({super.key, required this.booking, required this.total});
  @override
  State<CardFormScreen> createState() => _CardFormScreenState();
}

class _GroupFormatter extends TextInputFormatter {
  final List<int> groups;
  final String sep;
  _GroupFormatter(this.groups, this.sep);

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final max = groups.fold<int>(0, (a, b) => a + b);
    final t = digits.length > max ? digits.substring(0, max) : digits;
    final b = StringBuffer();
    var i = 0;
    for (final g in groups) {
      if (i >= t.length) break;
      if (i > 0) b.write(sep);
      b.write(t.substring(i, i + g > t.length ? t.length : i + g));
      i += g;
    }
    final s = b.toString();
    return TextEditingValue(text: s, selection: TextSelection.collapsed(offset: s.length));
  }
}

class _CardFormScreenState extends State<CardFormScreen> {
  final _form = GlobalKey<FormState>();

  bool _luhn(String n) {
    var sum = 0;
    for (var i = 0; i < n.length; i++) {
      var d = int.parse(n[n.length - 1 - i]);
      if (i.isOdd) {
        d *= 2;
        if (d > 9) d -= 9;
      }
      sum += d;
    }
    return sum % 10 == 0;
  }

  String? _expiry(String? v) {
    final s = (v ?? '').replaceAll('/', '');
    if (s.length != 4) return 'Format MM/YY';
    final m = int.parse(s.substring(0, 2)), y = 2000 + int.parse(s.substring(2));
    if (m < 1 || m > 12) return 'Bulan tidak valid';
    final now = DateTime.now();
    if (y < now.year || (y == now.year && m < now.month)) return 'Kartu kedaluwarsa';
    return null;
  }

  InputDecoration _dec(String l, {String? hint}) => InputDecoration(labelText: l, hintText: hint, filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.line)));

  void _submit() {
    if (!_form.currentState!.validate()) return;
    Navigator.push(context, MaterialPageRoute(builder: (_) => PaymentVerifyScreen(booking: widget.booking, method: 'Kartu Kredit/Debit', total: widget.total)));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Kartu Kredit/Debit', style: TextStyle(fontWeight: FontWeight.w800))),
        body: Form(
          key: _form,
          child: ListView(padding: const EdgeInsets.all(20), children: [
            TextFormField(
              keyboardType: TextInputType.number,
              inputFormatters: [_GroupFormatter(const [4, 4, 4, 4], ' ')],
              decoration: _dec('Nomor kartu', hint: '4111 1111 1111 1111'),
              validator: (v) {
                final n = (v ?? '').replaceAll(' ', '');
                return n.length == 16 && _luhn(n) ? null : 'Nomor kartu tidak valid';
              },
            ),
            const SizedBox(height: 14),
            TextFormField(textCapitalization: TextCapitalization.characters, decoration: _dec('Nama di kartu'), validator: (v) => (v ?? '').trim().isEmpty ? 'Nama wajib diisi' : null),
            const SizedBox(height: 14),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: TextFormField(keyboardType: TextInputType.number, inputFormatters: [_GroupFormatter(const [2, 2], '/')], decoration: _dec('Berlaku s/d', hint: 'MM/YY'), validator: _expiry)),
              const SizedBox(width: 12),
              Expanded(child: TextFormField(keyboardType: TextInputType.number, obscureText: true, inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(3)], decoration: _dec('CVV'), validator: (v) => (v ?? '').length == 3 ? null : '3 digit')),
            ]),
            const SizedBox(height: 12),
            const Text('Mode demo: data kartu tidak dikirim ke mana pun dan tidak disimpan.', style: TextStyle(fontSize: 12, color: AppColors.muted)),
            const SizedBox(height: 24),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              onPressed: _submit,
              child: Text('Bayar ${rp(widget.total)}', style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ]),
        ),
      );
}