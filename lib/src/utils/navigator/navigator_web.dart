part of '../state/reactive_web.dart';

/// [🇬🇧] Manages client-side page navigation, preloading, caching, and browser history.
///
/// [🇹🇷] İstemci tarafı sayfa geçişlerini, ön yüklemeyi, önbelleği ve tarayıcı geçmişini yönetir.
///
/// [🇮🇳] क्लाइंट-साइड पेज नेविगेशन, प्रीलोडिंग, कैशिंग और ब्राउज़र हिस्ट्री को प्रबंधित करता है।
///
/// Example:
/// ```dart
/// await Navigator.goPage("/docs");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Navigator {
  Navigator._();
  static bool get isNavigating => _navigationRequest != null;
  static int get cacheCount {
    _navigationCache.removeWhere((_, value) => value.expired);
    return _navigationCache.length;
  }

  static Future<bool> goPage(String path) async {
    if (!_isCurrentNavigationScope || !_navigationInitialized) return false;
    final uri = Uri.tryParse(path);
    if (uri != null &&
        (uri.scheme == "http" || uri.scheme == "https") &&
        uri.host.isNotEmpty &&
        uri.userInfo.isEmpty &&
        uri.origin != web.window.location.origin) {
      web.window.location.assign(uri.toString());
      return true;
    }
    return _navigate(path, _NavigationMode.push);
  }

  static Future<bool> replacePage(String path) {
    return _navigate(path, _NavigationMode.replace);
  }

  static Future<bool> reloadPage() {
    return _navigate(
      web.window.location.href,
      _NavigationMode.replace,
      fresh: true,
    );
  }

  static Future<bool> preloadPage(String path) {
    return _preloadPage(path);
  }

  static void backPage() {
    if (_isCurrentNavigationScope) web.window.history.back();
  }

  static void forwardPage() {
    if (_isCurrentNavigationScope) web.window.history.forward();
  }

  static void clearPageCache() {
    if (_isCurrentNavigationScope) _clearNavigationCache();
  }
}

enum _NavigationMode { push, replace, pop }

class _NavigationPayload {
  final String html;
  final Uri url;
  final String? etag;
  final bool cacheAllowed;
  const _NavigationPayload(this.html, this.url, this.etag, this.cacheAllowed);
}

class _CachedNavigation {
  final _NavigationPayload payload;
  final String build;
  final DateTime expiresAt;
  _CachedNavigation(this.payload, this.build, Duration duration)
    : expiresAt = DateTime.now().add(duration);
  bool get expired => !DateTime.now().isBefore(expiresAt);
}

final Object _navigationScopeKey = Object();
int _navigationScope = 0;
bool get _isCurrentNavigationScope {
  final scope = Zone.current[_navigationScopeKey];
  return scope == null || scope == _navigationScope;
}

void _runPageLifecycle(
  FutureOr<void> Function()? callback,
  int scope, {
  bool defer = false,
}) {
  if (callback == null) return;
  runZoned(() {
    final future = defer
        ? Future<void>.microtask(() async {
            if (scope != _navigationScope) return;
            await callback();
          })
        : Future<void>.sync(callback);
    unawaited(
      future.catchError((Object e, StackTrace stack) {
        log.error("Sayfa yaşam döngüsü hatası: $e", sender: "NAVIGATOR");
      }),
    );
  }, zoneValues: {_navigationScopeKey: scope});
}

final Map<String, _CachedNavigation> _navigationCache = {};
final Map<String, web.AbortController> _navigationPreloads = {};
final Map<String, (double, double)> _navigationScroll = {};
const _navigationMaxPages = 12;
const _navigationMaxChars = 2 * 1024 * 1024;
const _navigationMaxPageChars = 512 * 1024;
const _navigationMaxPreloads = 2;
const _navigationTimeout = Duration(seconds: 12);
const _navigationMaxAge = Duration(minutes: 30);
String _navigationBuild = "";
String _navigationEntry = "";
String _navigationPrefix = "";
int _navigationEntryCount = 0;
int _navigationSerial = 0;
int _navigationCacheEpoch = 0;
Uri? _navigationUrl;
web.AbortController? _navigationRequest;
Timer? _navigationHover;
String? _navigationHoverUrl;
bool _navigationInitialized = false;
bool _navigationStatic = false;
String? _navigationMeta(web.Document document, String name) {
  return document.head
      ?.querySelector('meta[name="$name"]')
      ?.getAttribute("content");
}

