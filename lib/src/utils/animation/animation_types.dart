/// [🇬🇧] Single CSS keyframe step passed to [animate].
///
/// [🇹🇷] [animate] fonksiyonuna verilen tekil CSS anahtar kare adımıdır.
///
/// [🇮🇳] [animate] में पास किया जाने वाला एकल CSS कीफ़्रेम चरण है।
///
/// Example:
/// ```dart
/// const MotionFrame(styles: {"opacity": "1"}, offset: 1.0)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class MotionFrame {
  final Map<String, String> styles;
  final double? offset;
  final String? easing;
  const MotionFrame({required this.styles, this.offset, this.easing});
  Map<String, Object> toMap() {
    return {...styles, "offset": ?offset, "easing": ?easing};
  }
}

/// [🇬🇧] Playback direction options for keyframe animations.
///
/// [🇹🇷] Kare animasyonları için oynatma yönü seçenekleridir.
///
/// [🇮🇳] कीफ़्रेम एनीमेशन के लिए प्लेबैक दिशा विकल्प हैं।
///
/// Example:
/// ```dart
/// await animate("box", frames: frames, direction: MotionDirection.alternate);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
enum MotionDirection { normal, reverse, alternate, alternateReverse }

/// [🇬🇧] Playback controller returned by [animate] to pause, resume, seek, or cancel animations.
///
/// [🇹🇷] Animasyonları duraklatmak, sürdürmek, sarmak veya iptal etmek için [animate] tarafından döndürülen denetleyicidir.
///
/// [🇮🇳] एनीमेशन को रोकने, फिर से शुरू करने, सीक या रद्द करने के लिए [animate] द्वारा लौटाया गया नियंत्रक है।
///
/// Example:
/// ```dart
/// final player = await animate("box", frames: frames);
/// player?.pause();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
abstract class MotionPlayer {
  Future<bool> get finished;
  bool get isPlaying;
  void pause();
  void resume();
  void reverse();
  void cancel();
  void finish();
  void seek(Duration time);
  void setSpeed(double speed);
}

/// [🇬🇧] Generates sampled [MotionFrame] sequences along curves for [animate].
///
/// [🇹🇷] [animate] için eğriler boyunca örneklenmiş [MotionFrame] dizileri üretir.
///
/// [🇮🇳] [animate] के लिए वक्र पथों के साथ [MotionFrame] अनुक्रम उत्पन्न करता है।
///
/// Example:
/// ```dart
/// final frames = MotionPath.quadratic(
///   startX: 0, startY: 0, controlX: 50, controlY: -40, endX: 100, endY: 0,
/// );
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class MotionPath {
  static List<MotionFrame> quadratic({
    required double startX,
    required double startY,
    required double controlX,
    required double controlY,
    required double endX,
    required double endY,
    int samples = 32,
  }) {
    final count = samples.clamp(2, 120).toInt();
    return List.generate(count + 1, (index) {
      final t = index / count;
      final a = 1 - t;
      final x = a * a * startX + 2 * a * t * controlX + t * t * endX;
      final y = a * a * startY + 2 * a * t * controlY + t * t * endY;
      return MotionFrame(
        offset: t,
        styles: {"transform": "translate(${x}px, ${y}px)"},
      );
    });
  }
}

/// [🇬🇧] Orchestrates multiple animations sequentially or in parallel.
///
/// [🇹🇷] Birden çok animasyonu sıralı veya eş zamanlı olarak yönetir.
///
/// [🇮🇳] कई एनीमेशन को क्रमिक या समानांतर रूप से चलाता है।
///
/// Example:
/// ```dart
/// final timeline = MotionTimeline([() => animate("box", frames: frames)]);
/// await timeline.play();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class MotionTimeline {
  final List<Future<MotionPlayer?> Function()> steps;
  MotionTimeline(this.steps);
  bool _cancelled = false;
  bool _running = false;
  final Set<MotionPlayer> _active = {};
  Future<bool> play({bool parallel = false}) async {
    if (_running) return false;
    _running = true;
    _cancelled = false;
    try {
      Future<bool> run(Future<MotionPlayer?> Function() step) async {
        if (_cancelled) return false;
        final player = await step();
        if (player == null) return false;
        if (_cancelled) {
          player.cancel();
          return false;
        }
        _active.add(player);
        try {
          return await player.finished;
        } finally {
          _active.remove(player);
        }
      }

      if (parallel) {
        final results = await Future.wait(steps.map(run));
        return !_cancelled && results.every((value) => value);
      }
      for (final step in steps) {
        if (!await run(step)) return false;
      }
      return !_cancelled;
    } finally {
      _running = false;
    }
  }

  void pause() {
    for (final player in _active) {
      player.pause();
    }
  }

  void resume() {
    for (final player in _active) {
      player.resume();
    }
  }

  void cancel() {
    _cancelled = true;
    for (final player in _active.toList()) {
      player.cancel();
    }
  }
}
