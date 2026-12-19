import '../../attributes.dart';
import '../../decoration.dart';
import '../core/block.dart';

/// [🇬🇧] Controls and reads a rendered [Block] by its DOM [id] without re-rendering the entire page.
///
/// [🇹🇷] Tüm sayfayı yeniden çizmeden DOM [id] değeri üzerinden işlenmiş bir [Block] öğesini yönetir ve okur.
///
/// [🇮🇳] पूरे पेज को फिर से रेंडर किए बिना उसके DOM [id] द्वारा रेंडर किए गए [Block] को नियंत्रित और पढ़ता है।
///
/// Example:
/// ```dart
/// State("title").setText("Updated");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class State {
  final String id;
  State(this.id);
  void setText(String text) {}
  void setDecoration(Decoration decoration) {}
  void setAttributes(Attributes attributes) {}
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
