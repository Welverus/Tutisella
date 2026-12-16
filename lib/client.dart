import 'dart:async';
import 'dart:js_interop';

import 'package:tutisella/tutisella.dart';
import 'package:tutisella/src/utils/state/reactive_web.dart';
import 'package:web/web.dart' as web;

void sendLog(String text) {
  final isStatic =
      web.document.head?.querySelector('meta[name="tutisella-static-page"]') !=
      null;
  if (isStatic) {
    if (text.startsWith("[ERROR] ")) {
      web.console.error(text.toJS);
    }
    return;
  }
  web.window.navigator.sendBeacon("/_tutisella/log", text.toJS);
}

void initClient(List<Page> Function() pages, {String buildId = ""}) {
  runZonedGuarded(
    () {
      initReactiveClient(pages, buildId: buildId);
    },
    (error, stack) {
      sendLog("[ERROR] $error");
    },
    zoneSpecification: ZoneSpecification(
      print: (self, parent, zone, line) {
        parent.print(zone, line);
        sendLog(line);
      },
    ),
  );
}
