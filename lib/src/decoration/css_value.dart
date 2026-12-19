part of '../decoration.dart';

/// [🇬🇧] Base value type for strongly-typed CSS decoration properties in [Decoration].
///
/// [🇹🇷] [Decoration] içindeki tipli CSS stil özellikleri için temel değer sınıfıdır.
///
/// [🇮🇳] [Decoration] में टाइप किए गए CSS स्टाइल गुणों के लिए आधार मान वर्ग है।
///
/// Example:
/// ```dart
/// final css = Colors.turquoise.toCss();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
abstract class PageDecorationValue {
  const PageDecorationValue._(this.value);
  final String value;
  String toCss() => value;
  @override
  String toString() => toCss();
  @override
  bool operator ==(Object other) =>
      other is PageDecorationValue &&
      runtimeType == other.runtimeType &&
      value == other.value;
  @override
  int get hashCode => Object.hash(runtimeType, value);
}

num _cssResponsivePx({num? isDesktop, num? isTablet, num? isMobile}) {
  const info = PageInfo();
  if (info.isMobile) {
    return isMobile ?? isTablet ?? isDesktop ?? 0;
  }
  if (info.isTablet) {
    return isTablet ?? isMobile ?? isDesktop ?? 0;
  }
  return isDesktop ?? isTablet ?? isMobile ?? 0;
}

String _cssNumber(num value, {num? min, num? max, bool integer = false}) {
  if (!value.isFinite) {
    log.warning(
      'CSS sayısı sonlu olmalı: $value. Varsayılan değer kullanılıyor.',
      sender: 'CSS',
    );
    return (min ?? (max != null && max < 0 ? max : 0)).toString();
  }
  if ((min != null && value < min) || (max != null && value > max)) {
    log.warning(
      'CSS sayısı desteklenen aralığın dışında: $value ($min, $max). Sınır değeri kullanılıyor.',
      sender: 'CSS',
    );
    final fallback = min != null && value < min ? min : max!;
    return integer ? fallback.toInt().toString() : fallback.toString();
  }
  return integer ? value.toInt().toString() : value.toString();
}

String _cssUrl(String url) {
  final escaped = StringBuffer();
  for (final rune in url.runes) {
    if (rune < 32 || rune == 127 || rune == 60) {
      escaped.write('\\${rune.toRadixString(16)} ');
    } else if (rune == 34 || rune == 92) {
      escaped.write('\\${String.fromCharCode(rune)}');
    } else {
      escaped.writeCharCode(rune);
    }
  }
  return 'url("$escaped")';
}

String _cssFilterFunction(String name, num value, {num? max}) {
  return '$name(${_cssNumber(value, min: 0, max: max)})';
}

String _cssFilterList(Iterable<PageDecorationValue> filters) {
  final values = filters.map((filter) => filter.toCss()).toList();
  if (values.isEmpty) return 'none';
  if (values.length > 1 && values.any((value) => !value.contains('('))) {
    log.warning(
      'Yalnızca filtre fonksiyonları birleştirilebilir. Filtre atlandı.',
      sender: 'CSS',
    );
    return 'none';
  }
  return values.join(' ');
}

String _cssFunctionColor(Color color) {
  if (const {
    'inherit',
    'initial',
    'unset',
    'revert',
    'revert-layer',
  }.contains(color.value)) {
    log.warning(
      'Somut bir renk gerekli. currentColor kullanılıyor.',
      sender: 'CSS',
    );
    return 'currentColor';
  }
  return color.toCss();
}

String _cssDropShadow(num x, num y, num blur, Color? color) {
  final offsetX = _cssNumber(x);
  final offsetY = _cssNumber(y);
  final radius = _cssNumber(blur, min: 0);
  final paint = color == null ? '' : ' ${_cssFunctionColor(color)}';
  return 'drop-shadow(${offsetX}px ${offsetY}px ${radius}px$paint)';
}

String _cssGradient(List<Color> colors, {num? angle}) {
  if (colors.length < 2) {
    log.warning(
      'Gradyan için en az iki renk gerekli. Gradyan atlandı.',
      sender: 'CSS',
    );
    return 'none';
  }
  final stops = colors.map(_cssFunctionColor).join(', ');
  if (angle == null) return 'radial-gradient(circle, $stops)';
  return 'linear-gradient(${_cssNumber(angle)}deg, $stops)';
}

