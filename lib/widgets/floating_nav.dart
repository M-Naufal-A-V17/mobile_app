import 'package:flutter/material.dart';
import '../core/theme.dart';

class FloatingNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const FloatingNav({super.key, required this.index, required this.onTap});

  static const _items = <(IconData, String)>[
    (Icons.home_rounded, 'Beranda'),
    (Icons.confirmation_number_rounded, 'Tiket Saya'),
    (Icons.local_offer_rounded, 'Promo'),
    (Icons.person_rounded, 'Akun'),
  ];

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Container(
          height: 64,
          margin: const EdgeInsets.fromLTRB(24, 0, 24, 12),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: AppColors.nav,
            borderRadius: BorderRadius.circular(32),
            boxShadow: const [BoxShadow(color: Color(0x47000000), blurRadius: 24, offset: Offset(0, 10))],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [for (var i = 0; i < _items.length; i++) _item(i)],
          ),
        ),
      );

  Widget _item(int i) {
    final active = i == index;
    return Semantics(
      button: true,
      selected: active,
      label: _items[i].$2,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onTap(i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          height: 48,
          padding: EdgeInsets.symmetric(horizontal: active ? 18 : 12),
          decoration: BoxDecoration(color: active ? Colors.white : Colors.transparent, borderRadius: BorderRadius.circular(24)),
          child: Row(children: [
            Icon(_items[i].$1, size: 22, color: active ? AppColors.nav : const Color(0xFFCBD5E1)),
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              child: active
                  ? Padding(padding: const EdgeInsets.only(left: 8), child: Text(_items[i].$2, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppColors.nav)))
                  : const SizedBox.shrink(),
            ),
          ]),
        ),
      ),
    );
  }
}