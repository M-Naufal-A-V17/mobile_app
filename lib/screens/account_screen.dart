import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/models.dart';
import '../data/profile_store.dart';
import '../services/auth_service.dart';
import '../data/ticket_store.dart';
import 'edit_profile_screen.dart';
import 'favorites_screen.dart';
import 'help_screen.dart';
import 'login_screen.dart';
import 'payment_methods_screen.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});
  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  bool _notif = true;

  void _push(Widget w) => Navigator.push(context, MaterialPageRoute(builder: (_) => w));

  Future<void> _logout() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text('Tiket di perangkat ini akan dihapus pada versi demo.'),
        actions: [TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')), TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Keluar'))],
      ),
    );
    if (ok != true || !mounted) return;
    await AuthService.instance.signOut();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false);
  }

  Widget _group(List<Widget> tiles) => Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
        clipBehavior: Clip.antiAlias,
        child: Column(children: tiles),
      );

  Widget _tile(IconData icon, String title, {VoidCallback? onTap, Widget? trailing, Color? color}) => ListTile(
        leading: Icon(icon, color: color ?? AppColors.primary),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: color)),
        trailing: trailing ?? (onTap == null ? null : const Icon(Icons.chevron_right_rounded)),
        onTap: onTap,
      );

  Widget _stat(String v, String l) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
          child: Column(children: [Text(v, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)), Text(l, style: const TextStyle(fontSize: 12, color: AppColors.muted))]),
        ),
      );

  @override
  Widget build(BuildContext context) => SafeArea(
        child: ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 110), children: [
          const Text('Akun', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          ValueListenableBuilder<Profile>(
            valueListenable: profile,
            builder: (_, p, __) => Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.line)),
              child: Row(children: [
                CircleAvatar(radius: 28, backgroundColor: AppColors.soft, foregroundImage: p.photoUrl == null ? null : NetworkImage(p.photoUrl!), child: Text(p.name.isEmpty ? '?' : p.name[0].toUpperCase(), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.primary))),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                  Text(p.email.isEmpty ? 'Mode tamu' : p.email, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                ])),
                TextButton(onPressed: () => _push(const EditProfileScreen()), child: const Text('Edit', style: TextStyle(fontWeight: FontWeight.w800))),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          ValueListenableBuilder<List<Ticket>>(
            valueListenable: myTickets,
            builder: (_, l, __) => Row(children: [_stat('${l.where((t) => !t.isPast).length}', 'Tiket aktif'), const SizedBox(width: 12), _stat('${l.length}', 'Total pesanan')]),
          ),
          const SizedBox(height: 14),
          _group([
            _tile(Icons.person_outline_rounded, 'Edit profil', onTap: () => _push(const EditProfileScreen())),
            _tile(Icons.favorite_border_rounded, 'Film favorit', onTap: () => _push(const FavoritesScreen())),
            _tile(Icons.credit_card_rounded, 'Metode pembayaran', onTap: () => _push(const PaymentMethodsScreen())),
            _tile(Icons.notifications_none_rounded, 'Notifikasi', trailing: Switch(value: _notif, onChanged: (v) => setState(() => _notif = v))),
          ]),
          _group([
            _tile(Icons.help_outline_rounded, 'Bantuan', onTap: () => _push(const HelpScreen())),
            _tile(Icons.description_outlined, 'Syarat & kebijakan', onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Halaman ini belum tersedia di versi demo')))),
          ]),
          _group([_tile(Icons.logout_rounded, 'Keluar', onTap: _logout, color: const Color(0xFFB91C1C))]),
        ]),
      );
}