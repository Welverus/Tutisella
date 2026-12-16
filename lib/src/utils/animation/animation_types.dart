class MotionFrame {
  final Map<String, String> styles;
  final double? offset;
  final String? easing;
  const MotionFrame({required this.styles, this.offset, this.easing});
  Map<String, Object> toMap() {
    return {...styles, "offset": ?offset, "easing": ?easing};
  }
}

enum MotionDirection { normal, reverse, alternate, alternateReverse }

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
