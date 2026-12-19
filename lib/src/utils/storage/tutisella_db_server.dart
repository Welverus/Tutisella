import '../helpers/print.dart' as log;

/// [🇬🇧] Persistent browser IndexedDB key-value store organized into named boxes.
///
/// [🇹🇷] İsimlendirilmiş kutular halinde çalışan kalıcı tarayıcı IndexedDB veri deposudur.
///
/// [🇮🇳] नामित बॉक्स में व्यवस्थित स्थायी ब्राउज़र IndexedDB कुंजी-मान डेटा स्टोर है।
///
/// Example:
/// ```dart
/// final db = TutisellaDB();
/// await db.add(box: "settings", tag: "theme", value: "dark");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class TutisellaDB {
  final String name;
  TutisellaDB([this.name = "default"]);
  void _unsupported() {
    log.warning(
      'TutisellaDB yalnızca tarayıcıda kullanılabilir.',
      sender: 'DATABASE',
    );
    return;
  }

  Future<void> add({
    required String box,
    required String tag,
    required dynamic value,
  }) async => _unsupported();
  Future<dynamic> get({required String box, required String tag}) async {
    _unsupported();
    return null;
  }

  Future<Map<String, dynamic>> getBox({required String box}) async {
    _unsupported();
    return {};
  }

  Future<bool> contains({required String box, required String tag}) async {
    _unsupported();
    return false;
  }

  Future<bool> existsBox({required String box}) async {
    _unsupported();
    return false;
  }

  Future<void> remove({required String box, required String tag}) async =>
      _unsupported();
  Future<void> removeBox({required String box}) async => _unsupported();
  Future<void> clear() async => _unsupported();
}
