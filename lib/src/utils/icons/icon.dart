import '../../blocks/block_builder.dart';
import '../core/block.dart';
part 'icons.dart';

enum IconWeight { regular, thin, light, bold, fill, duotone }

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
      attributes: attributes,
      contents: children.map((e) => e._toBlock()).toList(),
    );
  }
}

final class IconData {
  final List<List<Component>> _weights;
  const IconData._(this._weights);
  List<Block> toBlocks(IconWeight weight) {
    return _weights[weight.index].map((e) => e._toBlock()).toList();
  }
}
