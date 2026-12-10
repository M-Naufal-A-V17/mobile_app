import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../data/favorites_store.dart';
import '../widgets/movie_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Film Favorit', style: TextStyle(fontWeight: FontWeight.w800))),
        body: ValueListenableBuilder<Set<String>>(
          valueListenable: favorites,
          builder: (_, ids, __) {
            final list = allMovies.where((m) => ids.contains(m.id)).toList();
            if (list.isEmpty) return const Center(child: Text('Belum ada film favorit.\nTekan ikon hati di halaman film.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)));
            return GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.66, mainAxisSpacing: 16, crossAxisSpacing: 16),
              itemCount: list.length,
              itemBuilder: (_, i) => MovieCard(movie: list[i], width: double.infinity),
            );
          },
        ),
      );
}
