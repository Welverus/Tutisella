part of '../state/reactive_web.dart';

final Map<String, _WebGameLoop> _games = {};
int? _gameFrame;
double? _lastGameFrame;
final JSFunction _gameFrameCallback = _tickGames.toJS;

class _WebGameCanvas extends GameCanvas {
  final web.HTMLCanvasElement element;
  final web.CanvasRenderingContext2D context;
  _WebGameCanvas(this.element, this.context);
  @override
  int get width => element.width;
  @override
  int get height => element.height;
  @override
  void clear([String? color]) {
    context.save();
    context.resetTransform();
    context.globalAlpha = 1;
    context.clearRect(0, 0, width, height);
    if (color != null) {
      context.fillStyle = color.toJS;
      context.fillRect(0, 0, width, height);
    }
    context.restore();
  }

  @override
  void rectangle(
    double x,
    double y,
    double width,
    double height, {
    String color = "#FFFFFF",
  }) {
    context.fillStyle = color.toJS;
    context.fillRect(x, y, width, height);
  }

  @override
  void circle(double x, double y, double radius, {String color = "#FFFFFF"}) {
    if (radius <= 0) return;
    context.fillStyle = color.toJS;
    context.beginPath();
    context.arc(x, y, radius, 0, math.pi * 2);
    context.fill();
  }

  @override
  void line(
    double x1,
    double y1,
    double x2,
    double y2, {
    String color = "#FFFFFF",
    double width = 1,
  }) {
    context.strokeStyle = color.toJS;
    context.lineWidth = width;
    context.beginPath();
    context.moveTo(x1, y1);
    context.lineTo(x2, y2);
    context.stroke();
  }

  @override
  void text(
    String value,
    double x,
    double y, {
    String color = "#FFFFFF",
    String font = "16px sans-serif",
  }) {
    context.fillStyle = color.toJS;
    context.font = font;
    context.fillText(value, x, y);
  }

  @override
  void save() {
    context.save();
  }

  @override
  void restore() {
    context.restore();
  }

  @override
  void translate(double x, double y) {
    context.translate(x, y);
  }

  @override
  void rotate(double radians) {
    context.rotate(radians);
  }

  @override
  void scale(double x, double y) {
    context.scale(x, y);
  }

  @override
  void opacity(double value) {
    context.globalAlpha = value.clamp(0.0, 1.0);
  }
}

class _WebGameLoop implements GameLoop {
  final String id;
  final web.HTMLCanvasElement element;
  @override
  final GameCanvas canvas;
  final GameUpdate update;
  final GameDraw draw;
  final double fixedStep;
  final int maxSteps;
  final int scope;
  final Zone zone = Zone.current;
  final Set<String> _keys = {};
  final List<(web.EventTarget, String, JSFunction)> _listeners = [];
  bool _running = true;
  bool _stopped = false;
  double _accumulator = 0;
  double _elapsed = 0;
  double _fps = 0;
  double _delta = 0;
  double _pointerX = 0;
  double _pointerY = 0;
  bool _pointerDown = false;
  int? _pointerId;
  _WebGameLoop({
    required this.id,
    required this.element,
    required this.canvas,
    required this.update,
    required this.draw,
    required this.fixedStep,
    required this.maxSteps,
    required this.scope,
  }) {
    _listenInput();
  }
  @override
  bool get isRunning => _running && !_stopped;
  @override
  double get fps => _fps;
  @override
  double get elapsed => _elapsed;
  @override
  double get delta => _delta;
  @override
  double get pointerX => _pointerX;
  @override
  double get pointerY => _pointerY;
  @override
  bool get pointerDown => _pointerDown;
  @override
  bool keyDown(String key) => _keys.contains(key);
  void _listen(web.EventTarget target, String name, JSFunction callback) {
    target.addEventListener(name, callback);
    _listeners.add((target, name, callback));
  }

  void _readPointer(web.PointerEvent event) {
    final rect = element.getBoundingClientRect();
    if (rect.width == 0 || rect.height == 0) return;
    _pointerX = (event.clientX - rect.left) * canvas.width / rect.width;
    _pointerY = (event.clientY - rect.top) * canvas.height / rect.height;
  }

  void _clearInput() {
    _keys.clear();
    _pointerDown = false;
    _pointerId = null;
  }

  void _listenInput() {
    _listen(
      element,
      "keydown",
      ((web.KeyboardEvent event) {
        _keys.add(event.code);
        if (const {
          "Space",
          "ArrowUp",
          "ArrowDown",
          "ArrowLeft",
          "ArrowRight",
        }.contains(event.code)) {
          event.preventDefault();
        }
      }).toJS,
    );
    _listen(
      element,
      "keyup",
      ((web.KeyboardEvent event) {
        _keys.remove(event.code);
      }).toJS,
    );
    _listen(
      element,
      "blur",
      ((web.Event event) {
        _clearInput();
      }).toJS,
    );
    _listen(
      web.window,
      "blur",
      ((web.Event event) {
        _clearInput();
      }).toJS,
    );
    _listen(
      element,
      "pointerdown",
      ((web.PointerEvent event) {
        if (_pointerId != null) return;
        _pointerId = event.pointerId;
        _pointerDown = true;
        _readPointer(event);
        element.focus();
        try {
          element.setPointerCapture(event.pointerId);
        } catch (_) {}
      }).toJS,
    );
    _listen(
      element,
      "pointermove",
      ((web.PointerEvent event) {
        if (_pointerId == null || _pointerId == event.pointerId) {
          _readPointer(event);
        }
      }).toJS,
    );
    for (final name in ["pointerup", "pointercancel", "lostpointercapture"]) {
      _listen(
        element,
        name,
        ((web.PointerEvent event) {
          if (_pointerId != event.pointerId) return;
          _readPointer(event);
          _pointerDown = false;
          _pointerId = null;
        }).toJS,
      );
    }
  }

