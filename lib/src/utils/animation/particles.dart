import 'dart:math' as math;

import 'game_types.dart';

class _Particle {
  double x = 0;
  double y = 0;
  double vx = 0;
  double vy = 0;
  double size = 0;
  double gravity = 0;
  double age = 0;
  double lifetime = 1;
  String color = "#FFFFFF";
}

/// [🇬🇧] Pooled 2D particle emitter for bursts, explosions, confetti, and effects on [GameCanvas].
///
/// [🇹🇷] [GameCanvas] üzerinde patlama, konfeti ve efektler için havuzlanmış 2B parçacık yayıcıdır.
///
/// [🇮🇳] [GameCanvas] पर विस्फोट, कन्फ़ेटी और प्रभावों के लिए पूल्ड 2D पार्टिकल एमिटर है।
///
/// Example:
/// ```dart
/// final emitter = ParticleEmitter();
/// emitter.explosion(200, 150);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class ParticleEmitter {
  final int capacity;
  final math.Random _random = math.Random();
  final List<_Particle> _active = [];
  final List<_Particle> _pool = [];
  ParticleEmitter({this.capacity = 1000});
  int get count => _active.length;
  double _between(double min, double max) {
    return min + _random.nextDouble() * (max - min);
  }

  void emit({
    required double x,
    required double y,
    int count = 20,
    double speed = 180,
    double spread = 360,
    double direction = 0,
    double gravity = 0,
    double lifetime = 1,
    double size = 4,
    List<String> colors = const ["#FFFFFF"],
  }) {
    if (colors.isEmpty ||
        lifetime <= 0 ||
        size <= 0 ||
        speed < 0 ||
        capacity <= 0) {
      return;
    }
    final amount = math.min(count, capacity - _active.length);
    for (int i = 0; i < amount; i++) {
      final particle = _pool.isEmpty ? _Particle() : _pool.removeLast();
      final angle =
          (direction + _between(-spread / 2, spread / 2)) * math.pi / 180;
      final velocity = speed * _between(0.5, 1);
      particle
        ..x = x
        ..y = y
        ..vx = math.cos(angle) * velocity
        ..vy = math.sin(angle) * velocity
        ..size = size * _between(0.5, 1)
        ..gravity = gravity
        ..age = 0
        ..lifetime = lifetime * _between(0.6, 1)
        ..color = colors[_random.nextInt(colors.length)];
      _active.add(particle);
    }
  }

  void explosion(double x, double y, {int count = 100}) {
    emit(
      x: x,
      y: y,
      count: count,
      speed: 350,
      gravity: 120,
      lifetime: 0.8,
      size: 5,
      colors: const ["#FF4500", "#FF9800", "#FFEB3B", "#FFFFFF"],
    );
  }

  void confetti(double x, double y, {int count = 80}) {
    emit(
      x: x,
      y: y,
      count: count,
      speed: 450,
      direction: -90,
      spread: 140,
      gravity: 500,
      lifetime: 2,
      size: 6,
      colors: const ["#F44336", "#2196F3", "#4CAF50", "#FFEB3B", "#9C27B0"],
    );
  }

  void update(double delta) {
    if (!delta.isFinite || delta <= 0) return;
    int index = 0;
    while (index < _active.length) {
      final particle = _active[index];
      particle.age += delta;
      if (particle.age >= particle.lifetime) {
        final last = _active.removeLast();
        if (index < _active.length) {
          _active[index] = last;
        }
        _pool.add(particle);
        continue;
      }
      particle.vy += particle.gravity * delta;
      particle.x += particle.vx * delta;
      particle.y += particle.vy * delta;
      index++;
    }
  }

  void draw(GameCanvas canvas) {
    if (_active.isEmpty) return;
    canvas.save();
    for (final particle in _active) {
      final progress = particle.age / particle.lifetime;
      canvas.opacity(1 - progress);
      canvas.circle(
        particle.x,
        particle.y,
        particle.size,
        color: particle.color,
      );
    }
    canvas.restore();
  }

  void clear() {
    _pool.addAll(_active);
    _active.clear();
  }
}
