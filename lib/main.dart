import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'data/favorites_store.dart';
import 'data/profile_store.dart';
import 'data/ticket_store.dart';
import 'screens/splash_screen.dart';
import 'services/auth_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AuthService.instance.init();
  await Future.wait([loadProfile(), loadTickets(), loadFavorites()]);
  runApp(const TiketinApp());
}

class TiketinApp extends StatelessWidget {
  const TiketinApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Tiketin',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        home: const SplashScreen(),
      );
}