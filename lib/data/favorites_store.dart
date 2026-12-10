import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// ID film favorit, disimpan di perangkat.
final ValueNotifier<Set<String>> favorites = ValueNotifier<Set<String>>({});

Future<void> loadFavorites() async {
  final p = await SharedPreferences.getInstance();
  favorites.value = (p.getStringList('favs') ?? []).toSet();
}

Future<void> toggleFavorite(String id) async {
  final s = {...favorites.value};
  s.contains(id) ? s.remove(id) : s.add(id);
  favorites.value = s;
  final p = await SharedPreferences.getInstance();
  await p.setStringList('favs', s.toList());
}

Future<void> clearFavorites() async {
  favorites.value = {};
  final p = await SharedPreferences.getInstance();
  await p.remove('favs');
}