Uri? _navigationUri(String path) {
  try {
    final current = Uri.parse(web.window.location.href);
    var uri = current.resolve(path);
    if (uri.origin != current.origin ||
        (uri.scheme != "http" && uri.scheme != "https") ||
        uri.userInfo.isNotEmpty) {
      return null;
    }
    if (_clientSupportedLangs.isNotEmpty &&
        !uri.path.startsWith("/assets/") &&
        !uri.path.startsWith("/_tutisella/") &&
        uri.path != "/assets" &&
        uri.path != "/main.js") {
      final split = splitLangPath(uri.path, _clientSupportedLangs);
      if (split.lang == null) {
        final targetLang = _clientLang.isNotEmpty
            ? _clientLang
            : _clientDefaultLang;
        if (targetLang.isNotEmpty) {
          uri = uri.replace(path: joinLangPath(targetLang, uri.path));
        }
      }
    }
    return uri;
  } catch (_) {
    return null;
  }
}

String _navigationKey(Uri uri) {
  return uri.removeFragment().toString();
}

Page? _navigationPage(Uri uri) {
  final pages = _pages?.call() ?? <Page>[];
  final routePath = _clientSupportedLangs.isEmpty
      ? uri.path
      : splitLangPath(uri.path, _clientSupportedLangs).path;
  if (!_navigationStatic) {
    return Page.find(pages, routePath);
  }
  for (final page in pages) {
    if (page.path == routePath && page.exportStatic == true) {
      return page;
    }
  }
  if (routePath != "/") {
    final path = routePath.endsWith("/")
        ? routePath.substring(0, routePath.length - 1)
        : "$routePath/";
    for (final page in pages) {
      if (page.path == path && page.exportStatic == true) {
        return page;
      }
    }
  }
  return null;
}

String _newNavigationEntry() {
  return "$_navigationPrefix-${++_navigationEntryCount}";
}

String? _readNavigationEntry(JSAny? state) {
  if (state == null || !state.isA<JSString>()) return null;
  final value = (state as JSString).toDart;
  return value.startsWith("$_navigationPrefix-") ? value : null;
}

void _saveNavigationScroll() {
  if (_navigationEntry.isEmpty) return;
  _navigationScroll.remove(_navigationEntry);
  _navigationScroll[_navigationEntry] = (
    web.window.scrollX.toDouble(),
    web.window.scrollY.toDouble(),
  );
  while (_navigationScroll.length > 50) {
    _navigationScroll.remove(_navigationScroll.keys.first);
  }
}

void _restoreNavigationScroll(Uri uri, {String? entry}) {
  final position = _navigationScroll[entry];
  if (position != null) {
    web.window.scrollTo(position.$1.toJS, position.$2);
    return;
  }
  if (uri.fragment.isNotEmpty) {
    final anchor = web.document.getElementById(uri.fragment);
    if (anchor != null) {
      anchor.scrollIntoView();
      return;
    }
  }
  web.window.scrollTo(0.toJS, 0);
}

void _clearNavigationCache() {
  _navigationCacheEpoch++;
  _navigationCache.clear();
  _navigationHover?.cancel();
  _navigationHover = null;
  _navigationHoverUrl = null;
  for (final controller in _navigationPreloads.values) {
    controller.abort();
  }
  _navigationPreloads.clear();
}

_CachedNavigation? _cachedNavigation(String key) {
  final item = _navigationCache.remove(key);
  if (item == null || item.expired || item.build != _navigationBuild) {
    return null;
  }
  _navigationCache[key] = item;
  return item;
}

