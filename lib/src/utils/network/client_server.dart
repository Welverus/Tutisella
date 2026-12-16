import '../helpers/print.dart' as log;

class Client {
  static Future<Map<String, dynamic>?> send(
    String path,
    Map<String, dynamic> data, {
    Duration timeout = const Duration(seconds: 20),
    int maxBytes = 1048576,
  }) async {
    log.warning(
      'Client.send yalnızca tarayıcıda kullanılabilir.',
      sender: 'CLIENT',
    );
    return null;
  }
}
