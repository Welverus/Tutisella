import '../helpers/print.dart' as log;

/// [🇬🇧] Reads, writes, and deletes HTTP-only session cookies during server requests.
///
/// [🇹🇷] Sunucu istekleri sırasında HTTP-only oturum çerezlerini okur, yazar ve siler.
///
/// [🇮🇳] सर्वर अनुरोधों के दौरान HTTP-only सत्र कुकीज़ पढ़ता, लिखता और हटाता है।
///
/// Example:
/// ```dart
/// Session.setSession("user", "ada");
/// final user = Session.getSession("user");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Session {
  Session._();
  static bool get isAvailable => false;
  static String? getSession(String key) => null;
  static bool setSession(String key, String value, {Duration? duration}) {
    log.warning(
      'Oturum yalnızca sunucuda değiştirilebilir.',
      sender: 'SESSION',
    );
    return false;
  }

  static bool removeSession(String key) {
    log.warning('Oturum yalnızca sunucuda silinebilir.', sender: 'SESSION');
    return false;
  }
}
