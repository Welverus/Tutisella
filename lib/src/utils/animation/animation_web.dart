part of '../state/reactive_web.dart';

final Map<web.Element, _NativeMotionPlayer> _motionPlayers = {};
bool get _reduceMotion {
  return web.window.matchMedia("(prefers-reduced-motion: reduce)").matches;
}

class _NativeMotionPlayer implements MotionPlayer {
  final web.Element element;
  final web.Animation animation;
  final bool keepEnd;
  final Completer<bool> _completion = Completer<bool>();
  _NativeMotionPlayer(this.element, this.animation, this.keepEnd) {
    unawaited(_watch());
  }
  Future<void> _watch() async {
    try {
      await animation.finished.toDart;
      if (!_completion.isCompleted) {
        _completion.complete(true);
      }
      if (!keepEnd && _motionPlayers[element] == this) {
        _motionPlayers.remove(element);
      }
    } catch (_) {
      if (!_completion.isCompleted) {
        _completion.complete(false);
      }
      if (_motionPlayers[element] == this) {
        _motionPlayers.remove(element);
      }
    }
  }

  @override
  Future<bool> get finished => _completion.future;
  @override
  bool get isPlaying => animation.playState == "running";
  @override
  void pause() {
    if (!_completion.isCompleted) animation.pause();
  }

  @override
  void resume() {
    if (!_completion.isCompleted) animation.play();
  }

  @override
  void reverse() {
    if (!_completion.isCompleted) animation.reverse();
  }

  @override
  void finish() {
    if (_completion.isCompleted) return;
    try {
      animation.finish();
    } catch (_) {}
  }

  @override
  void cancel() {
    animation.cancel();
    if (!_completion.isCompleted) {
      _completion.complete(false);
    }
    if (_motionPlayers[element] == this) {
      _motionPlayers.remove(element);
    }
  }

  @override
  void seek(Duration time) {
    if (_completion.isCompleted) return;
    animation.currentTime = math.max(0, time.inMicroseconds / 1000).toJS;
  }

  @override
  void setSpeed(double speed) {
    if (_completion.isCompleted || !speed.isFinite || speed <= 0) return;
    animation.updatePlaybackRate(speed);
  }
}

/// [🇬🇧] Runs a Web Animations API keyframe animation on the element matching [id].
///
/// [🇹🇷] [id] değerine sahip öğe üzerinde Web Animations API kare animasyonu çalıştırır.
///
/// [🇮🇳] [id] वाले एलिमेंट पर Web Animations API कीफ़्रेम एनीमेशन चलाता है।
///
/// Example:
/// ```dart
/// await animate("box", frames: [
///   MotionFrame(styles: {"opacity": "0"}),
///   MotionFrame(styles: {"opacity": "1"}),
/// ]);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
Future<MotionPlayer?> animate(
  String id, {
  required List<MotionFrame> frames,
  Motion motion = const Motion(),
  Duration delay = Duration.zero,
  int repeat = 1,
  MotionDirection direction = MotionDirection.normal,
  bool keepEnd = false,
  bool respectReducedMotion = true,
}) async {
  if (!_isCurrentNavigationScope) return null;
  final element = web.document.getElementById(id);
  if (element == null) return null;
  return _animateElement(
    element,
    frames: frames,
    motion: motion,
    delay: delay,
    repeat: repeat,
    direction: direction,
    keepEnd: keepEnd,
    respectReducedMotion: respectReducedMotion,
  );
}

