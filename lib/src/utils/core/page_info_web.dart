import 'dart:async';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'seo.dart';

Map<String, Object?> _dependencies = {};
Map<String, Object?>? _collecting;
final Set<String> _dirty = {};
bool _scheduled = false;
bool _initialized = false;
void Function()? _refresh;
final _dark = web.window.matchMedia("(prefers-color-scheme: dark)");
final _reduced = web.window.matchMedia("(prefers-reduced-motion: reduce)");
Object? readInfo(String key) {
  final value = _read(key);
  _collecting?.putIfAbsent(key, () => value);
  return value;
}

T trackPageInfo<T>(T Function() builder) {
  final previous = _collecting;
  final next = <String, Object?>{};
  _collecting = next;
  try {
    final result = builder();
    _dependencies = next;
    return result;
  } finally {
    _collecting = previous;
  }
}

bool get hasPageInfoReads => _collecting?.isNotEmpty ?? false;
void _schedule(String group) {
  if (!_dependencies.keys.any((key) => key.startsWith("$group:"))) {
    return;
  }
  _dirty.add(group);
  if (_scheduled) return;
  _scheduled = true;
  web.window.requestAnimationFrame(
    ((double time) {
      _scheduled = false;
      final changed = _dependencies.entries.any((entry) {
        final group = entry.key.split(":").first;
        return _dirty.contains(group) && _read(entry.key) != entry.value;
      });
      _dirty.clear();
      if (changed) _refresh?.call();
    }).toJS,
  );
}

void initPageInfo(void Function() refresh) {
  _refresh = Zone.current.bindCallbackGuarded(refresh);
  if (_initialized) return;
  _initialized = true;
  void listen(web.EventTarget target, String event, String group) {
    target.addEventListener(
      event,
      ((web.Event e) {
        _schedule(group);
      }).toJS,
    );
  }

  for (final event in ["resize", "orientationchange"]) {
    listen(web.window, event, "screen");
  }
  for (final event in [
    "online",
    "offline",
    "languagechange",
    "focus",
    "blur",
  ]) {
    listen(web.window, event, "browser");
  }
  for (final event in ["popstate", "hashchange"]) {
    listen(web.window, event, "url");
  }
  listen(web.document, "visibilitychange", "browser");
  listen(_dark, "change", "media");
  listen(_reduced, "change", "media");
  final head = web.document.head;
  final html = web.document.documentElement;
  final observer = web.MutationObserver(
    (JSArray<web.MutationRecord> records, web.MutationObserver observer) {
      _schedule("seo");
    }.toJS,
  );
  if (head != null) {
    observer.observe(
      head,
      web.MutationObserverInit(
        attributes: true,
        childList: true,
        characterData: true,
        subtree: true,
      ),
    );
  }
  if (html != null) {
    observer.observe(
      html,
      web.MutationObserverInit(
        attributes: true,
        attributeFilter: ["lang".toJS].toJS,
      ),
    );
  }
}

String? _attribute(String tag, String attribute, String name, String result) {
  final nodes = web.document.head?.querySelectorAll(tag);
  if (nodes == null) return null;
  for (int i = 0; i < nodes.length; i++) {
    final node = nodes.item(i) as web.Element;
    if (node.getAttribute(attribute) == name) {
      return node.getAttribute(result);
    }
  }
  return null;
}

Object? _read(String key) {
  final window = web.window;
  final document = web.document;
  final location = window.location;
  if (key.startsWith("seo:meta:")) {
    return _attribute("meta", "name", key.substring(9), "content");
  }
  if (key.startsWith("seo:property:")) {
    return _attribute("meta", "property", key.substring(13), "content");
  }
  if (key.startsWith("seo:link:")) {
    return _attribute("link", "rel", key.substring(9), "href");
  }
  return switch (key) {
    "screen:width" => window.innerWidth,
    "screen:height" => window.innerHeight,
    "screen:screenWidth" => window.screen.width,
    "screen:screenHeight" => window.screen.height,
    "screen:pixelRatio" => window.devicePixelRatio.toDouble(),
    "screen:mobile" => window.innerWidth < 768,
    "screen:tablet" => window.innerWidth >= 768 && window.innerWidth < 1024,
    "screen:desktop" => window.innerWidth >= 1024,
    "screen:landscape" => window.innerWidth >= window.innerHeight,
    "screen:portrait" => window.innerWidth < window.innerHeight,
    "screen:touch" => window.navigator.maxTouchPoints > 0,
    "media:dark" => _dark.matches,
    "media:reduced" => _reduced.matches,
    "browser:online" => window.navigator.onLine,
    "browser:visible" => document.visibilityState == "visible",
    "browser:focused" => document.hasFocus(),
    "browser:language" => window.navigator.language,
    "browser:userAgent" => window.navigator.userAgent,
    "environment:browser" => true,
    "environment:static" =>
      _attribute("meta", "name", "tutisella-static-page", "content") != null,
    "environment:debug" =>
      _attribute("meta", "name", "tutisella-debug", "content") == "1",
    "url:href" => location.href,
    "url:path" => location.pathname,
    "url:origin" => location.origin,
    "url:host" => location.host,
    "url:hash" => location.hash,
    "url:query" => Uri.parse(location.href).query,
    "seo:title" => document.title,
    "seo:language" => document.documentElement?.getAttribute("lang"),
    _ => null,
  };
}

T withPageInfo<T>(
  T Function() builder, {
  required String path,
  required Seo seo,
  required bool isStatic,
  required bool isDebugMode,
}) {
  return builder();
}
