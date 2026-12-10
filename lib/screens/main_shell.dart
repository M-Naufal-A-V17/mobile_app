import 'package:flutter/material.dart';
import '../widgets/floating_nav.dart';
import 'account_screen.dart';
import 'home_screen.dart';
import 'my_tickets_screen.dart';
import 'promo_screen.dart';

class MainShell extends StatefulWidget {
  final int initialTab;
  const MainShell({super.key, this.initialTab = 0});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _tab = widget.initialTab;

  @override
  Widget build(BuildContext context) => Scaffold(
        extendBody: true,
        body: IndexedStack(index: _tab, children: [
          HomeScreen(onTab: (i) => setState(() => _tab = i)),
          const MyTicketsScreen(),
          const PromoScreen(),
          const AccountScreen(),
        ]),
        bottomNavigationBar: FloatingNav(index: _tab, onTap: (i) => setState(() => _tab = i)),
      );
}