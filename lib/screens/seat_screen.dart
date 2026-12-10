import 'package:flutter/material.dart';
import '../core/format.dart';
import '../core/theme.dart';
import '../data/models.dart';
import 'snack_screen.dart';

class SeatScreen extends StatefulWidget {
  final Booking booking;
  const SeatScreen({super.key, required this.booking});
  @override
  State<SeatScreen> createState() => _SeatScreenState();
}

class _SeatScreenState extends State<SeatScreen> {
  static const _rows = 'ABCDEF';
  static const _cols = 8;
  static const _max = 6;
  static const _taken = {'A3', 'B5', 'B6', 'C7', 'D2', 'E4', 'F1', 'F8'};
  final _picked = <String>{};

  Color _color(String id) {
    if (_taken.contains(id)) return const Color(0xFFCBD5E1);
    return _picked.contains(id) ? AppColors.primary : AppColors.soft;
  }

  void _toggle(String id) {
    if (_picked.contains(id)) {
      setState(() => _picked.remove(id));
    } else if (_picked.length >= _max) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Maksimal 6 kursi per transaksi')));
    } else {
      setState(() => _picked.add(id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    return Scaffold(
      appBar: AppBar(title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Pilih Kursi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        Text('${b.movie.title} · ${b.cinema.name} · ${b.dateLabel} ${b.time}', style: const TextStyle(fontSize: 12)),
      ])),
      body: Column(children: [
        const SizedBox(height: 28),
        Container(width: 260, height: 6, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(3))),
        const SizedBox(height: 6),
        const Text('LAYAR', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.muted)),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(children: [
            for (final r in _rows.split(''))
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(children: [
                  for (var c = 1; c <= _cols; c++)
                    Expanded(
                      child: Semantics(
                        button: true,
                        label: 'Kursi $r$c',
                        child: GestureDetector(
                          onTap: _taken.contains('$r$c') ? null : () => _toggle('$r$c'),
                          child: Container(
                            height: 30,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(color: _color('$r$c'), borderRadius: const BorderRadius.vertical(top: Radius.circular(8), bottom: Radius.circular(4))),
                          ),
                        ),
                      ),
                    ),
                ]),
              ),
          ]),
        ),
        const SizedBox(height: 8),
        const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          _Legend(AppColors.soft, 'Tersedia'),
          _Legend(AppColors.primary, 'Dipilih'),
          _Legend(Color(0xFFCBD5E1), 'Terisi'),
        ]),
        const Spacer(),
        Container(
          padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).padding.bottom + 16),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24)), boxShadow: [BoxShadow(color: Color(0x1A0F172A), blurRadius: 18, offset: Offset(0, -6))]),
          child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(_picked.isEmpty ? 'Belum ada kursi dipilih' : 'Kursi ${(_picked.toList()..sort()).join(', ')}'),
              Text(rp(b.cinema.price * _picked.length), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            ]),
            const SizedBox(height: 14),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              onPressed: _picked.isEmpty ? null : () => Navigator.push(context, MaterialPageRoute(builder: (_) => SnackScreen(booking: b.copy(seats: _picked.toList()..sort())))),
              child: const Text('Lanjut', style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          ]),
        ),
      ]),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;
  const _Legend(this.color, this.label);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(children: [
          Container(width: 14, height: 14, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
        ]),
      );
}