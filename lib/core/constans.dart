/// Web client ID dari Google Cloud Console (jenis "Web application").
/// Jalankan dengan:
/// flutter run --dart-define=GOOGLE_SERVER_CLIENT_ID=xxxx.apps.googleusercontent.com
const kGoogleServerClientId = String.fromEnvironment('GOOGLE_SERVER_CLIENT_ID');

/// true = login Google versi DEMO (pilih akun contoh, tanpa konfigurasi Google Cloud).
/// Ubah ke false setelah setup Google Sign-In selesai.
const kUseDemoGoogle = true;