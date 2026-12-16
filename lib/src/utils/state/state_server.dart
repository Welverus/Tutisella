import '../../attributes.dart';
import '../../decoration.dart';
import '../core/block.dart';

class State {
  final String id;
  State(this.id);
  void setText(String text) {}
  void setDecoration(Decoration decoration) {}
  void setAttributes(Attirbutes attributes) {}
  void setContents(List<Block> contents) {}
  void setBlock(Block block) {}
  void setValue(String value) {}
  void setChecked(bool checked) {}
  void setEnabled(bool enabled) {}
  void setVisible(bool visible) {}
  void setEvents(Map<String, EventCallback> events) {}
  void addContent(Block content) {}
  void removeContent(String id) {}
  void clearContents() {}
  String? getText() => null;
  String? getValue() => null;
  bool? getChecked() => null;
  Map<String, String> getDecoration() => {};
  Map<String, String> getAttributes() => {};
  double? getWidth() => null;
  double? getHeight() => null;
  bool exists() => false;
  void focus() {}
  void blur() {}
  void scrollTo() {}
  void remove() {}
  void reset() {}
}
