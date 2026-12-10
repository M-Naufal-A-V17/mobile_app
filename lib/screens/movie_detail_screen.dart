import 'package:flutter/material.dart';
import '../core/format.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../data/favorites_store.dart';
import '../data/models.dart';
import '../widgets/poster_art.dart';
import 'seat_screen.dart';

class MovieDetailScreen extends StatefulWidget {
  final Movie movie;
  const MovieDetailScreen({super.key, required this.movie});
  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  static const _hari = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
  int _day = 0;
  Cinema? _cinema;
  String? _time;

  void _snack(String t) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t)));

  @override
  Widget build(BuildContext context) {
    final m = widget.movie;
    final today = DateTime.now();
    return Scaffold(
      body: Column(children: [
        Stack(children: [
          SizedBox(height: 280, width: double.infinity, child: PosterArt(colors: m.colors, seed: m.seed, image: m.poster, radius: 0)),
          Positioned(top: MediaQuery.of(context).padding.top + 8, left: 12, child: CircleAvatar(backgroundColor: Colors.black38, child: IconButton(tooltip: 'Kembali', icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)))),
          Positioned(top: MediaQuery.of(context).padding.top + 8, right: 12, child: ValueListenableBuilder<Set<String>>(valueListenable: favorites, builder: (_, f, __) { final fav = f.contains(m.id); return CircleAvatar(backgroundColor: Colors.black38, child: IconButton(tooltip: 'Favorit', icon: Icon(fav ? Icons.favorite : Icons.favorite_border, color: Colors.white), onPressed: () { toggleFavorite(m.id); _snack(fav ? 'Dihapus dari favorit' : 'Ditambahkan ke favorit'); })); })),
          Positioned(left: 20, bottom: 24, child: Text(m.title, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800))),
        ]),
        Expanded(
          child: ListView(padding: const EdgeInsets.all(20), children: [
            Wrap(spacing: 8, children: [for (final t in [m.age, '${m.minutes ~/ 60}j ${m.minutes % 60}m', m.genre, if (!m.comingSoon) '★ ${m.rating}']) Chip(label: Text(t, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)), backgroundColor: Colors.white)]),
            const SizedBox(height: 12),
            Text(m.synopsis, style: const TextStyle(height: 1.5, color: AppColors.muted)),
            const SizedBox(height: 12),
            OutlinedButton.icon(onPressed: () => _snack('Trailer belum tersedia di versi demo'), icon: const Icon(Icons.play_circle_outline_rounded), label: const Text('Tonton trailer')),
            if (m.cast.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text('Pemeran', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              SizedBox(
                height: 80,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: m.cast.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 14),
                  itemBuilder: (_, i) => Column(children: [
                    CircleAvatar(radius: 24, backgroundColor: AppColors.soft, child: Text(m.cast[i][0], style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary))),
                    const SizedBox(height: 4),
                    Text(m.cast[i].split(' ').first, style: const TextStyle(fontSize: 12)),
                  ]),
                ),
              ),
            ],
            if (m.comingSoon)
              Padding(padding: const EdgeInsets.only(top: 20), child: Text('Tayang ${m.release}', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)))
            else ...[
              const SizedBox(height: 20),
              const Text('Pilih tanggal', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              SizedBox(
                height: 64,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 7,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final d = today.add(Duration(days: i));
                    final on = i == _day;
                    return GestureDetector(
                      onTap: () => setState(() => _day = i),
                      child: Container(
                        width: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: on ? AppColors.primary : Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: on ? AppColors.primary : AppColors.line)),
                        child: Text('${_hari[d.weekday - 1]}\n${d.day}', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700, color: on ? Colors.white : AppColors.ink)),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              const Text('Bioskop', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              for (final c in cinemas)
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(c.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                      Text(c.distance, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                    ]),
                    Text('${c.type} · ${rp(c.price)}', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                    const SizedBox(height: 10),
                    Wrap(spacing: 8, children: [
                      for (final t in c.times)
                        ChoiceChip(label: Text(t), selected: _cinema == c && _time == t, selectedColor: AppColors.soft, onSelected: (_) => setState(() { _cinema = c; _time = t; })),
                    ]),
                  ]),
                ),
            ],
          ]),
        ),
        Container(
          padding: EdgeInsets.fromLTRB(20, 12, 20, MediaQuery.of(context).padding.bottom + 12),
          decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.line))),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(m.comingSoon ? 'Segera tayang' : 'Mulai dari', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
              Text(m.comingSoon ? m.release : rp(_cinema?.price ?? 35000), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            ]),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(150, 48), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              onPressed: m.comingSoon
                  ? () => _snack('Kami akan mengingatkanmu saat ${m.title} tayang')
                  : _time == null
                      ? null
                      : () => Navigator.push(context, MaterialPageRoute(builder: (_) => SeatScreen(booking: Booking(movie: m, cinema: _cinema!, time: _time!, date: today.add(Duration(days: _day)))))),
              child: Text(m.comingSoon ? 'Ingatkan Saya' : 'Pilih Kursi', style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ]),
        ),
      ]),
    );
  }
}