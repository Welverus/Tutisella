import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:convert';
import 'dart:math' as math;

import 'package:tutisella/src/utils/core/default_home.dart';
import 'package:tutisella/src/utils/core/default_not_found.dart';

import '../pickers/picker_types.dart';
import '../helpers/print.dart' as log;
import '../lang/lang_core.dart';
import '../animation/motion.dart';
import '../core/page_info_web.dart' as page_info;
import 'toast_position.dart';
import '../animation/animation_types.dart';
import '../animation/game_types.dart';

import 'package:tutisella/tutisella.dart' show Block, Page;
import 'package:web/web.dart' as web;

import '../../attributes.dart';
import '../../decoration.dart';
import '../pickers/picker_options.dart';
part '../pickers/picker_context.dart';
part '../pickers/picker_theme.dart';
part '../pickers/picker_api.dart';
part 'state_operations.dart';
part 'overlay_web.dart';
part 'toast_web.dart';
part 'modal_web.dart';
part 'dialog_web.dart';
part 'input_state.dart';
part '../navigator/navigator_web.dart';
part '../pickers/pickers_web.dart';
part '../pickers/date_pickers.dart';
part '../pickers/time_pickers.dart';
part '../pickers/color_picker.dart';
part '../pickers/value_pickers.dart';
part '../pickers/file_pickers.dart';
part '../animation/animation_web.dart';
part '../animation/game_web.dart';
part '../lang/lang_web.dart';

List<Page> Function()? _pages;
Map<String, dynamic> _pageData = {};
final Map<(String, String), _EventBinding> _bindings = {};
const Set<String> _windowEvents = {
  'afterprint',
  'beforeprint',
  'beforeunload',
  'hashchange',
  'languagechange',
  'message',
  'messageerror',
  'offline',
  'online',
  'pagehide',
  'pagereveal',
  'pageshow',
  'pageswap',
  'popstate',
  'rejectionhandled',
  'storage',
  'unhandledrejection',
  'unload',
  'resize',
  'load',
  'error',
  'scroll',
};

void initReactiveClient(List<Page> Function() pages, {String buildId = ""}) {
  if (buildId.isNotEmpty &&
      _navigationMeta(web.document, "tutisella-build") != buildId) {
    log.error(
      "Sayfa ve JavaScript sürümleri uyuşmuyor. Sayfayı yeniden yükleyin.",
      sender: "NAVIGATOR",
    );
    return;
  }
  try {
    final encoded = web.document.head
        ?.querySelector('meta[name="tutisella-page-data"]')
        ?.getAttribute("content");
    _pageData = encoded == null
        ? {}
        : jsonDecode(utf8.decode(base64Decode(encoded)))
              as Map<String, dynamic>;
  } catch (e) {
    log.error("Sayfa verileri okunamadı.", sender: "CLIENT");
    return;
  }
  _syncClientLang(web.document);
  _pages = pages;
  page_info.initPageInfo(setState);
  final page = _renderCurrentPage(initial: true);
  _initNavigator(buildId);
  _runPageLifecycle(page?.pageStarted, _navigationScope, defer: true);
}

Page? _currentPage() {
  final path =
      _navigationMeta(web.document, "tutisella-route") ??
      _navigationMeta(web.document, "tutisella-static-page") ??
      web.window.location.pathname;
  for (final page in _pages?.call() ?? <Page>[]) {
    if (page.path == path) {
      return page;
    }
  }
  if (path == "/") return defaultHomePage;
  if (path == "/404") return defaultNotFoundPage;
  return null;
}

/// [🇬🇧] Triggers a reactive re-render of the active client page.
///
/// [🇹🇷] Etkin istemci sayfasının tepkisel olarak yeniden çizilmesini tetikler.
///
/// [🇮🇳] सक्रिय क्लाइंट पेज के रिएक्टिव री-रेंडर को ट्रिगर करता है।
///
/// Example:
/// ```dart
/// setState();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
void setState() {
  if (!_isCurrentNavigationScope) return;
  _renderCurrentPage();
}

void _pruneMotionResources() {
  if (_motionPlayers.isNotEmpty) {
    for (final player in _motionPlayers.values.toList()) {
      if (!player.element.isConnected) {
        player.cancel();
      }
    }
  }
  if (_games.isNotEmpty) {
    for (final game in _games.values.toList()) {
      if (!game.element.isConnected) {
        game.stop();
      }
    }
  }
}