  void tick(double delta) {
    if (!isRunning) return;
    if (!element.isConnected || scope != _navigationScope) {
      stop();
      return;
    }
    _delta = delta;
    if (delta > 0) {
      _fps = _fps == 0 ? 1 / delta : _fps * 0.9 + (1 / delta) * 0.1;
    }
    _accumulator += math.min(delta, 0.1);
    try {
      zone.run(() {
        int steps = 0;
        while (isRunning && _accumulator >= fixedStep && steps < maxSteps) {
          _accumulator -= fixedStep;
          _elapsed += fixedStep;
          update(this, fixedStep);
          steps++;
        }
        if (steps == maxSteps) {
          _accumulator %= fixedStep;
        }
        if (isRunning) draw(this);
      });
    } catch (e) {
      log.error("Oyun döngüsü durduruldu: $e", sender: "GAME");
      stop();
    }
  }

  @override
  void pause() {
    _running = false;
    _accumulator = 0;
    _clearInput();
    _scheduleGameFrame();
  }

  @override
  void resume() {
    if (_stopped || !element.isConnected) return;
    _running = true;
    _accumulator = 0;
    _scheduleGameFrame();
  }

  @override
  void stop() {
    if (_stopped) return;
    _running = false;
    _stopped = true;
    _clearInput();
    for (final listener in _listeners) {
      listener.$1.removeEventListener(listener.$2, listener.$3);
    }
    _listeners.clear();
    if (_games[id] == this) _games.remove(id);
    _scheduleGameFrame();
  }
}

void _tickGames(double timestamp) {
  _gameFrame = null;
  final previous = _lastGameFrame;
  _lastGameFrame = timestamp;
  final delta = previous == null
      ? 0.0
      : math.max(0.0, (timestamp - previous) / 1000);
  for (final game in _games.values.toList()) {
    game.tick(delta);
  }
  _scheduleGameFrame();
}

void _scheduleGameFrame() {
  final active = _games.values.any((game) => game.isRunning);
  if (!active) {
    final frame = _gameFrame;
    if (frame != null) web.window.cancelAnimationFrame(frame);
    _gameFrame = null;
    _lastGameFrame = null;
    return;
  }
  if (_gameFrame != null) return;
  _gameFrame = web.window.requestAnimationFrame(_gameFrameCallback);
}

/// [🇬🇧] Starts a fixed-timestep 2D game loop attached to a [GameBlock.surface] canvas by [id].
///
/// [🇹🇷] [id] ile belirtilen [GameBlock.surface] tuvaline bağlı sabit adımlı 2B oyun döngüsü başlatır.
///
/// [🇮🇳] [id] से जुड़े [GameBlock.surface] कैनवास पर एक फिक्स्ड-टाइमस्टेप 2D गेम लूप शुरू करता है।
///
/// Example:
/// ```dart
/// startGame("game", update: (g, dt) {}, draw: (g) {});
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
}) {
  if (!_isCurrentNavigationScope) return null;
  final node = web.document.getElementById(id);
  if (node == null ||
      node.localName != "canvas" ||
      updatesPerSecond < 1 ||
      updatesPerSecond > 240 ||
      maxStepsPerFrame < 1 ||
      maxStepsPerFrame > 30) {
    return null;
  }
  final element = node as web.HTMLCanvasElement;
  final context = element.getContext("2d");
  if (context == null) return null;
  _games[id]?.stop();
  final game = _WebGameLoop(
    id: id,
    element: element,
    canvas: _WebGameCanvas(element, context as web.CanvasRenderingContext2D),
    update: update,
    draw: draw,
    fixedStep: 1 / updatesPerSecond,
    maxSteps: maxStepsPerFrame,
    scope: _navigationScope,
  );
  _games[id] = game;
  _scheduleGameFrame();
  return game;
}

/// [🇬🇧] Returns the active [GameLoop] instance for [id], if running.
///
/// [🇹🇷] Çalışıyorsa [id] için etkin [GameLoop] örneğini döndürür.
///
/// [🇮🇳] यदि चल रहा हो, तो [id] के लिए सक्रिय [GameLoop] उदाहरण लौटाता है।
///
/// Example:
/// ```dart
/// final game = getGame("game");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
GameLoop? getGame(String id) {
  if (!_isCurrentNavigationScope) return null;
  return _games[id];
}

/// [🇬🇧] Stops and detaches the active game loop matching [id].
///
/// [🇹🇷] [id] ile eşleşen etkin oyun döngüsünü durdurur ve ayırır.
///
/// [🇮🇳] [id] से मेल खाने वाले सक्रिय गेम लूप को रोकता और अलग करता है।
///
/// Example:
/// ```dart
/// stopGame("game");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
void stopGame(String id) {
  if (!_isCurrentNavigationScope) return;
  _games[id]?.stop();
}

/// [🇬🇧] Stops all running game loops on the current page.
///
/// [🇹🇷] Geçerli sayfada çalışan tüm oyun döngülerini durdurur.
///
/// [🇮🇳] वर्तमान पेज पर चल रहे सभी गेम लूप रोकता है।
///
/// Example:
/// ```dart
/// stopAllGames();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
void stopAllGames() {
  if (!_isCurrentNavigationScope) return;
  _clearGames();
}

void _clearGames() {
  for (final game in _games.values.toList()) {
    game.stop();
  }
  _games.clear();
  _scheduleGameFrame();
}
