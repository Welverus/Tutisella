import '../helpers/print.dart' as log;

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
