import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../core/theme.dart';
import '../data/models.dart';
import '../widgets/poster_art.dart';
import 'main_shell.dart';

class TicketScreen extends StatelessWidget {
  final Ticket ticket;

  /// true jika layar ini dibuka tepat setelah pembayaran berhasil.
  /// Tombol kembali lalu membuka daftar Tiket Saya, bukan beranda.
  final bool fromPurchase;
  const TicketScreen({super.key, required this.ticket, this.fromPurchase = false});

  void _toMyTickets(BuildContext context) => Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const MainShell(initialTab: 1)),
        (_) => false,
      );

  @override
  Widget build(BuildContext context) {
    final t = ticket;
    return PopScope(
      canPop: !fromPurchase,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _toMyTickets(context);
      },
      child: Scaffold(
      appBar: AppBar(title: const Text('E-Tiket', style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.line)),
          clipBehavior: Clip.antiAlias,
          child: Column(children: [
            SizedBox(
              height: 110,
              width: double.infinity,
              child: PosterArt(colors: t.movie.colors, seed: t.movie.seed, radius: 0, child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end, children: [
                  Text('${t.movie.age} · ${t.movie.genre}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  Text(t.movie.title, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                ]),
              )),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Wrap(runSpacing: 14, children: [
                _Info('Bioskop', t.cinema.name), _Info('Tanggal', t.date),
                _Info('Jam', t.time), _Info('Kursi', t.seats.join(', ')),
                if (t.booking.snacks.isNotEmpty) _Info('Snack', t.booking.snacks.entries.map((e) => '${e.value}× ${e.key.name}').join(', ')),
              ]),
            ),
            const Divider(height: 1, indent: 20, endIndent: 20),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(children: [
                QrImageView(data: t.code, size: 150),
                const SizedBox(height: 12),
                Text(t.code, style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 2)),
                const Text('Tunjukkan kode ini di pintu studio', style: TextStyle(fontSize: 12, color: AppColors.muted)),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 20),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
          onPressed: () => fromPurchase ? _toMyTickets(context) : Navigator.pop(context),
          child: const Text('Selesai', style: TextStyle(fontWeight: FontWeight.w800)),
        ),
      ]),
    ));
  }
}

class _Info extends StatelessWidget {
  final String label, value;
  const _Info(this.label, this.value);
  @override
  Widget build(BuildContext context) => FractionallySizedBox(
        widthFactor: 0.5,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
        ]),
      );
}