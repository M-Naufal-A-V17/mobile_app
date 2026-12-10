import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../widgets/poster_art.dart';

class PromoScreen extends StatelessWidget {
  const PromoScreen({super.key});

  @override
  Widget build(BuildContext context) => SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 110), children: [
          const Text('Promo & Voucher', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          for (final p in promos)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(children: [
                SizedBox(
                  height: 140,
                  width: double.infinity,
                  child: PosterArt(colors: p.colors, seed: p.seed, radius: 20, child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end, children: [
                      Text(p.title, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                      Text(p.subtitle, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                    ]),
                  )),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.fromLTRB(16, 4, 4, 4),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.line)),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('Kode: ${p.code}', style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1)),
                    TextButton(
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: p.code));
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Kode ${p.code} disalin')));
                      },
                      child: const Text('Salin', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary)),
                    ),
                  ]),
                ),
              ]),
            ),
        ]),
      );
}