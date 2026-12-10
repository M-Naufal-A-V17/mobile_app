import 'package:flutter/material.dart';
import '../core/theme.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});
  static const _faq = <(String, String)>[
    ('Bagaimana cara memesan tiket?', 'Pilih film, tanggal, bioskop dan jam, lalu pilih kursi, tambah makanan jika perlu, dan bayar.'),
    ('Berapa lama batas pembayaran?', 'Kamu punya 15 menit untuk menyelesaikan pembayaran setelah memilih kursi.'),
    ('Bagaimana memakai voucher?', 'Masukkan kode voucher di halaman pembayaran lalu tekan Pakai.'),
    ('Di mana e-tiket saya?', 'Buka tab Tiket Saya, lalu pilih tiket untuk menampilkan kode QR.'),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Bantuan', style: TextStyle(fontWeight: FontWeight.w800))),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          for (final f in _faq)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                shape: const Border(),
                title: Text(f.$1, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                expandedAlignment: Alignment.centerLeft,
                children: [Text(f.$2, style: const TextStyle(color: AppColors.muted, height: 1.5))],
              ),
            ),
          const SizedBox(height: 8),
          FilledButton.icon(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Layanan pelanggan belum tersedia di versi demo'))),
            icon: const Icon(Icons.support_agent_rounded),
            label: const Text('Hubungi layanan pelanggan'),
          ),
        ]),
      );
}