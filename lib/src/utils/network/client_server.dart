import '../helpers/print.dart' as log;

/// [🇬🇧] Sends JSON POST requests from the browser client to server `handle` routes.
///
/// [🇹🇷] Tarayıcı istemcisinden sunucu `handle` yollarına JSON POST istekleri gönderir.
///
/// [🇮🇳] ब्राउज़र क्लाइंट से सर्वर `handle` रूट्स पर JSON POST अनुरोध भेजता है।
///
/// Example:
/// ```dart
/// final res = await Client.send("/api/login", {"user": "ada"});
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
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