Page? _renderCurrentPage({bool initial = false}) {
  if (_pages == null) return null;
  final body = web.document.body;
  if (body == null) return null;
  return page_info.trackPageInfo(() {
    final page = _currentPage();
    final scrollbarCSS = page?.decoration?.scrollBar?.toRootCSS() ?? "";
    final scrollbarStyle = web.document.getElementById(
      "tutisella-page-scrollbar",
    );
    if (scrollbarStyle != null && scrollbarStyle.textContent != scrollbarCSS) {
      scrollbarStyle.textContent = scrollbarCSS;
    }
    final contents = _prepareState(page);
    final style = page?.decoration?.toStyle() ?? "";
    final html = StringBuffer();
    for (int i = 0; i < contents.length; i++) {
      html.write(contents[i].toHTML(path: "$i"));
    }
    if (!initial || page_info.hasPageInfoReads) {
      if (body.getAttribute("style") != style) {
        body.setAttribute("style", style);
      }
      final template = _stateTemplate(html.toString());
      _patchChildren(body, template.content);
    }
    _registerEvents(page, contents);
    _pruneMotionResources();
    return page;
  });
}

class _EventBinding {
  final web.EventTarget target;
  final web.EventTarget element;
  final String name;
  EventCallback callback;
  late final JSFunction listener;
  _EventBinding(this.target, this.element, this.name, this.callback) {
    final scope = _navigationScope;
    listener = Zone.current.bindUnaryCallbackGuarded<web.Event>((event) {
      if (scope != _navigationScope) return;
      runZoned(
        () => callback(_createDetails(event, element)),
        zoneValues: {_navigationScopeKey: scope},
      );
    }).toJS;
    target.addEventListener(name, listener);
  }
  void dispose() {
    target.removeEventListener(name, listener);
  }
}

void _registerEvents(Page? page, List<Block> contents) {
  final active = <(String, String)>{};
  if (page != null) {
    _registerPageEvents(web.window, "@window", page.windowEvents, active);
    _registerPageEvents(web.document, "@document", page.documentEvents, active);
  }
  for (int i = 0; i < contents.length; i++) {
    _registerElement(contents[i], "$i", active);
  }
  for (final entry in _overlays.values) {
    final block = entry.resolved;
    if (block != null) {
      _registerElement(block, entry.id, active);
    }
  }
  _bindings.removeWhere((key, binding) {
    if (active.contains(key)) return false;
    binding.dispose();
    return true;
  });
}

void _registerElement(
  Block element,
  String path,
  Set<(String, String)> active,
) {
  final callbacks = _stateCallbacks(element);
  final change = _stateChanges[element.id];
  if (callbacks.isNotEmpty || change != null) {
    final node = web.document.querySelector('[data-tutisella-id="$path"]');
    if (node != null) {
      _applyLiveState(element, node);
      for (final entry in callbacks.entries) {
        final key = (path, entry.key);
        active.add(key);
        final web.EventTarget target =
            _windowEvents.contains(entry.key) &&
                const {'body', 'frameset'}.contains(element.tag.toLowerCase())
            ? web.window
            : node;
        final old = _bindings[key];
        if (old != null && old.target == target && old.element == node) {
          old.callback = entry.value;
        } else {
          old?.dispose();
          _bindings[key] = _EventBinding(target, node, entry.key, entry.value);
        }
      }
    }
  }
  final children = element.contents ?? <Block>[];
  for (int i = 0; i < children.length; i++) {
    _registerElement(children[i], "$path-$i", active);
  }
}

void _registerPageEvents(
  web.EventTarget target,
  String path,
  Map<String, EventCallback> events,
  Set<(String, String)> active,
) {
  for (final entry in events.entries) {
    final key = (path, entry.key);
    active.add(key);
    final old = _bindings[key];
    if (old != null && old.target == target) {
      old.callback = entry.value;
    } else {
      old?.dispose();
      _bindings[key] = _EventBinding(target, target, entry.key, entry.value);
    }
  }
}

