import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profile {
  final String name, email, phone;
  final String? photoUrl;
  const Profile({required this.name, required this.email, required this.phone, this.photoUrl});
}

const _default = Profile(name: 'Pengguna Tiketin', email: '', phone: '');

final ValueNotifier<Profile> profile = ValueNotifier(_default);

Future<void> loadProfile() async {
  final p = await SharedPreferences.getInstance();
  profile.value = Profile(
    name: p.getString('p_name') ?? _default.name,
    email: p.getString('p_email') ?? '',
    phone: p.getString('p_phone') ?? '',
    photoUrl: p.getString('p_photo'),
  );
}

Future<void> saveProfile(Profile v) async {
  profile.value = v;
  final p = await SharedPreferences.getInstance();
  await p.setString('p_name', v.name);
  await p.setString('p_email', v.email);
  await p.setString('p_phone', v.phone);
  if (v.photoUrl == null) {
    await p.remove('p_photo');
  } else {
    await p.setString('p_photo', v.photoUrl!);
  }
}

Future<void> clearProfile() async {
  final p = await SharedPreferences.getInstance();
  for (final k in ['p_name', 'p_email', 'p_phone', 'p_photo']) {
    await p.remove(k);
  }
  profile.value = _default;
}