import 'package:flutter/material.dart';

class Movie {
  final String id, title, genre, age, synopsis, release;
  final String? poster; // path gambar di assets, contoh: assets/posters/senja.png
  final double rating;
  final int minutes, seed;
  final bool comingSoon;
  final List<Color> colors;
  final List<String> cast;
  const Movie({required this.id, required this.title, required this.genre, required this.age, required this.synopsis, required this.rating, required this.minutes, required this.seed, required this.colors, this.cast = const [], this.comingSoon = false, this.release = '', this.poster});
}

class Cinema {
  final String name, type, distance;
  final int price;
  final List<String> times;
  const Cinema({required this.name, required this.type, required this.distance, required this.price, required this.times});
}

class Promo {
  final String title, tag, subtitle, code;
  final int seed;
  final List<Color> colors;
  const Promo({required this.title, required this.tag, required this.subtitle, required this.seed, required this.colors, this.code = ''});
}

class Snack {
  final String name;
  final int price;
  final IconData icon;
  const Snack(this.name, this.price, this.icon);
}

/// Data pesanan yang dibawa dari detail film → kursi → snack → pembayaran.
class Booking {
  final Movie movie;
  final Cinema cinema;
  final String time;
  final DateTime date;
  final List<String> seats;
  final Map<Snack, int> snacks;
  const Booking({required this.movie, required this.cinema, required this.time, required this.date, this.seats = const [], this.snacks = const {}});

  int get ticketTotal => cinema.price * seats.length;
  int get snackTotal => snacks.entries.fold(0, (s, e) => s + e.key.price * e.value);
  String get dateLabel => '${date.day}/${date.month}/${date.year}';

  Booking copy({List<String>? seats, Map<Snack, int>? snacks}) =>
      Booking(movie: movie, cinema: cinema, time: time, date: date, seats: seats ?? this.seats, snacks: snacks ?? this.snacks);
}

class Ticket {
  final String code, method;
  final Booking booking;
  final int total;
  const Ticket({required this.code, required this.method, required this.booking, required this.total});

  Movie get movie => booking.movie;
  Cinema get cinema => booking.cinema;
  List<String> get seats => booking.seats;
  String get time => booking.time;
  String get date => booking.dateLabel;
  bool get isPast {
    final p = time.split(':');
    final d = booking.date;
    return DateTime(d.year, d.month, d.day, int.parse(p[0]), int.parse(p[1])).isBefore(DateTime.now());
  }
}