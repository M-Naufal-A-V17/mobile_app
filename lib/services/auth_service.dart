import 'package:shared_preferences/shared_preferences.dart';
import '../data/favorites_store.dart';
import '../data/profile_store.dart';
import '../data/ticket_store.dart';

class AuthException implements Exception {
  final String message;
  AuthException(this.message);
  @override
  String toString() => message;
}

/// Mengelola sesi login. Semua login di sini masih DEMO (tanpa backend):
/// ganti isi fungsi sign-in dengan panggilan API kamu nanti.
class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  static const _kLogged = 'logged_in', _kOnboarded = 'onboarded';
  late SharedPreferences _p;

  bool get loggedIn => _p.getBool(_kLogged) ?? false;
  bool get onboarded => _p.getBool(_kOnboarded) ?? false;

  Future<void> init() async => _p = await SharedPreferences.getInstance();

  Future<void> setOnboarded() => _p.setBool(_kOnboarded, true);

  Future<void> signInWithEmail({required String email, String? name}) async {
    await Future.delayed(const Duration(milliseconds: 600)); // TODO: panggil API login/daftar
    final n = (name ?? '').trim().isNotEmpty ? name!.trim() : email.split('@').first;
    await saveProfile(Profile(name: n, email: email, phone: ''));
    await _p.setBool(_kLogged, true);
  }

  /// Tombol Google (DEMO): langsung masuk sebagai akun contoh, tanpa Google sungguhan.
  Future<void> signInWithGoogle() async {
    await Future.delayed(const Duration(milliseconds: 700));
    await saveProfile(const Profile(name: 'Pengguna Google', email: 'demo.google@example.com', phone: ''));
    await _p.setBool(_kLogged, true);
  }

  Future<void> signInAsGuest() async {
    await saveProfile(const Profile(name: 'Tamu', email: '', phone: ''));
    await _p.setBool(_kLogged, true);
  }

  Future<void> signOut() async {
    await _p.setBool(_kLogged, false);
    await clearProfile();
    await clearTickets();
    await clearFavorites();
  }
}