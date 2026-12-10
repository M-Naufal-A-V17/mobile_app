import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/profile_store.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: profile.value.name);
  late final _email = TextEditingController(text: profile.value.email);
  late final _phone = TextEditingController(text: profile.value.phone);

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  InputDecoration _dec(String l) => InputDecoration(labelText: l, filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.line)));

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    await saveProfile(Profile(name: _name.text.trim(), email: _email.text.trim(), phone: _phone.text.trim(), photoUrl: profile.value.photoUrl));
    if (!mounted) return;
    final m = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    m.showSnackBar(const SnackBar(content: Text('Profil berhasil disimpan')));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Edit Profil', style: TextStyle(fontWeight: FontWeight.w800))),
        body: Form(
          key: _form,
          child: ListView(padding: const EdgeInsets.all(20), children: [
            Center(child: CircleAvatar(radius: 42, backgroundColor: AppColors.soft, child: Text(_name.text.isEmpty ? '?' : _name.text[0].toUpperCase(), style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.primary)))),
            const SizedBox(height: 24),
            TextFormField(controller: _name, decoration: _dec('Nama lengkap'), onChanged: (_) => setState(() {}), validator: (v) => (v ?? '').trim().isEmpty ? 'Nama wajib diisi' : null),
            const SizedBox(height: 14),
            TextFormField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: _dec('Email'), validator: (v) => (v ?? '').contains('@') ? null : 'Email tidak valid'),
            const SizedBox(height: 14),
            TextFormField(controller: _phone, keyboardType: TextInputType.phone, decoration: _dec('Nomor ponsel'), validator: (v) => (v ?? '').replaceAll(RegExp(r'\D'), '').length >= 9 ? null : 'Nomor ponsel tidak valid'),
            const SizedBox(height: 24),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              onPressed: _save,
              child: const Text('Simpan', style: TextStyle(fontWeight: FontWeight.w800)),
            ),
          ]),
        ),
      );
}