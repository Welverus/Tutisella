import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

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
  Future<web.IDBDatabase?> _open() async {
    try {
      final completer = Completer<web.IDBDatabase?>();
      final request = web.window.indexedDB.open("tutisella_$name", 1);
      request.onupgradeneeded = ((web.Event event) {
        final db = request.result as web.IDBDatabase;
        if (!db.objectStoreNames.contains("records")) {
          db.createObjectStore("records");
        }
      }).toJS;
      request.onsuccess = ((web.Event event) {
        final db = request.result as web.IDBDatabase;
        if (completer.isCompleted) {
          db.close();
          return;
        }
        completer.complete(db);
      }).toJS;
      request.onerror = ((web.Event event) {
        if (!completer.isCompleted) {
          log.error(
            request.error?.message ?? 'Veritabanı açılamadı.',
            sender: 'DATABASE',
          );
          completer.complete(null);
        }
      }).toJS;
      request.onblocked = ((web.Event event) {
        if (!completer.isCompleted) {
          log.warning(
            'Veritabanı başka bir bağlantı tarafından engellendi.',
            sender: 'DATABASE',
          );
          completer.complete(null);
        }
      }).toJS;
      return await completer.future;
    } catch (e) {
      log.error('Veritabanı açılamadı: $e', sender: 'DATABASE');
      return null;
    }
  }

  Future<JSAny?> _run(
    web.IDBRequest Function(web.IDBObjectStore store) action, {
    bool write = false,
  }) async {
    final db = await _open();
    if (db == null) return null;
    try {
      final transaction = db.transaction(
        "records".toJS,
        write ? "readwrite" : "readonly",
      );
      final request = action(transaction.objectStore("records"));
      final completer = Completer<JSAny?>();
      transaction.oncomplete = ((web.Event event) {
        if (!completer.isCompleted) completer.complete(request.result);
      }).toJS;
      transaction.onabort = ((web.Event event) {
        if (completer.isCompleted) return;
        log.error(
          transaction.error?.message ?? 'İşlem başarısız.',
          sender: 'DATABASE',
        );
        completer.complete(null);
      }).toJS;
      return await completer.future;
    } catch (e) {
      log.error('Veritabanı işlemi tamamlanamadı: $e', sender: 'DATABASE');
      return null;
    } finally {
      db.close();
    }
  }

  JSArray<JSString> _key(String box, String tag) {
    return [box.toJS, tag.toJS].toJS;
  }

  web.IDBKeyRange _range(String box) {
    return web.IDBKeyRange.bound(
      [box.toJS].toJS,
      <JSAny>[box.toJS, <JSAny>[].toJS].toJS,
    );
  }

  Future<void> add({
    required String box,
    required String tag,
    required dynamic value,
  }) async {
    final data = jsonEncode({"tag": tag, "value": value});
    await _run((store) => store.put(data.toJS, _key(box, tag)), write: true);
  }

  Future<dynamic> get({required String box, required String tag}) async {
    final result = await _run((store) => store.get(_key(box, tag)));
    if (result == null) return null;
    final data = jsonDecode((result as JSString).toDart);
    return data["value"];
  }

  Future<Map<String, dynamic>> getBox({required String box}) async {
    final result = await _run((store) => store.getAll(_range(box)));
    if (result == null) return {};
    final values = (result as JSArray<JSString>).toDart;
    final data = <String, dynamic>{};
    for (final value in values) {
      final record = jsonDecode(value.toDart);
      data[record["tag"]] = record["value"];
    }
    return data;
  }

  Future<bool> contains({required String box, required String tag}) async {
    final result = await _run((store) => store.count(_key(box, tag)));
    if (result == null) return false;
    return (result as JSNumber).toDartInt > 0;
  }

  Future<bool> existsBox({required String box}) async {
    final result = await _run((store) => store.count(_range(box)));
    if (result == null) return false;
    return (result as JSNumber).toDartInt > 0;
  }

  Future<void> remove({required String box, required String tag}) async {
    await _run((store) => store.delete(_key(box, tag)), write: true);
  }

  Future<void> removeBox({required String box}) async {
    await _run((store) => store.delete(_range(box)), write: true);
  }

  Future<void> clear() async {
    await _run((store) => store.clear(), write: true);
  }
}
