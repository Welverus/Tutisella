import '../../blocks/block_builder.dart';
import '../core/block.dart';
part 'icons.dart';

/// [🇬🇧] Supported visual stroke weights for Phosphor [Icons] rendered with [IconData].
///
/// [🇹🇷] [IconData] ile çizilen Phosphor [Icons] simgelerinin desteklenen kalınlık türleridir.
///
/// [🇮🇳] [IconData] के साथ रेंडर किए जाने वाले Phosphor [Icons] के समर्थित वेट विकल्प हैं।
///
/// Example:
/// ```dart
/// Block.icon(Icons.house, weight: IconWeight.bold)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
enum IconWeight { regular, thin, light, bold, fill, duotone }

/// [🇬🇧] Lightweight SVG element node used internally to describe vector icon paths.
///
/// [🇹🇷] Vektör simge yollarını tanımlamak için kullanılan hafif SVG öğe düğümüdür.
///
/// [🇮🇳] वेक्टर आइकन पथों का वर्णन करने के लिए उपयोग किया जाने वाला हल्का SVG एलिमेंट नोड है।
///
/// Example:
/// ```dart
/// const Component.element(tag: "path", attributes: {"d": "M0 0"})
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Component {
  final String tag;
  final Map<String, String> attributes;
  final List<Component> children;
  const Component.element({
    required this.tag,
    this.attributes = const {},
    this.children = const [],
  });
  Block _toBlock() {
    return buildBlock(
      tag,
      raw: attributes,
      contents: children.map((e) => e._toBlock()).toList(),
    );
  }
}

/// [🇬🇧] Vector icon definition containing SVG components for each [IconWeight].
///
/// [🇹🇷] Her [IconWeight] için SVG bileşenlerini içeren vektör simge tanımıdır.
///
/// [🇮🇳] प्रत्येक [IconWeight] के लिए SVG घटक रखने वाली वेक्टर आइकन परिभाषा है।
///
/// Example:
/// ```dart
/// final blocks = Icons.house.toBlocks(IconWeight.regular);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class IconData {
  final List<List<Component>> _weights;
  const IconData._(this._weights);
  List<Block> toBlocks(IconWeight weight) {
    return _weights[weight.index].map((e) => e._toBlock()).toList();
  }
}
