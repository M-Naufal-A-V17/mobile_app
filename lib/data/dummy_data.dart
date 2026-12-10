import 'package:flutter/material.dart';
import 'models.dart';

const movies = <Movie>[
  Movie(id: '1', title: 'Black Clover', genre: 'Fantasi', age: '13+', rating: 7.7, minutes: 110, seed: 1, poster: 'assets/posters/black-clover.png', cast: ['Gakuto Kajiwara'], colors: [Color(0xFF475569), Color(0xFF1E293B)], synopsis: 'Asta lahir tanpa sihir di dunia tempat hampir semua orang punya sihir, tetapi ia bertekad menjadi Raja Penyihir.'),
  Movie(id: '2', title: 'Your Name', genre: 'Animasi', age: '13+', rating: 8.4, minutes: 106, seed: 2, poster: 'assets/posters/your-name.png', cast: ['Ryunosuke Kamiki', 'Mone Kamishiraishi'], colors: [Color(0xFF3B4A6B), Color(0xFF111827)], synopsis: 'Seorang gadis desa dan seorang pemuda Tokyo tiba-tiba saling bertukar tubuh, lalu mencoba mencari tahu mengapa itu terjadi.'),
  Movie(id: '3', title: 'Weathering With You', genre: 'Animasi', age: '13+', rating: 7.5, minutes: 112, seed: 3, poster: 'assets/posters/weathering-with-you.png', cast: ['Kotaro Daigo', 'Nana Mori'], colors: [Color(0xFF78716C), Color(0xFF292524)], synopsis: 'Seorang remaja yang kabur ke Tokyo bertemu gadis yang bisa mengubah cuaca di tengah hujan yang tak kunjung reda.'),
  Movie(id: '4', title: 'The Odyssey', genre: 'Epik', age: '13+', rating: 8.0, minutes: 150, seed: 4, poster: 'assets/posters/the-odyssey.png', cast: ['Matt Damon', 'Tom Holland', 'Anne Hathaway'], colors: [Color(0xFF1E3A8A), Color(0xFF172554)], synopsis: 'Odisseus menempuh perjalanan panjang dan penuh bahaya untuk pulang ke rumah setelah Perang Troya.'),
];

const promos = <Promo>[
  Promo(title: 'Cashback 30%', tag: 'Promo', subtitle: 'Khusus tiket Black Clover', seed: 11, code: 'HEMAT30', colors: [Color(0xFF334155), Color(0xFF1E293B)]),
  Promo(title: 'Beli 2 Gratis Popcorn', tag: 'Pre-sale', subtitle: 'Berlaku untuk The Odyssey', seed: 12, code: 'PRESALE10', colors: [Color(0xFF1E3A8A), Color(0xFF172554)]),
  Promo(title: 'Selasa Hemat', tag: 'Mingguan', subtitle: 'Harga tiket mulai Rp30.000', seed: 13, code: 'SELASA', colors: [Color(0xFF3B4A6B), Color(0xFF111827)]),
];

const cinemas = <Cinema>[
  Cinema(name: 'Majene Cinema Square', type: 'Reguler 2D', distance: '1,2 km', price: 40000, times: ['13:10', '16:00', '19:20']),
  Cinema(name: 'Studio Banggae', type: 'Premiere', distance: '3,4 km', price: 70000, times: ['14:30', '20:15']),
  Cinema(name: 'Cinema Sendana', type: 'Reguler 2D', distance: '5,6 km', price: 35000, times: ['12:45', '15:30', '18:00', '21:10']),
];

const comingSoon = <Movie>[
  Movie(id: '5', title: 'Resident Evil', genre: 'Horor', age: '17+', rating: 0, minutes: 100, seed: 5, comingSoon: true, release: '18 Des 2026', poster: 'assets/posters/resident-evil.png', colors: [Color(0xFF3B4A6B), Color(0xFF172554)], synopsis: 'Wabah virus mengubah manusia menjadi makhluk mengerikan, dan sekelompok penyintas berjuang untuk selamat.'),
  Movie(id: '6', title: 'Insidious', genre: 'Horor', age: '17+', rating: 0, minutes: 103, seed: 6, comingSoon: true, release: '25 Des 2026', poster: 'assets/posters/insidious.png', colors: [Color(0xFF78716C), Color(0xFF1E293B)], synopsis: 'Sebuah keluarga diteror kekuatan gaib setelah putra mereka jatuh koma dan arwah-arwah mulai mengikuti mereka.'),
];

const allMovies = [...movies, ...comingSoon];

const snacks = <Snack>[
  Snack('Popcorn Besar', 45000, Icons.local_movies_rounded),
  Snack('Popcorn Medium', 35000, Icons.local_movies_rounded),
  Snack('Minuman Soda', 22000, Icons.local_drink_rounded),
  Snack('Nachos Keju', 38000, Icons.fastfood_rounded),
  Snack('Paket Berdua', 75000, Icons.restaurant_rounded),
];

/// Kode voucher → persen diskon tiket (maksimal Rp25.000).
const vouchers = <String, int>{'HEMAT30': 30, 'PRESALE10': 10, 'SELASA': 20};

const notifications = <(String, String)>[
  ('Selamat datang di Tiketin', 'Pesan tiket favoritmu dalam beberapa ketukan.'),
  ('Promo Cashback 30%', 'Gunakan kode HEMAT30 untuk tiket Black Clover.'),
  ('Segera tayang', 'Resident Evil tayang 18 Des 2026. Pre-sale sudah dibuka.'),
];