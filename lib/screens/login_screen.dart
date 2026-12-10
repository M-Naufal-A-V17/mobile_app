import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../services/auth_service.dart';
import '../widgets/google_logo.dart';
import 'main_shell.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  bool _register = false, _hide = true, _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  void _enter() => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const MainShell()), (_) => false);

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
      if (!mounted) return;
      _enter();
    } on AuthException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } catch (_) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Terjadi kesalahan. Coba lagi.')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    _run(() => AuthService.instance.signInWithEmail(email: _email.text.trim(), name: _register ? _name.text : null));
  }

  InputDecoration _dec(String label) => InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.line)),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _form,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const SizedBox(height: 32),
                Text(_register ? 'Buat akun baru' : 'Selamat datang', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                const Text('Masuk untuk membeli tiket dan melihat e-tiketmu.', style: TextStyle(color: AppColors.muted)),
                const SizedBox(height: 24),
                if (_register) ...[
                  TextFormField(controller: _name, decoration: _dec('Nama lengkap'), validator: (v) => (v ?? '').trim().isEmpty ? 'Nama wajib diisi' : null),
                  const SizedBox(height: 14),
                ],
                TextFormField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: _dec('Email'), validator: (v) => (v ?? '').contains('@') ? null : 'Email tidak valid'),
                const SizedBox(height: 14),
                TextFormField(
                  obscureText: _hide,
                  decoration: _dec('Kata sandi').copyWith(suffixIcon: IconButton(tooltip: 'Tampilkan sandi', icon: Icon(_hide ? Icons.visibility_off_outlined : Icons.visibility_outlined), onPressed: () => setState(() => _hide = !_hide))),
                  validator: (v) => (v ?? '').length >= 6 ? null : 'Minimal 6 karakter',
                ),
                const SizedBox(height: 22),
                FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  onPressed: _busy ? null : _submit,
                  child: _busy
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : Text(_register ? 'Daftar' : 'Masuk', style: const TextStyle(fontWeight: FontWeight.w800)),
                ),
                const Padding(padding: EdgeInsets.symmetric(vertical: 18), child: Center(child: Text('atau', style: TextStyle(color: AppColors.muted)))),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), side: const BorderSide(color: AppColors.line)),
                  onPressed: _busy ? null : () => _run(AuthService.instance.signInWithGoogle),
                  child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    GoogleLogo(),
                    SizedBox(width: 10),
                    Text('Lanjutkan dengan Google', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.ink)),
                  ]),
                ),
                const SizedBox(height: 8),
                Center(child: TextButton(onPressed: _busy ? null : () => _run(AuthService.instance.signInAsGuest), child: const Text('Masuk sebagai tamu', style: TextStyle(fontWeight: FontWeight.w700)))),
                Center(child: TextButton(onPressed: () => setState(() => _register = !_register), child: Text(_register ? 'Sudah punya akun? Masuk' : 'Belum punya akun? Daftar'))),
                const SizedBox(height: 8),
                const Text('Dengan melanjutkan, kamu menyetujui Syarat & Kebijakan Privasi Tiketin.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.muted)),
              ]),
            ),
          ),
        ),
      );
}