MotionPlayer? _animateElement(
  web.Element element, {
  required List<MotionFrame> frames,
  required Motion motion,
  Duration delay = Duration.zero,
  int repeat = 1,
  MotionDirection direction = MotionDirection.normal,
  bool keepEnd = false,
  bool respectReducedMotion = true,
}) {
  if (frames.length < 2 || repeat < 0) return null;
  final reduce = respectReducedMotion && _reduceMotion;
  try {
    final animation = element.animate(
      frames.map((frame) => frame.toMap()).toList().jsify() as JSObject,
      {
        "duration": reduce ? 0 : math.max(0, motion.duration.inMilliseconds),
        "delay": reduce ? 0 : math.max(0, delay.inMilliseconds),
        "iterations": reduce
            ? 1
            : repeat == 0
            ? double.infinity
            : repeat,
        "easing": motion.easing,
        "fill": keepEnd ? "forwards" : "none",
        "direction": switch (direction) {
          MotionDirection.normal => "normal",
          MotionDirection.reverse => "reverse",
          MotionDirection.alternate => "alternate",
          MotionDirection.alternateReverse => "alternate-reverse",
        },
      }.jsify()!,
    );
    _motionPlayers[element]?.cancel();
    final player = _NativeMotionPlayer(element, animation, keepEnd);
    _motionPlayers[element] = player;
    return player;
  } catch (e) {
    log.warning("Animasyon başlatılamadı: $e", sender: "MOTION");
    return null;
  }
}

/// [🇬🇧] Stops any active [animate] playback on the element matching [id].
///
/// [🇹🇷] [id] değerine sahip öğedeki etkin [animate] oynatmasını durdurur.
///
/// [🇮🇳] [id] वाले एलिमेंट पर चल रहे सक्रिय [animate] को रोकता है।
///
/// Example:
/// ```dart
/// stopAnimation("box");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
void stopAnimation(String id) {
  if (!_isCurrentNavigationScope) return;
  final node = web.document.getElementById(id);
  if (node != null) _motionPlayers[node]?.cancel();
}

/// [🇬🇧] Stops and cancels all running element animations on the current page.
///
/// [🇹🇷] Geçerli sayfada çalışan tüm öğe animasyonlarını durdurur ve iptal eder.
///
/// [🇮🇳] वर्तमान पेज पर चल रहे सभी एलिमेंट एनीमेशन रोकता और रद्द करता है।
///
/// Example:
/// ```dart
/// stopAllAnimations();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
void stopAllAnimations() {
  if (!_isCurrentNavigationScope) return;
  _clearMotionPlayers();
}

void _clearMotionPlayers() {
  for (final player in _motionPlayers.values.toList()) {
    player.cancel();
  }
  _motionPlayers.clear();
}

Motion _elementMotion(web.Element element) {
  final duration =
      int.tryParse(element.getAttribute("data-motion-duration") ?? "") ?? 300;
  return Motion(
    duration: Duration(milliseconds: math.max(0, duration)),
    easing: element.getAttribute("data-motion-easing") ?? "ease-in-out",
  );
}

void Function()? _prepareMotionUpdate(web.Element current, web.Element next) {
  if (_reduceMotion) return null;
  final nextKey = next.getAttribute("data-motion-switch");
  final oldKey = current.getAttribute("data-motion-switch");
  if (nextKey != null && oldKey != null && nextKey != oldKey) {
    return () {
      _animateElement(
        current,
        frames: const [
          MotionFrame(styles: {"opacity": "0"}),
          MotionFrame(styles: {"opacity": "1"}),
        ],
        motion: _elementMotion(next),
      );
    };
  }
  final size = next.getAttribute("data-motion-size");
  if (size == null || current.outerHTML == next.outerHTML) {
    return null;
  }
  final before = current.getBoundingClientRect();
  final oldHeight = before.height;
  final oldWidth = before.width;
  _motionPlayers[current]?.cancel();
  return () {
    final after = current.getBoundingClientRect();
    final heightChanged = (oldHeight - after.height).abs() > 0.5;
    final widthChanged = size == "both" && (oldWidth - after.width).abs() > 0.5;
    if (!heightChanged && !widthChanged) return;
    _animateElement(
      current,
      frames: [
        MotionFrame(
          styles: {
            if (heightChanged) "height": "${oldHeight}px",
            if (widthChanged) "width": "${oldWidth}px",
          },
        ),
        MotionFrame(
          styles: {
            if (heightChanged) "height": "${after.height}px",
            if (widthChanged) "width": "${after.width}px",
          },
        ),
      ],
      motion: _elementMotion(next),
    );
  };
}
