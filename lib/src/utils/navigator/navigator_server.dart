import '../helpers/print.dart' as log;

class Navigator {
  Navigator._();
  static bool get isNavigating => false;
  static int get cacheCount => 0;
  static Future<bool> goPage(String path) async => _unavailable();
  static Future<bool> replacePage(String path) async => _unavailable();
  static Future<bool> preloadPage(String path) async => _unavailable();
  static Future<bool> reloadPage() async => _unavailable();
  static void backPage() {
    _unavailable();
  }

  static void forwardPage() {
    _unavailable();
  }

  static void clearPageCache() {}
  static bool _unavailable() {
    log.warning(
      "Navigator yalnızca tarayıcıda kullanılabilir.",
      sender: "NAVIGATOR",
    );
    return false;
  }
}