void _rememberNavigation(
  String key,
  _NavigationPayload payload,
  web.Document document,
  Page page,
  int epoch,
) {
  if (epoch != _navigationCacheEpoch) return;
  _navigationCache.remove(key);
  final build = _navigationMeta(document, "tutisella-build");
  final duration =
      int.tryParse(_navigationMeta(document, "tutisella-cache") ?? "") ?? 0;
  if (!page.cacheEnabled ||
      !payload.cacheAllowed ||
      build != _navigationBuild ||
      duration <= 0 ||
      page.cacheDuration.inMilliseconds <= 0 ||
      (!_navigationStatic && payload.etag == null) ||
      payload.html.length > _navigationMaxPageChars) {
    return;
  }
  final milliseconds = [
    duration,
    page.cacheDuration.inMilliseconds,
    _navigationMaxAge.inMilliseconds,
  ].reduce((a, b) => a < b ? a : b);
  _navigationCache[key] = _CachedNavigation(
    payload,
    build!,
    Duration(milliseconds: milliseconds),
  );
  _navigationCache.removeWhere((_, item) => item.expired);
  while (_navigationCache.length > _navigationMaxPages ||
      _navigationCache.values.fold<int>(
            0,
            (size, item) => size + item.payload.html.length,
          ) >
          _navigationMaxChars) {
    _navigationCache.remove(_navigationCache.keys.first);
  }
}

bool _noNavigationCache(web.Response response) {
  return (response.headers.get("Cache-Control") ?? "").toLowerCase().contains(
    "no-store",
  );
}

bool _unsupportedNavigationHeaders(web.Response response) {
  return const [
    "Content-Security-Policy",
    "Content-Security-Policy-Report-Only",
    "Cross-Origin-Opener-Policy",
    "Cross-Origin-Embedder-Policy",
    "Permissions-Policy",
    "Referrer-Policy",
    "Content-Disposition",
    "Clear-Site-Data",
    "Refresh",
  ].any((header) => response.headers.has(header));
}

Future<_NavigationPayload?> _fetchNavigation(
  Uri uri,
  web.AbortController controller, {
  required bool fresh,
  required bool preload,
}) async {
  final key = _navigationKey(uri);
  final page = _navigationPage(uri);
  final cached = fresh || preload || page?.cacheEnabled != true
      ? null
      : _cachedNavigation(key);
  final timer = Timer(_navigationTimeout, () => controller.abort());
  try {
    if (_navigationStatic && cached != null) {
      final version = await web.window
          .fetch(
            "/_tutisella/navigation-version.txt".toJS,
            web.RequestInit(
              method: "GET",
              cache: "no-store",
              credentials: "same-origin",
              mode: "same-origin",
              redirect: "error",
              signal: controller.signal,
            ),
          )
          .toDart;
      if (version.ok) {
        final value = (await version.text().toDart).toDart.trim();
        if (value == cached.build && !cached.expired) {
          return cached.payload;
        }
        if (value != _navigationBuild) return null;
      }
      _navigationCache.remove(key);
    }
    final headers = web.Headers();
    headers.set("Accept", "text/html");
    if (!_navigationStatic && cached?.payload.etag != null) {
      headers.set("If-None-Match", cached!.payload.etag!);
    }
    final response = await web.window
        .fetch(
          key.toJS,
          web.RequestInit(
            method: "GET",
            headers: headers,
            cache: "no-store",
            credentials: "same-origin",
            mode: "same-origin",
            redirect: "follow",
            signal: controller.signal,
          ),
        )
        .toDart;
    if (_unsupportedNavigationHeaders(response)) return null;
    if (response.status == 304) {
      if (cached != null &&
          !_noNavigationCache(response) &&
          response.headers.get("ETag") == cached.payload.etag) {
        return cached.payload;
      }
      _navigationCache.remove(key);
      return null;
    }
    if (!response.ok || (!_navigationStatic && response.redirected)) {
      return null;
    }
    final type = response.headers
        .get("Content-Type")
        ?.split(";")
        .first
        .trim()
        .toLowerCase();
    if (type != "text/html") return null;
    final url = _navigationUri(response.url);
    if (url == null || _navigationPage(url)?.path != page?.path) return null;
    if ((int.tryParse(response.headers.get("Content-Length") ?? "") ?? 0) >
        _navigationMaxPageChars) {
      return null;
    }
    final html = (await response.text().toDart).toDart;
    if (html.length > _navigationMaxPageChars) return null;
    return _NavigationPayload(
      html,
      url,
      response.headers.get("ETag"),
      !_noNavigationCache(response),
    );
  } finally {
    timer.cancel();
  }
}

