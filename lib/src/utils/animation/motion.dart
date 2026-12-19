import 'dart:math' as math;

/// [🇬🇧] Timing and easing configuration for CSS transitions, [animate], and [AnimatedBlocks].
///
/// [🇹🇷] CSS geçişleri, [animate] ve [AnimatedBlocks] için süre ve ivmelenme ayarlarını tanımlar.
///
/// [🇮🇳] CSS ट्रांज़िशन, [animate] और [AnimatedBlocks] के लिए अवधि और ईज़िंग कॉन्फ़िगरेशन है।
///
/// Example:
/// ```dart
/// final motion = Motion.spring(speed: 1.2, bounce: 0.4);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class Motion {
  final Duration duration;
  final String easing;
  const Motion({
    this.duration = const Duration(milliseconds: 300),
    this.easing = "ease-in-out",
  });
  const Motion.linear({this.duration = const Duration(milliseconds: 300)})
    : easing = "linear";
  const Motion.smooth({this.duration = const Duration(milliseconds: 300)})
    : easing = "ease-in-out";
  const Motion.fast({this.duration = const Duration(milliseconds: 200)})
    : easing = "cubic-bezier(0.2,0,0,1)";
  const Motion.easeIn({this.duration = const Duration(milliseconds: 300)})
    : easing = "ease-in";
  const Motion.easeOut({this.duration = const Duration(milliseconds: 300)})
    : easing = "ease-out";
  const Motion.custom({
    required this.easing,
    this.duration = const Duration(milliseconds: 300),
  });
  factory Motion.spring({double speed = 1, double bounce = 0.3}) {
    final s = speed.isFinite ? speed.clamp(0.1, 10.0) : 1.0;
    final b = bounce.isFinite ? bounce.clamp(0.0, 1.0) : 0.3;
    return Motion.sampled(
      duration: Duration(milliseconds: (700 / s).round()),
      curve: (t) {
        final smooth = 1 - math.pow(1 - t, 3);
        final wave = math.sin(t * math.pi * 4);
        final decay = math.pow(1 - t, 2);
        return (smooth + wave * decay * b).toDouble();
      },
    );
  }
  factory Motion.elastic({double speed = 1}) {
    return Motion.spring(speed: speed, bounce: 0.85);
  }
  factory Motion.bounce({double speed = 1, double strength = 1}) {
    final s = speed.isFinite ? speed.clamp(0.1, 10.0) : 1.0;
    final b = strength.isFinite ? strength.clamp(0.0, 1.0) : 1.0;
    return Motion.sampled(
      duration: Duration(milliseconds: (750 / s).round()),
      curve: (t) {
        double value;
        if (t < 1 / 2.75) {
          value = 7.5625 * t * t;
        } else if (t < 2 / 2.75) {
          final x = t - 1.5 / 2.75;
          value = 7.5625 * x * x + 0.75;
        } else if (t < 2.5 / 2.75) {
          final x = t - 2.25 / 2.75;
          value = 7.5625 * x * x + 0.9375;
        } else {
          final x = t - 2.625 / 2.75;
          value = 7.5625 * x * x + 0.984375;
        }
        return t + (value - t) * b;
      },
    );
  }
  factory Motion.sampled({
    required double Function(double progress) curve,
    Duration duration = const Duration(milliseconds: 300),
    int samples = 48,
  }) {
    final count = samples.clamp(2, 120).toInt();
    final values = <String>["0"];
    for (int i = 1; i < count; i++) {
      final value = curve(i / count);
      values.add(value.isFinite ? value.toStringAsFixed(5) : "${i / count}");
    }
    values.add("1");
    return Motion(duration: duration, easing: "linear(${values.join(",")})");
  }
  String transition(List<String> properties) {
    final milliseconds = math.max(0, duration.inMilliseconds);
    return properties
        .map((property) {
          return "$property ${milliseconds}ms $easing";
        })
        .join(",");
  }
}
