import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../widgets/poster_art.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _pages = <(IconData, String, String)>[
    (Icons.movie_filter_rounded, 'Pilih film favoritmu', 'Lihat film yang sedang tayang dan jadwal di bioskop terdekat.'),
    (Icons.event_seat_rounded, 'Pilih kursi sendiri', 'Atur posisi duduk terbaik langsung dari ponselmu.'),
    (Icons.qr_code_2_rounded, 'Masuk dengan e-tiket', 'Tidak perlu antre, cukup tunjukkan kode QR di pintu studio.'),
  ];
  final _ctrl = PageController();
  int _i = 0;

  void _done() {
    AuthService.instance.setOnboarded();
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(children: [
            Align(alignment: Alignment.centerRight, child: TextButton(onPressed: _done, child: const Text('Lewati', style: TextStyle(fontWeight: FontWeight.w700)))),
            Expanded(
              child: PageView.builder(
                controller: _ctrl,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _i = i),
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    SizedBox(
                      width: 260,
                      height: 260,
                      child: PosterArt(colors: const [Color(0xFF475569), Color(0xFF1E293B)], seed: i + 20, radius: 32, child: Center(child: Icon(_pages[i].$1, size: 96, color: Colors.white))),
                    ),
                    const SizedBox(height: 36),
                    Text(_pages[i].$2, textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 10),
                    Text(_pages[i].$3, textAlign: TextAlign.center, style: const TextStyle(height: 1.5, color: AppColors.muted)),
                  ]),
                ),
              ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              for (var i = 0; i < _pages.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _i ? 22 : 6,
                  height: 6,
                  decoration: BoxDecoration(color: i == _i ? AppColors.primary : const Color(0xFFCBD5E1), borderRadius: BorderRadius.circular(3)),
                ),
            ]),
            Padding(
              padding: const EdgeInsets.all(24),
              child: FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                onPressed: () => _i == _pages.length - 1 ? _done() : _ctrl.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut),
                child: Text(_i == _pages.length - 1 ? 'Mulai' : 'Lanjut', style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
          ]),
        ),
      );
}