web.Document? _parseNavigation(_NavigationPayload payload, Page page) {
  final document = web.DOMParser().parseFromString(
    payload.html.toJS,
    "text/html",
  );
  if (document.body == null ||
      document.head == null ||
      _navigationMeta(document, "tutisella-route") != page.path ||
      _navigationMeta(document, "tutisella-build") != _navigationBuild ||
      (_navigationMeta(document, "tutisella-static-page") != null) !=
          _navigationStatic ||
      document.querySelector(
            "base, meta[http-equiv], body script, body iframe, body object, body embed",
          ) !=
          null) {
    return null;
  }
  final scripts = document.head!.querySelectorAll(
    'script:not([type="application/ld+json"])',
  );
  final current = web.document.head?.querySelectorAll(
    'script:not([type="application/ld+json"])',
  );
  if (current == null || current.length != scripts.length) return null;
  for (int i = 0; i < scripts.length; i++) {
    final script = scripts.item(i) as web.Element;
    final old = current.item(i) as web.Element;
    final source = script.getAttribute("src");
    if (_navigationOuterHTML(script) != _navigationOuterHTML(old) ||
        (source != null && source != "/main.js?v=$_navigationBuild") ||
        (source == null &&
            !script.hasAttribute("data-tutisella-live-reload"))) {
      return null;
    }
  }
  return document;
}

Future<bool> _preloadPage(String path) async {
  if (!_navigationInitialized || !_isCurrentNavigationScope) return false;
  final uri = _navigationUri(path);
  if (uri == null) return false;
  final page = _navigationPage(uri);
  if (page == null ||
      !page.cacheEnabled ||
      !page.preloadEnabled ||
      page.cacheDuration.inMilliseconds <= 0) {
    return false;
  }
  final key = _navigationKey(uri);
  if (_navigationKey(_navigationUrl ?? uri) == key) return false;
  if (_cachedNavigation(key) != null) return true;
  if (_navigationPreloads.containsKey(key) ||
      _navigationPreloads.length >= _navigationMaxPreloads) {
    return false;
  }
  final controller = web.AbortController();
  final epoch = _navigationCacheEpoch;
  _navigationPreloads[key] = controller;
  try {
    final payload = await _fetchNavigation(
      uri,
      controller,
      fresh: true,
      preload: true,
    );
    if (payload == null ||
        controller.signal.aborted ||
        epoch != _navigationCacheEpoch) {
      return false;
    }
    final document = _parseNavigation(payload, page);
    if (document == null ||
        _navigationMeta(document, "tutisella-preload") != "1") {
      return false;
    }
    _rememberNavigation(key, payload, document, page, epoch);
    return _navigationCache.containsKey(key);
  } catch (_) {
    return false;
  } finally {
    if (_navigationPreloads[key] == controller) {
      _navigationPreloads.remove(key);
    }
  }
}

String _navigationOuterHTML(web.Element element) {
  return (element.outerHTML as JSString).toDart;
}

