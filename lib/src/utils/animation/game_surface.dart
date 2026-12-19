import '../../decoration.dart';
import '../../blocks/block_builder.dart';
import '../core/block.dart';

/// [🇬🇧] Factory helper creating a `<canvas>` [Block] ready for [startGame].
///
/// [🇹🇷] [startGame] için hazır bir `<canvas>` [Block] öğesi oluşturan yardımcı sınıftır.
///
/// [🇮🇳] [startGame] के लिए तैयार `<canvas>` [Block] बनाने वाला सहायक वर्ग है।
///
/// Example:
/// ```dart
/// GameBlock.surface(id: "game", width: 800, height: 600)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class GameBlock {
  GameBlock._();
  static Block surface({
    required String id,
    int width = 800,
    int height = 600,
    Decoration? decoration,
  }) {
    final base = decoration ?? const Decoration();
    return buildBlock(
      "canvas",
      id: id,
      decoration: base.copyWith(
        raw: {
          "display": "block",
          "max-width": "100%",
          "height": "auto",
          "touch-action": "none",
          ...base.raw,
        },
      ),
      raw: {
        "width": width,
        "height": height,
        "tabindex": 0,
        "data-tutisella-game": "1",
      },
    );
  }
}