EventDetails _createDetails(web.Event event, web.EventTarget element) {
  return EventDetails(
    type: event.type,
    target: EventTargetDetails(
      (property) => _readProperty(event.target, property),
    ),
    currentTarget: EventTargetDetails(
      (property) => _readProperty(element, property),
    ),
    read: (property) => _readProperty(event, property),
    preventDefault: () => event.preventDefault(),
    stopPropagation: () => event.stopPropagation(),
    stopImmediatePropagation: () => event.stopImmediatePropagation(),
  );
}

Object? _readProperty(JSObject? object, String property) {
  JSAny? value = object;
  for (final key in property.split(".")) {
    if (value == null || !value.isA<JSObject>()) return null;
    value = (value as JSObject).getProperty<JSAny?>(key.toJS);
  }
  if (value == null) return null;
  if (value.isA<JSString>() ||
      value.isA<JSNumber>() ||
      value.isA<JSBoolean>()) {
    return value.dartify();
  }
  return null;
}

bool _matches(web.Node oldNode, web.Node newNode) {
  if (oldNode.nodeType != newNode.nodeType ||
      oldNode.nodeName != newNode.nodeName) {
    return false;
  }
  if (oldNode.nodeType != 1) return true;
  final oldElement = oldNode as web.Element;
  final newElement = newNode as web.Element;
  final oldId = oldElement.id;
  final newId = newElement.id;
  final oldExplicit = oldId.isNotEmpty && !oldId.startsWith("tutisella-auto-");
  final newExplicit = newId.isNotEmpty && !newId.startsWith("tutisella-auto-");
  if (oldExplicit || newExplicit) {
    return oldExplicit && newExplicit && oldId == newId;
  }
  return oldElement.getAttribute("data-tutisella-id") ==
          newElement.getAttribute("data-tutisella-id") &&
      oldElement.getAttribute("data-tutisella-style") ==
          newElement.getAttribute("data-tutisella-style");
}

void _patchChildren(web.Node current, web.Node next) {
  final preserved = current == web.document.body ? _overlayRoot : null;
  for (int i = 0; i < next.childNodes.length; i++) {
    final newNode = next.childNodes.item(i)!;
    final oldNode = current.childNodes.item(i);
    if (oldNode == null) {
      current.appendChild(newNode.cloneNode(true));
      continue;
    }
    if (oldNode == preserved) {
      current.insertBefore(newNode.cloneNode(true), preserved);
      continue;
    }
    if (_matches(oldNode, newNode)) {
      _patchNode(oldNode, newNode);
      continue;
    }
    web.Node? match;
    for (int j = i + 1; j < current.childNodes.length; j++) {
      final candidate = current.childNodes.item(j)!;
      if (candidate == preserved) continue;
      if (_matches(candidate, newNode)) {
        match = candidate;
        break;
      }
    }
    if (match != null) {
      current.insertBefore(match, oldNode);
      _patchNode(match, newNode);
    } else {
      current.insertBefore(newNode.cloneNode(true), oldNode);
    }
  }
  final count = next.childNodes.length + (preserved == null ? 0 : 1);
  while (current.childNodes.length > count) {
    final last = current.lastChild!;
    final node = last == preserved ? last.previousSibling : last;
    if (node == null) break;
    current.removeChild(node);
  }
}

void _patchNode(web.Node current, web.Node next) {
  if (current.nodeType != 1) {
    if (current.nodeValue != next.nodeValue) {
      current.nodeValue = next.nodeValue;
    }
    return;
  }
  final oldElement = current as web.Element;
  final newElement = next as web.Element;
  final inputUpdate = _prepareInputUpdate(oldElement, newElement);
  final motionUpdate =
      newElement.hasAttribute("data-motion-switch") ||
          newElement.hasAttribute("data-motion-size")
      ? _prepareMotionUpdate(oldElement, newElement)
      : null;
  for (int i = oldElement.attributes.length - 1; i >= 0; i--) {
    final attr = oldElement.attributes.item(i)!;
    if (!newElement.hasAttribute(attr.name)) {
      oldElement.removeAttribute(attr.name);
    }
  }
  for (int i = 0; i < newElement.attributes.length; i++) {
    final attr = newElement.attributes.item(i)!;
    if (oldElement.getAttribute(attr.name) != attr.value) {
      oldElement.setAttribute(attr.name, attr.value);
    }
  }
  _patchChildren(current, next);
  inputUpdate?.call();
  motionUpdate?.call();
}