void _syncNavigationHead(web.HTMLHeadElement target) {
  final head = web.document.head!;
  web.Element? anchor = head.firstElementChild;
  for (int i = 0; i < target.children.length; i++) {
    final desired = target.children.item(i)!;
    if (anchor != null &&
        _navigationOuterHTML(anchor) == _navigationOuterHTML(desired)) {
      anchor = anchor.nextElementSibling;
      continue;
    }
    var match = anchor;
    while (match != null &&
        _navigationOuterHTML(match) != _navigationOuterHTML(desired)) {
      match = match.nextElementSibling;
    }
    final web.Node node = match ?? desired.cloneNode(true);
    head.insertBefore(node, anchor);
  }
  while (anchor != null) {
    final next = anchor.nextElementSibling;
    anchor.remove();
    anchor = next;
  }
}

List<String> _navigationStyles(web.Document document) {
  final nodes = document.head?.querySelectorAll('link[rel~="stylesheet"]');
  return [
    for (int i = 0; i < (nodes?.length ?? 0); i++)
      _navigationOuterHTML(nodes!.item(i) as web.Element),
  ];
}

bool _sameNavigationStyles(web.Document document) {
  final current = _navigationStyles(web.document);
  final next = _navigationStyles(document);
  if (current.length != next.length) return false;
  for (int i = 0; i < current.length; i++) {
    if (current[i] != next[i]) return false;
  }
  return true;
}

void _resetNavigationState() {
  _clearGames();
  _clearMotionPlayers();
  _cancelActiveFilePicker?.call();
  for (final binding in _bindings.values) {
    binding.dispose();
  }
  _bindings.clear();
  for (final modal in _modals.toList()) {
    _finishModal(modal, null);
  }
  for (final toast in _toasts.values.toList()) {
    toast.timer?.cancel();
    toast.watch.stop();
    _unmountOverlay(toast.id);
    toast.shell.remove();
  }
  _toasts.clear();
  for (final id in _overlays.keys.toList()) {
    _unmountOverlay(id);
  }
  _overlayRoot?.remove();
  _overlayRoot = null;
  _stateChanges.clear();
  _stateBases.clear();
}

bool _nativeNavigation(Uri uri, _NavigationMode mode) {
  _clearNavigationCache();
  if (mode == _NavigationMode.pop ||
      uri.toString() == web.window.location.href) {
    web.window.location.reload();
  } else if (mode == _NavigationMode.replace) {
    web.window.location.replace(uri.toString());
  } else {
    web.window.location.assign(uri.toString());
  }
  return true;
}

