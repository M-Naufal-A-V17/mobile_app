import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../data/models.dart';
import '../widgets/movie_card.dart';

class MovieListScreen extends StatefulWidget {
  final int initialTab;
  final bool focusSearch;
  const MovieListScreen({super.key, this.initialTab = 0, this.focusSearch = false});
  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  late int _tab = widget.initialTab;
  String _q = '', _genre = 'Semua';

  @override
  Widget build(BuildContext context) {
    final genres = ['Semua', ...{...allMovies.map((m) => m.genre)}];
    final list = (_tab == 0 ? movies : comingSoon)
        .where((Movie m) => (_genre == 'Semua' || m.genre == _genre) && m.title.toLowerCase().contains(_q.toLowerCase()))
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Film', style: TextStyle(fontWeight: FontWeight.w800))),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: TextField(
            autofocus: widget.focusSearch,
            onChanged: (v) => setState(() => _q = v),
            decoration: InputDecoration(
              hintText: 'Cari judul film',
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.line)),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SegmentedButton<int>(
            segments: const [ButtonSegment(value: 0, label: Text('Sedang Tayang')), ButtonSegment(value: 1, label: Text('Segera Tayang'))],
            selected: {_tab},
            onSelectionChanged: (s) => setState(() => _tab = s.first),
          ),
        ),
        SizedBox(
          height: 56,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            itemCount: genres.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) => ChoiceChip(label: Text(genres[i]), selected: _genre == genres[i], onSelected: (_) => setState(() => _genre = genres[i])),
          ),
        ),
        Expanded(
          child: list.isEmpty
              ? const Center(child: Text('Film tidak ditemukan', style: TextStyle(color: AppColors.muted)))
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.66, mainAxisSpacing: 16, crossAxisSpacing: 16),
                  itemCount: list.length,
                  itemBuilder: (_, i) => MovieCard(movie: list[i], width: double.infinity),
                ),
        ),
      ]),
    );
  }
}