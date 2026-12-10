import 'package:flutter/material.dart';
import '../core/format.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import 'movie_list_screen.dart';

class CinemaScreen extends StatelessWidget {
  const CinemaScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Bioskop Terdekat', style: TextStyle(fontWeight: FontWeight.w800))),
        body: ListView(padding: const EdgeInsets.all(20), children: [
          for (final c in cinemas)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
              child: Row(children: [
                const CircleAvatar(radius: 24, backgroundColor: AppColors.soft, child: Icon(Icons.theaters_rounded, color: AppColors.primary)),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(c.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                  Text('${c.type} · ${c.distance} · mulai ${rp(c.price)}', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                ])),
                TextButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MovieListScreen())),
                  child: const Text('Lihat film', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ]),
            ),
        ]),
      );
}