Future<bool> _navigate(
  String path,
  _NavigationMode mode, {
  bool fresh = false,
  String? popEntry,
}) async {
  if (!_isCurrentNavigationScope || !_navigationInitialized) return false;
  final uri = _navigationUri(path);
  if (uri == null) return false;
  final serial = ++_navigationSerial;
  _navigationRequest?.abort();
  _navigationRequest = null;
  _navigationHover?.cancel();
  _navigationHover = null;
  _navigationHoverUrl = null;
  _navigationPreloads.remove(_navigationKey(uri))?.abort();
  final page = _navigationPage(uri);
  if (page == null) return _nativeNavigation(uri, mode);
  if (mode != _NavigationMode.pop) _saveNavigationScroll();
  if (!fresh &&
      mode != _NavigationMode.pop &&
      _navigationUrl != null &&
      _navigationKey(uri) == _navigationKey(_navigationUrl!) &&
      uri.fragment != _navigationUrl!.fragment) {
    final history = web.window.history;
    if (mode == _NavigationMode.push) {
      _navigationEntry = _newNavigationEntry();
      history.pushState(_navigationEntry.toJS, "", uri.toString());
    } else {
      history.replaceState(_navigationEntry.toJS, "", uri.toString());
    }
    _navigationUrl = uri;
    setState();
    _restoreNavigationScroll(uri);
    return true;
  }
  final controller = web.AbortController();
  _navigationRequest = controller;
  final epoch = _navigationCacheEpoch;
  var committing = false;
  try {
    var payload = await _fetchNavigation(
      uri,
      controller,
      fresh: fresh,
      preload: false,
    );
    if (serial != _navigationSerial) return false;
    if (controller.signal.aborted) {
      if (mode == _NavigationMode.pop) {
        return _nativeNavigation(uri, mode);
      }
      return false;
    }
    if (epoch != _navigationCacheEpoch) {
      payload = await _fetchNavigation(
        uri,
        controller,
        fresh: true,
        preload: false,
      );
      if (serial != _navigationSerial) return false;
      if (controller.signal.aborted) {
        if (mode == _NavigationMode.pop) {
          return _nativeNavigation(uri, mode);
        }
        return false;
      }
    }
    if (payload == null) return _nativeNavigation(uri, mode);
    final document = _parseNavigation(payload, page);
    if (document == null || !_sameNavigationStyles(document)) {
      return _nativeNavigation(uri, mode);
    }
    final encoded = _navigationMeta(document, "tutisella-page-data");
    if (encoded == null) return _nativeNavigation(uri, mode);
    final data =
        jsonDecode(utf8.decode(base64Decode(encoded))) as Map<String, dynamic>;
    final target = uri.hasFragment
        ? payload.url.replace(fragment: uri.fragment)
        : payload.url;
    _rememberNavigation(_navigationKey(uri), payload, document, page, epoch);
    final oldPage = _currentPage();
    final oldScope = _navigationScope;
    if (mode != _NavigationMode.pop) _saveNavigationScroll();
    committing = true;
    final history = web.window.history;
    if (mode == _NavigationMode.push && target != _navigationUrl) {
      _navigationEntry = _newNavigationEntry();
      history.pushState(_navigationEntry.toJS, "", target.toString());
    } else if (mode == _NavigationMode.pop) {
      _navigationEntry = popEntry ?? _newNavigationEntry();
      history.replaceState(_navigationEntry.toJS, "", target.toString());
    } else {
      _navigationScroll.remove(_navigationEntry);
      history.replaceState(_navigationEntry.toJS, "", target.toString());
    }
    _navigationUrl = target;
    _navigationScope++;
    _resetNavigationState();
    _runPageLifecycle(oldPage?.pageClosed, oldScope);
    _syncNavigationHead(document.head!);
    _syncClientLang(web.document);
    final language = document.documentElement?.getAttribute("lang");
    if (language != null) {
      web.document.documentElement?.setAttribute("lang", language);
    }
    final body = web.document.body!;
    final source = document.body!;
    for (int i = body.attributes.length - 1; i >= 0; i--) {
      final attribute = body.attributes.item(i)!;
      if (!source.hasAttribute(attribute.name)) {
        body.removeAttribute(attribute.name);
      }
    }
    for (int i = 0; i < source.attributes.length; i++) {
      final attribute = source.attributes.item(i)!;
      body.setAttribute(attribute.name, attribute.value);
    }
    while (body.firstChild != null) {
      body.removeChild(body.firstChild!);
    }
    for (int i = 0; i < source.childNodes.length; i++) {
      body.appendChild(source.childNodes.item(i)!.cloneNode(true));
    }
    _pageData = data;
    final nextPage = runZoned(
      () => _renderCurrentPage(),
      zoneValues: {_navigationScopeKey: _navigationScope},
    );
    _restoreNavigationScroll(
      target,
      entry: mode == _NavigationMode.pop ? _navigationEntry : null,
    );
    _runPageLifecycle(nextPage?.pageStarted, _navigationScope, defer: true);
    return true;
  } catch (e) {
    if (serial != _navigationSerial) return false;
    if (committing || mode == _NavigationMode.pop) {
      return _nativeNavigation(uri, mode);
    }
    log.warning("Sayfa yüklenemedi: $e", sender: "NAVIGATOR");
    return false;
  } finally {
    if (_navigationRequest == controller) {
      _navigationRequest = null;
    }
  }
}

web.Element? _navigationAnchor(web.Event event) {
  final target = event.target;
  if (target == null || !target.isA<web.Element>()) return null;
  final anchor = (target as web.Element).closest(
    'a[data-tutisella-navigate="1"][href]',
  );
  if (anchor == null ||
      anchor.hasAttribute("download") ||
      anchor.hasAttribute("ping")) {
    return null;
  }
  final destination = anchor.getAttribute("target");
  if (destination != null &&
      destination.isNotEmpty &&
      destination.toLowerCase() != "_self") {
    return null;
  }
  return anchor;
}

