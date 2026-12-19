part of '../decoration.dart';

typedef _ColorData = ({double r, double g, double b, double a});

/// [🇬🇧] Represents a CSS color supporting hex, RGB, RGBA, HSL, HSLA, mixing, and opacity adjustments.
///
/// [🇹🇷] Hex, RGB, RGBA, HSL, HSLA, renk karıştırma ve opaklık ayarlarını destekleyen CSS rengini temsil eder.
///
/// [🇮🇳] हेक्स, RGB, RGBA, HSL, HSLA, रंग मिश्रण और अपारदर्शिता का समर्थन करने वाला CSS रंग है।
///
/// Example:
/// ```dart
/// final accent = Color.rgba(0, 210, 211, 0.8);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Color extends PageDecorationValue
    implements
        AccentColor,
        Background,
        BackgroundColor,
        Border,
        BorderBlock,
        BorderBlockColor,
        BorderBlockEnd,
        BorderBlockEndColor,
        BorderBlockStart,
        BorderBlockStartColor,
        BorderBottom,
        BorderBottomColor,
        BorderColor,
        BorderInline,
        BorderInlineColor,
        BorderInlineEnd,
        BorderInlineEndColor,
        BorderInlineStart,
        BorderInlineStartColor,
        BorderLeft,
        BorderLeftColor,
        BorderRight,
        BorderRightColor,
        BorderTop,
        BorderTopColor,
        Caret,
        CaretColor,
        ColumnRule,
        ColumnRuleColor,
        Fill,
        FloodColor,
        LightingColor,
        Outline,
        OutlineColor,
        StopColor,
        Stroke,
        TextDecoration,
        TextDecorationColor,
        TextEmphasis,
        TextEmphasisColor,
        WebkitBorderBefore,
        WebkitTapHighlightColor,
        WebkitTextFillColor,
        WebkitTextStroke,
        WebkitTextStrokeColor {
  final _ColorData? _stored;
  const Color._(super.value, [this._stored]) : super._();
  factory Color(int rgb) => Color.fromInt(rgb);
  factory Color.fromInt(int rgb) {
    if (!_checkChannel(rgb, 0xffffff, 'rgb')) return transparent;
    return Color._('#${rgb.toRadixString(16).padLeft(6, '0')}');
  }
  factory Color.fromHex(String hex) {
    hex = hex.trim().replaceFirst(RegExp(r'^#'), '').toLowerCase();
    if (!RegExp(r'^(?:[0-9a-f]{3}|[0-9a-f]{4}|[0-9a-f]{6}|[0-9a-f]{8})$')
        .hasMatch(hex)) {
      log.warning("Geçersiz renk: $hex", sender: "CSS");
      return transparent;
    }
    if (hex.length == 3 || hex.length == 4) {
      hex = hex.split('').map((e) => '$e$e').join();
    }
    return Color._('#$hex');
  }
  factory Color.fromArgb(int argb) {
    if (!_checkChannel(argb, 0xffffffff, 'argb')) return transparent;
    final rgb = (argb % 0x1000000).toRadixString(16).padLeft(6, '0');
    final alpha = (argb ~/ 0x1000000).toRadixString(16).padLeft(2, '0');
    return Color._('#$rgb$alpha');
  }
  factory Color.fromARGB(int alpha, int red, int green, int blue) {
    return Color.argb(alpha, red, green, blue);
  }
  factory Color.fromRGBO(int red, int green, int blue, num opacity) {
    return Color.rgba(red, green, blue, opacity);
  }
  factory Color.rgb(int red, int green, int blue) {
    if (!_checkRgb(red, green, blue)) return transparent;
    return Color._('rgb($red, $green, $blue)', (
      r: red / 255,
      g: green / 255,
      b: blue / 255,
      a: 1.0,
    ));
  }
  factory Color.rgba(int red, int green, int blue, num alpha) {
    if (!_checkRgb(red, green, blue)) return transparent;
    final a = _unit(alpha);
    return Color._('rgba($red, $green, $blue, $a)', (
      r: red / 255,
      g: green / 255,
      b: blue / 255,
      a: a,
    ));
  }
  factory Color.argb(int alpha, int red, int green, int blue) {
    if (!_checkChannel(alpha, 255, 'alpha')) return transparent;
    if (!_checkRgb(red, green, blue)) return transparent;
    return Color.fromArgb(
      alpha * 0x1000000 + red * 0x10000 + green * 0x100 + blue,
    );
  }
  factory Color.hsl(num hue, num saturation, num lightness) {
    final h = double.parse(_cssNumber(hue));
    final s = _percent(saturation);
    final l = _percent(lightness);
    return Color._('hsl($h, $s%, $l%)', _fromHsl(h, s, l, 1));
  }
  factory Color.hsla(num hue, num saturation, num lightness, num alpha) {
    final h = double.parse(_cssNumber(hue));
    final s = _percent(saturation);
    final l = _percent(lightness);
    final a = _unit(alpha);
    return Color._('hsla($h, $s%, $l%, $a)', _fromHsl(h, s, l, a));
  }
  factory Color.hwb(num hue, num whiteness, num blackness, {num alpha = 1}) {
    final h = double.parse(_cssNumber(hue));
    final w = _percent(whiteness);
    final b = _percent(blackness);
    final a = _unit(alpha);
    final white = w / 100;
    final black = b / 100;
    final sum = white + black;
    final base = _fromHsl(h, 100, 50, a);
    final factor = math.max(0.0, 1 - sum);
    final offset = sum >= 1 ? white / sum : white;
    return Color._('hwb($h $w% $b% / $a)', (
      r: base.r * factor + offset,
      g: base.g * factor + offset,
      b: base.b * factor + offset,
      a: a,
    ));
  }
  static double _unit(num value) {
    return double.parse(_cssNumber(value, min: 0, max: 1));
  }

  static double _percent(num value) {
    return double.parse(_cssNumber(value, min: 0, max: 100));
  }

  static double _clamp(num value) {
    return value.clamp(0.0, 1.0).toDouble();
  }

  static int _byte(double value) {
    return (_clamp(value) * 255).round();
  }

  static _ColorData _fromHsl(
    double hue,
    double saturation,
    double lightness,
    double alpha,
  ) {
    final h = hue % 360;
    final s = saturation / 100;
    final l = lightness / 100;
    final amplitude = s * math.min(l, 1 - l);
    double channel(double n) {
      final k = (n + h / 30) % 12;
      return _clamp(
        l - amplitude * math.max(-1.0, math.min(math.min(k - 3, 9 - k), 1.0)),
      );
    }

    return (r: channel(0), g: channel(8), b: channel(4), a: alpha);
  }

  factory Color._fromData(_ColorData data) {
    final r = _clamp(data.r);
    final g = _clamp(data.g);
    final b = _clamp(data.b);
    final a = _clamp(data.a);
    return Color._('rgba(${r * 255}, ${g * 255}, ${b * 255}, $a)', (
      r: r,
      g: g,
      b: b,
      a: a,
    ));
  }
  _ColorData? get _data {
    if (_stored != null) return _stored;
    if (value == 'transparent') {
      return (r: 0.0, g: 0.0, b: 0.0, a: 0.0);
    }
    if (!value.startsWith('#')) return null;
    final hex = value.substring(1);
    if (hex.length != 6 && hex.length != 8) return null;
    double channel(int start) {
      return int.parse(hex.substring(start, start + 2), radix: 16) / 255;
    }

    return (
      r: channel(0),
      g: channel(2),
      b: channel(4),
      a: hex.length == 8 ? channel(6) : 1.0,
    );
  }

  bool get isResolvable => _data != null;
  double? get r => _data?.r;
  double? get g => _data?.g;
  double? get b => _data?.b;
  double? get a => _data?.a;
  int? get red => r == null ? null : _byte(r!);
  int? get green => g == null ? null : _byte(g!);
  int? get blue => b == null ? null : _byte(b!);
  int? get alpha => a == null ? null : _byte(a!);
  double? get opacity => a;
  double? get hue => toHsl()?.hue;
  double? get saturation => toHsl()?.saturation;
  double? get lightness => toHsl()?.lightness;
  double? get whiteness => toHwb()?.whiteness;
  double? get blackness => toHwb()?.blackness;
  bool get isOpaque => opacity == 1;
  bool get isTransparent => opacity == 0;
  bool? get isLight {
    final value = computeLuminance();
    return value == null ? null : value > 0.179;
  }

  bool? get isDark {
    final value = isLight;
    return value == null ? null : !value;
  }

  Color _edit(_ColorData Function(_ColorData data) action) {
    final data = _data;
    if (data == null) {
      log.warning('Renk hesaplanamıyor: $value', sender: 'CSS');
      return this;
    }
    return Color._fromData(action(data));
  }

  Color withValues({num? red, num? green, num? blue, num? alpha}) {
    return _edit(
      (data) => (
        r: red == null ? data.r : _unit(red),
        g: green == null ? data.g : _unit(green),
        b: blue == null ? data.b : _unit(blue),
        a: alpha == null ? data.a : _unit(alpha),
      ),
    );
  }

  Color copyWith({int? red, int? green, int? blue, int? alpha, num? opacity}) {
    return withValues(
      red: red == null ? null : red / 255,
      green: green == null ? null : green / 255,
      blue: blue == null ? null : blue / 255,
      alpha: opacity ?? (alpha == null ? null : alpha / 255),
    );
  }

  Color withRed(int value) => copyWith(red: value);
  Color withGreen(int value) => copyWith(green: value);
  Color withBlue(int value) => copyWith(blue: value);
  Color withAlpha(int value) => copyWith(alpha: value);
  Color withOpacity(num value) => withValues(alpha: value);
  Color fade(num amount) {
    return _edit(
      (data) =>
          (r: data.r, g: data.g, b: data.b, a: data.a * (1 - _unit(amount))),
    );
  }

  Color fadeIn(num amount) {
    return withOpacity(_clamp((opacity ?? 0) + _unit(amount)));
  }

  Color fadeOut(num amount) {
    return withOpacity(_clamp((opacity ?? 0) - _unit(amount)));
  }

  ({double hue, double saturation, double lightness})? toHsl() {
    final data = _data;
    if (data == null) return null;
    final max = math.max(data.r, math.max(data.g, data.b));
    final min = math.min(data.r, math.min(data.g, data.b));
    final delta = max - min;
    final l = (max + min) / 2;
    if (delta == 0) {
      return (hue: 0.0, saturation: 0.0, lightness: l * 100);
    }
    final s = delta / (1 - (2 * l - 1).abs());
    double h;
    if (max == data.r) {
      h = (data.g - data.b) / delta;
    } else if (max == data.g) {
      h = (data.b - data.r) / delta + 2;
    } else {
      h = (data.r - data.g) / delta + 4;
    }
    return (
      hue: (h * 60) % 360,
      saturation: _clamp(s) * 100,
      lightness: l * 100,
    );
  }

  ({double hue, double whiteness, double blackness})? toHwb() {
    final data = _data;
    if (data == null) return null;
    return (
      hue: hue!,
      whiteness: math.min(data.r, math.min(data.g, data.b)) * 100,
      blackness: (1 - math.max(data.r, math.max(data.g, data.b))) * 100,
    );
  }

  Color withHsl({num? hue, num? saturation, num? lightness}) {
    final hsl = toHsl();
    if (hsl == null) return _edit((data) => data);
    return Color.hsla(
      hue ?? hsl.hue,
      saturation ?? hsl.saturation,
      lightness ?? hsl.lightness,
      opacity!,
    );
  }

  Color withHwb({num? hue, num? whiteness, num? blackness}) {
    final hwb = toHwb();
    if (hwb == null) return _edit((data) => data);
    return Color.hwb(
      hue ?? hwb.hue,
      whiteness ?? hwb.whiteness,
      blackness ?? hwb.blackness,
      alpha: opacity!,
    );
  }

  Color withHue(num value) => withHsl(hue: value);
  Color withSaturation(num value) => withHsl(saturation: value);
  Color withLightness(num value) => withHsl(lightness: value);
  Color withWhiteness(num value) => withHwb(whiteness: value);
  Color withBlackness(num value) => withHwb(blackness: value);
  Color lighten([num amount = 0.1]) {
    return withLightness(
      ((lightness ?? 0) + _unit(amount) * 100).clamp(0, 100),
    );
  }

  Color darken([num amount = 0.1]) {
    return withLightness(
      ((lightness ?? 0) - _unit(amount) * 100).clamp(0, 100),
    );
  }

  Color saturate([num amount = 0.1]) {
    return withSaturation(
      ((saturation ?? 0) + _unit(amount) * 100).clamp(0, 100),
    );
  }

  Color desaturate([num amount = 0.1]) {
    return withSaturation(
      ((saturation ?? 0) - _unit(amount) * 100).clamp(0, 100),
    );
  }

  Color rotateHue(num degrees) {
    return withHue((hue ?? 0) + degrees);
  }

  Color complementary() => rotateHue(180);
  Color grayscale() {
    return _edit((data) {
      final gray = data.r * 0.2126 + data.g * 0.7152 + data.b * 0.0722;
      return (r: gray, g: gray, b: gray, a: data.a);
    });
  }

  Color invert([num amount = 1]) {
    final t = _unit(amount);
    return _edit(
      (data) => (
        r: data.r + (1 - 2 * data.r) * t,
        g: data.g + (1 - 2 * data.g) * t,
        b: data.b + (1 - 2 * data.b) * t,
        a: data.a,
      ),
    );
  }

  Color sepia([num amount = 1]) {
    final t = _unit(amount);
    return _edit((data) {
      final red = _clamp(data.r * 0.393 + data.g * 0.769 + data.b * 0.189);
      final green = _clamp(data.r * 0.349 + data.g * 0.686 + data.b * 0.168);
      final blue = _clamp(data.r * 0.272 + data.g * 0.534 + data.b * 0.131);
      return (
        r: data.r + (red - data.r) * t,
        g: data.g + (green - data.g) * t,
        b: data.b + (blue - data.b) * t,
        a: data.a,
      );
    });
  }

  Color brightness(num factor) {
    final value = double.parse(_cssNumber(factor, min: 0));
    return _edit(
      (data) => (
        r: _clamp(data.r * value),
        g: _clamp(data.g * value),
        b: _clamp(data.b * value),
        a: data.a,
      ),
    );
  }

  Color contrast(num factor) {
    final value = double.parse(_cssNumber(factor, min: 0));
    return _edit(
      (data) => (
        r: _clamp((data.r - 0.5) * value + 0.5),
        g: _clamp((data.g - 0.5) * value + 0.5),
        b: _clamp((data.b - 0.5) * value + 0.5),
        a: data.a,
      ),
    );
  }

  Color mix(Color other, [num amount = 0.5]) {
    final t = _unit(amount);
    if (t == 0) return this;
    if (t == 1) return other;
    final first = _data;
    final second = other._data;
    if (first == null || second == null) {
      log.warning("Renkler karıştırılamadı.", sender: "CSS");
      return this;
    }
    final w1 = first.a * (1 - t);
    final w2 = second.a * t;
    final alpha = w1 + w2;
    if (alpha == 0) return transparent;
    return Color._fromData((
      r: (first.r * w1 + second.r * w2) / alpha,
      g: (first.g * w1 + second.g * w2) / alpha,
      b: (first.b * w1 + second.b * w2) / alpha,
      a: alpha,
    ));
  }

  static Color lerp(Color first, Color second, num amount) {
    return first.mix(second, amount);
  }

  static Color alphaBlend(Color foreground, Color background) {
    final front = foreground._data;
    final back = background._data;
    if (front == null || back == null) {
      log.warning("Renkler birleştirilemedi.", sender: "CSS");
      return foreground;
    }
    final weight = back.a * (1 - front.a);
    final alpha = front.a + weight;
    if (alpha == 0) return transparent;
    return Color._fromData((
      r: (front.r * front.a + back.r * weight) / alpha,
      g: (front.g * front.a + back.g * weight) / alpha,
      b: (front.b * front.a + back.b * weight) / alpha,
      a: alpha,
    ));
  }

  Color tint([num amount = 0.1]) {
    return mix(Color.rgb(255, 255, 255).withOpacity(opacity ?? 1), amount);
  }

  Color shade([num amount = 0.1]) {
    return mix(Color.rgb(0, 0, 0).withOpacity(opacity ?? 1), amount);
  }

  Color tone([num amount = 0.1]) {
    return mix(Color.rgb(128, 128, 128).withOpacity(opacity ?? 1), amount);
  }

  double? computeLuminance() {
    final data = _data;
    if (data == null) return null;
    double linear(double value) {
      if (value <= 0.04045) return value / 12.92;
      return math.pow((value + 0.055) / 1.055, 2.4).toDouble();
    }

    return 0.2126 * linear(data.r) +
        0.7152 * linear(data.g) +
        0.0722 * linear(data.b);
  }

  double? contrastRatio(Color other) {
    final first = computeLuminance();
    final second = other.computeLuminance();
    if (first == null || second == null) return null;
    return (math.max(first, second) + 0.05) / (math.min(first, second) + 0.05);
  }

  Color? get contrastColor {
    final light = isLight;
    if (light == null) return null;
    return light ? Colors.black : Colors.white;
  }

  String? toHex({bool? includeAlpha}) {
    final data = _data;
    if (data == null) return null;
    String hex(double value) {
      return _byte(value).toRadixString(16).padLeft(2, '0');
    }

    final rgb = '${hex(data.r)}${hex(data.g)}${hex(data.b)}';
    final alpha = includeAlpha ?? data.a < 1;
    return '#$rgb${alpha ? hex(data.a) : ""}';
  }

  int? toRGB24() {
    final data = _data;
    if (data == null) return null;
    return _byte(data.r) * 0x10000 + _byte(data.g) * 0x100 + _byte(data.b);
  }

  int? toARGB32() {
    final rgb = toRGB24();
    if (rgb == null) return null;
    return _byte(opacity!) * 0x1000000 + rgb;
  }

  String? toRgb() {
    if (!isResolvable) return null;
    return 'rgb($red, $green, $blue)';
  }

  String? toRgba() {
    if (!isResolvable) return null;
    return 'rgba($red, $green, $blue, $opacity)';
  }

  static bool _checkChannel(int value, int max, String name) {
    if (value < 0 || value > max) {
      log.warning(
        '$name renk değeri 0 ile $max arasında olmalı. Şeffaf renk kullanılıyor.',
        sender: 'CSS',
      );
      return false;
    }
    return true;
  }

  static bool _checkRgb(int red, int green, int blue) {
    return _checkChannel(red, 255, 'red') &&
        _checkChannel(green, 255, 'green') &&
        _checkChannel(blue, 255, 'blue');
  }

  static const transparent = Color._('transparent');
  static const currentColor = Color._('currentColor');
  static const inherit = Color._('inherit');
  static const initial = Color._('initial');
  static const unset = Color._('unset');
  static const revert = Color._('revert');
  static const revertLayer = Color._('revert-layer');
}