String _cssConcrete(PageDecorationValue value) {
  if (const {
    'inherit',
    'initial',
    'unset',
    'revert',
    'revert-layer',
  }.contains(value.value.toLowerCase())) {
    log.warning(
      'Birleşik CSS değeri somut olmalı. Varsayılan değer kullanılıyor.',
      sender: 'CSS',
    );
    if (value is TransitionProperty) return 'all';
    if (value is TransitionDuration || value is TransitionDelay) return '0s';
    if (value is TransitionTimingFunction) return 'ease';
    if (value is GridTemplateColumns || value is GridTemplateRows) {
      return 'auto';
    }
    return 'none';
  }
  return value.toCss();
}

String _cssCompound(Iterable<PageDecorationValue> values, String separator) {
  final parts = values.map(_cssConcrete).toList();
  if (parts.isEmpty || (parts.length > 1 && parts.contains('none'))) {
    log.warning(
      'Birleştirilecek CSS değerleri geçersiz. initial kullanılıyor.',
      sender: 'CSS',
    );
    return 'initial';
  }
  return parts.join(separator);
}

String _cssMatrix(List<num> values, int length, String name) {
  if (values.length != length) {
    log.warning(
      '$name için $length sayı gerekli. Dönüşüm atlandı.',
      sender: 'CSS',
    );
    return 'none';
  }
  return '$name(${values.map((value) => _cssNumber(value)).join(', ')})';
}

String _cssShadow(
  num x,
  num y,
  num blur,
  Color color, {
  num? spread,
  bool inset = false,
}) {
  final parts = [
    if (inset) 'inset',
    '${_cssNumber(x)}px',
    '${_cssNumber(y)}px',
    '${_cssNumber(blur, min: 0)}px',
    if (spread != null) '${_cssNumber(spread)}px',
    _cssFunctionColor(color),
  ];
  return parts.join(' ');
}

String _cssGridBreadth(PageDecorationValue value, {bool allowFlex = true}) {
  return _cssGridBreadthText(_cssConcrete(value), allowFlex: allowFlex);
}

String _cssGridBreadthText(String text, {bool allowFlex = true}) {
  if (const {'auto', 'min-content', 'max-content'}.contains(text)) return text;
  final number = RegExp(
    r'^\+?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?([a-z]+|%)?$',
  ).firstMatch(text);
  if (number == null || (!allowFlex && number.group(1) == 'fr')) {
    log.warning(
      'Grid boyutu negatif olamaz veya geçersiz birim içeremez: $text. auto kullanılıyor.',
      sender: 'CSS',
    );
    return 'auto';
  }
  return text;
}

String _cssGridTracks(
  Iterable<PageDecorationValue> tracks, {
  bool allowRepeat = true,
}) {
  final parts = <String>[];
  for (final track in tracks) {
    final text = _cssConcrete(track);
    var depth = 0;
    var start = 0;
    final tokens = <String>[];
    for (var i = 0; i < text.length; i++) {
      if (text[i] == '(') depth++;
      if (text[i] == ')') depth--;
      if (text[i] == ' ' && depth == 0) {
        if (i > start) tokens.add(text.substring(start, i));
        start = i + 1;
      }
    }
    if (start < text.length) tokens.add(text.substring(start));
    for (final token in tokens) {
      if (token.startsWith('repeat(')) {
        if (!allowRepeat) {
          log.warning(
            'İç içe repeat kullanılamaz. Grid tanımı atlandı.',
            sender: 'CSS',
          );
          return 'auto';
        }
      } else if (!token.startsWith('minmax(') &&
          !token.startsWith('fit-content(')) {
        parts.add(_cssGridBreadthText(token));
        continue;
      }
      parts.add(token);
    }
  }
  if (parts.isEmpty) {
    log.warning(
      'En az bir grid boyutu gerekli. auto kullanılıyor.',
      sender: 'CSS',
    );
    return 'auto';
  }
  return parts.join(' ');
}