void _initNavigator(String buildId) {
  if (_navigationInitialized || buildId.isEmpty) return;
  _navigationInitialized = true;
  _navigationBuild = buildId;
  _navigationStatic =
      _navigationMeta(web.document, "tutisella-static-page") != null;
  _navigationUrl = Uri.parse(web.window.location.href);
  _navigationPrefix = "tutisella-${DateTime.now().microsecondsSinceEpoch}";
  _navigationEntry = _newNavigationEntry();
  web.window.history.replaceState(
    _navigationEntry.toJS,
    "",
    web.window.location.href,
  );
  web.window.history.scrollRestoration = "manual";
  web.document.addEventListener(
    "click",
    ((web.MouseEvent event) {
      if (event.defaultPrevented ||
          event.button != 0 ||
          event.ctrlKey ||
          event.metaKey ||
          event.altKey ||
          event.shiftKey) {
        return;
      }
      final anchor = _navigationAnchor(event);
      final href = anchor?.getAttribute("href");
      if (href == null) return;
      final uri = _navigationUri(href);
      if (uri == null || _navigationPage(uri) == null) return;
      if (uri.fragment.contains(":~:text=")) return;
      event.preventDefault();
      unawaited(Navigator.goPage(uri.toString()));
    }).toJS,
  );
  web.document.addEventListener(
    "pointerover",
    ((web.PointerEvent event) {
      if (event.pointerType != "mouse") return;
      final href = _navigationAnchor(event)?.getAttribute("href");
      final uri = href == null ? null : _navigationUri(href);
      if (uri == null || _navigationPage(uri)?.preloadEnabled != true) return;
      final key = _navigationKey(uri);
      if (_navigationHoverUrl == key) return;
      _navigationHover?.cancel();
      _navigationHoverUrl = key;
      _navigationHover = Timer(const Duration(milliseconds: 100), () {
        _navigationHover = null;
        unawaited(Navigator.preloadPage(uri.toString()));
      });
    }).toJS,
  );
  web.document.addEventListener(
    "pointerout",
    ((web.PointerEvent event) {
      final anchor = _navigationAnchor(event);
      final related = event.relatedTarget;
      if (anchor != null &&
          related != null &&
          related.isA<web.Node>() &&
          anchor.contains(related as web.Node)) {
        return;
      }
      _navigationHover?.cancel();
      _navigationHover = null;
      _navigationHoverUrl = null;
    }).toJS,
  );
  web.window.addEventListener(
    "popstate",
    ((web.PopStateEvent event) {
      _saveNavigationScroll();
      final uri = Uri.parse(web.window.location.href);
      final entry = _readNavigationEntry(event.state);
      if (_navigationUrl != null &&
          _navigationKey(uri) == _navigationKey(_navigationUrl!) &&
          _navigationRequest == null) {
        _navigationEntry = entry ?? _newNavigationEntry();
        if (entry == null) {
          web.window.history.replaceState(
            _navigationEntry.toJS,
            "",
            uri.toString(),
          );
        }
        _navigationUrl = uri;
        setState();
        _restoreNavigationScroll(uri, entry: entry);
        return;
      }
      unawaited(
        _navigate(uri.toString(), _NavigationMode.pop, popEntry: entry),
      );
    }).toJS,
  );
  web.window.addEventListener(
    "hashchange",
    ((web.Event event) {
      final uri = Uri.parse(web.window.location.href);
      if (_navigationRequest == null &&
          _navigationUrl != null &&
          _navigationKey(uri) == _navigationKey(_navigationUrl!)) {
        _navigationUrl = uri;
      }
    }).toJS,
  );
  web.window.addEventListener(
    "pageshow",
    ((web.PageTransitionEvent event) {
      if (event.persisted) {
        _clearNavigationCache();
        web.window.location.reload();
      }
    }).toJS,
  );
}
