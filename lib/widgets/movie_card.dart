import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/models.dart';
import '../screens/movie_detail_screen.dart';
import 'poster_art.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final double width;
  const MovieCard({super.key, required this.movie, this.width = 130});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MovieDetailScreen(movie: movie))),
        child: SizedBox(
          width: width,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(
              height: 170,
              child: PosterArt(colors: movie.colors, seed: movie.seed, image: movie.poster, child: Align(
                alignment: Alignment.bottomLeft,
                child: Padding(padding: const EdgeInsets.all(8), child: Text(movie.age, style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w700))),
              )),
            ),
            const SizedBox(height: 8),
            Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
            Text(movie.comingSoon ? movie.release : '★ ${movie.rating} · ${movie.genre}', style: const TextStyle(fontSize: 12, color: AppColors.muted)),
          ]),
        ),
      );
}