part of '../attributes.dart';

/// [🇬🇧] Base value type for strongly-typed HTML attributes in [Attributes].
///
/// [🇹🇷] [Attributes] içindeki tipli HTML nitelikleri için temel değer sınıfıdır.
///
/// [🇮🇳] [Attributes] में टाइप किए गए HTML एट्रिब्यूट के लिए आधार मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(id: .value("hero"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
abstract class HtmlAttributeValue {
  const HtmlAttributeValue._(this.value);

  final Object value;

  @override
  String toString() => value.toString();

  @override
  bool operator ==(Object other) =>
      other is HtmlAttributeValue &&
      runtimeType == other.runtimeType &&
      value == other.value;

  @override
  int get hashCode => Object.hash(runtimeType, value);
}

num _htmlNumber(num value, {num? min, num? max}) {
  if (!value.isFinite ||
      (min != null && value < min) ||
      (max != null && value > max)) {
    log.warning(
      'Geçersiz sayısal HTML değeri: $value. Varsayılan değer kullanılıyor.',
      sender: 'HTML',
    );
    return min ?? (max != null && max < 0 ? max : 0);
  }
  return value;
}

String _htmlToken(String value) {
  if (value.isEmpty || RegExp(r'[\t\n\f\r ]').hasMatch(value)) {
    log.warning(
      'HTML değeri boş olamaz veya boşluk içeremez: $value. Değer atlandı.',
      sender: 'HTML',
    );
    return '';
  }
  return value;
}

String _htmlTokens(List<String> values) =>
    values.map(_htmlToken).where((value) => value.isNotEmpty).toSet().join(' ');

String _htmlDate(DateTime value) =>
    '${value.year.toString().padLeft(4, '0')}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}';

String _htmlMime(String value) {
  if (!RegExp(r'^[a-zA-Z0-9!#$&^_.+-]+/[a-zA-Z0-9!#$&^_.+-]+(?:;[^\r\n]*)?$')
      .hasMatch(value)) {
    log.warning(
      'Geçersiz MIME türü: $value. application/octet-stream kullanılıyor.',
      sender: 'HTML',
    );
    return 'application/octet-stream';
  }
  return value;
}

String _htmlAttributeName(String value) {
  if (!RegExp(r'^[a-zA-Z_:][a-zA-Z0-9_.:-]*$').hasMatch(value)) {
    log.warning(
      'Geçersiz HTML nitelik adı: $value. Nitelik atlandı.',
      sender: 'HTML',
    );
    return '';
  }
  return value.toLowerCase();
}

String _htmlPrefixedName(String prefix, String key) {
  final name = key.startsWith('$prefix-') ? key : '$prefix-$key';
  if (name.length == prefix.length + 1) {
    log.warning(
      '$prefix niteliğinin adı boş olamaz. Nitelik atlandı.',
      sender: 'HTML',
    );
    return '';
  }
  return _htmlAttributeName(name);
}

Object? _htmlRawValue(String name, Object? value) {
  if (value != null && value is! String && value is! num && value is! bool) {
    log.warning(
      '$name için desteklenmeyen değer. Nitelik atlandı.',
      sender: 'HTML',
    );
    return null;
  }
  if (value is num) return _htmlNumber(value);
  if (value is bool) {
    if (name == 'translate') return value ? 'yes' : 'no';
    if (name.startsWith('data-') ||
        name.startsWith('aria-') ||
        const {
          'draggable',
          'spellcheck',
          'contenteditable',
          'writingsuggestions',
        }.contains(name)) {
      return value ? 'true' : 'false';
    }
  }
  return value;
}

String _htmlRenderAttributes(Map<String, Object?> values) {
  final result = <String>[];
  for (final entry in values.entries) {
    final name = _htmlAttributeName(entry.key);
    if (name.isEmpty) continue;
    final value = _htmlRawValue(name, entry.value);
    if (value == null || value == false) continue;
    result.add(
      value == true
          ? name
          : '$name="${const HtmlEscape(HtmlEscapeMode.attribute).convert(value.toString())}"',
    );
  }
  return result.join(' ');
}
