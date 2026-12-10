import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../data/models.dart';
import '../widgets/movie_card.dart';
import '../widgets/promo_carousel.dart';
import 'cinema_screen.dart';
import 'movie_list_screen.dart';
import 'notification_screen.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onTab;
  const HomeScreen({super.key, required this.onTab});

  void _films(BuildContext c, {int tab = 0, bool search = false}) =>
      Navigator.push(c, MaterialPageRoute(builder: (_) => MovieListScreen(initialTab: tab, focusSearch: search)));

  Widget _section(BuildContext c, String title, List<Movie> list, int tab) => Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
            GestureDetector(onTap: () => _films(c, tab: tab), child: const Text('Lihat semua', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary))),
          ]),
        ),
        SizedBox(
          height: 250,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) => MovieCard(movie: list[i]),
          ),
        ),
      ]);

  @override
  Widget build(BuildContext context) => ListView(padding: EdgeInsets.zero, children: [
        Container(
          padding: EdgeInsets.fromLTRB(20, MediaQuery.of(context).padding.top + 16, 20, 48),
          decoration: const BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.vertical(bottom: Radius.circular(28))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Lokasi kamu', style: TextStyle(color: Colors.white70, fontSize: 12)),
                Text('Majene, Sulawesi Barat ▾', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
              ]),
              IconButton(tooltip: 'Notifikasi', icon: const Icon(Icons.notifications_none_rounded, color: Colors.white), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationScreen()))),
            ]),
            const SizedBox(height: 14),
            const Text('Mau nonton apa hari ini?', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: () => _films(context, search: true),
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                child: const Row(children: [
                  Icon(Icons.search_rounded, color: AppColors.muted),
                  SizedBox(width: 10),
                  Text('Cari film, bioskop, atau genre', style: TextStyle(color: AppColors.muted, fontSize: 14)),
                ]),
              ),
            ),
          ]),
        ),
        Transform.translate(
          offset: const Offset(0, -28),
          child: _QuickMenu(items: [
            (Icons.movie_rounded, 'Film', () => _films(context)),
            (Icons.location_on_rounded, 'Bioskop', () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CinemaScreen()))),
            (Icons.local_offer_rounded, 'Promo', () => onTab(2)),
            (Icons.schedule_rounded, 'Segera', () => _films(context, tab: 1)),
          ]),
        ),
        const PromoCarousel(),
        _section(context, 'Sedang Tayang', movies, 0),
        _section(context, 'Segera Tayang', comingSoon, 1),
        const SizedBox(height: 110),
      ]);
}

class _QuickMenu extends StatelessWidget {
  final List<(IconData, String, VoidCallback)> items;
  const _QuickMenu({required this.items});
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), boxShadow: const [BoxShadow(color: Color(0x1A0F172A), blurRadius: 18, offset: Offset(0, 6))]),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          for (final e in items)
            InkWell(
              onTap: e.$3,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Column(children: [
                  CircleAvatar(radius: 22, backgroundColor: AppColors.soft, child: Icon(e.$1, color: AppColors.primary)),
                  const SizedBox(height: 6),
                  Text(e.$2, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                ]),
              ),
            ),
        ]),
      );
}