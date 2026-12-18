import 'dart:js_interop';

import 'package:web/web.dart' as web;

Future<String> readAsset(String url) async {
  final response = await web.window
      .fetch(
        url.toJS,
        web.RequestInit(
          method: "GET",
          credentials: "same-origin",
          mode: "same-origin",
          redirect: "error",
        ),
      )
      .toDart;
  if (!response.ok) {
    throw StateError("Dosya okunamadı: ${response.status}");
  }
  return (await response.text().toDart).toDart;
}
