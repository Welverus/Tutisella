import '../helpers/print.dart' as log;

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
