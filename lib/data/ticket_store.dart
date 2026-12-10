import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dummy_data.dart';
import 'models.dart';

/// Tiket milik pengguna, disimpan di perangkat (ganti dengan API bila sudah ada backend).
final ValueNotifier<List<Ticket>> myTickets = ValueNotifier<List<Ticket>>([]);
const _key = 'tickets_v1';

Map<String, dynamic> _toJson(Ticket t) => {
      'code': t.code,
      'method': t.method,
      'total': t.total,
      'movie': t.movie.id,
      'cinema': t.cinema.name,
      'time': t.time,
      'date': t.booking.date.toIso8601String(),
      'seats': t.seats,
      'snacks': {for (final e in t.booking.snacks.entries) e.key.name: e.value},
    };

Ticket? _fromJson(Map<String, dynamic> j) {
  try {
    final movie = allMovies.firstWhere((m) => m.id == j['movie']);
    final cinema = cinemas.firstWhere((c) => c.name == j['cinema']);
    final picked = <Snack, int>{};
    (j['snacks'] as Map).forEach((k, v) {
      final found = snacks.where((s) => s.name == k);
      if (found.isNotEmpty) picked[found.first] = v as int;
    });
    return Ticket(
      code: j['code'] as String,
      method: j['method'] as String,
      total: j['total'] as int,
      booking: Booking(movie: movie, cinema: cinema, time: j['time'] as String, date: DateTime.parse(j['date'] as String), seats: List<String>.from(j['seats'] as List), snacks: picked),
    );
  } catch (_) {
    return null;
  }
}

Future<void> _save() async {
  final p = await SharedPreferences.getInstance();
  await p.setString(_key, jsonEncode(myTickets.value.map(_toJson).toList()));
}

Future<void> loadTickets() async {
  final p = await SharedPreferences.getInstance();
  final raw = p.getString(_key);
  if (raw == null) return;
  final list = (jsonDecode(raw) as List).map((e) => _fromJson(Map<String, dynamic>.from(e as Map))).whereType<Ticket>().toList();
  myTickets.value = list;
}

Future<void> addTicket(Ticket t) async {
  myTickets.value = [t, ...myTickets.value];
  await _save();
}

Future<void> clearTickets() async {
  myTickets.value = [];
  final p = await SharedPreferences.getInstance();
  await p.remove(_key);
}