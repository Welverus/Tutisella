import 'physics.dart';

/// [🇬🇧] 2D canvas drawing context provided inside [GameLoop.canvas].
///
/// [🇹🇷] [GameLoop.canvas] içinde sunulan 2B tuval çizim arayüzüdür.
///
/// [🇮🇳] [GameLoop.canvas] के भीतर दिया जाने वाला 2D कैनवास ड्राइंग संदर्भ है।
///
/// Example:
/// ```dart
/// game.canvas.circle(100, 100, 20, color: "#00E5FF");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
abstract class GameCanvas {
  int get width;
  int get height;
  void clear([String? color]);
  void rectangle(
    double x,
    double y,
    double width,
    double height, {
    String color = "#FFFFFF",
  });
  void circle(double x, double y, double radius, {String color = "#FFFFFF"});
  void line(
    double x1,
    double y1,
    double x2,
    double y2, {
    String color = "#FFFFFF",
    double width = 1,
  });
  void text(
    String value,
    double x,
    double y, {
    String color = "#FFFFFF",
    String font = "16px sans-serif",
  });
  void save();
  void restore();
  void translate(double x, double y);
  void rotate(double radians);
  void scale(double x, double y);
  void opacity(double value);
  void body(PhysicsBody body, {String color = "#FFFFFF"}) {
    if (body.shape == PhysicsShape.circle) {
      circle(body.x, body.y, body.radius, color: color);
    } else {
      rectangle(body.left, body.top, body.width, body.height, color: color);
    }
  }
}

/// [🇬🇧] Active game session controller providing timing, keyboard/pointer state, and [canvas].
///
/// [🇹🇷] Zamanlama, klavye/işaretçi durumu ve [canvas] erişimi sağlayan etkin oyun döngüsü denetleyicisidir.
///
/// [🇮🇳] समय, कीबोर्ड/पॉइंटर स्थिति और [canvas] देने वाला सक्रिय गेम लूप नियंत्रक है।
///
/// Example:
/// ```dart
/// if (game.keyDown("Space")) game.pause();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
abstract class GameLoop {
  GameCanvas get canvas;
  bool get isRunning;
  double get fps;
  double get elapsed;
  double get delta;
  double get pointerX;
  double get pointerY;
  bool get pointerDown;
  bool keyDown(String key);
  void pause();
  void resume();
  void stop();
}

/// [🇬🇧] Fixed-step simulation callback signature passed to [startGame].
///
/// [🇹🇷] [startGame] fonksiyonuna verilen sabit adımlı güncelleme geri çağrısıdır.
///
/// [🇮🇳] [startGame] को दिए जाने वाले फिक्स्ड-स्टेप अपडेट कॉलबैक का प्रकार है।
///
/// Example:
/// ```dart
/// GameUpdate onUpdate = (game, delta) {};
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
typedef GameUpdate = void Function(GameLoop game, double delta);
/// [🇬🇧] Frame render callback signature passed to [startGame].
///
/// [🇹🇷] [startGame] fonksiyonuna verilen kare çizim geri çağrısıdır.
///
/// [🇮🇳] [startGame] को दिए जाने वाले फ़्रेम ड्रॉ कॉलबैक का प्रकार है।
///
/// Example:
/// ```dart
/// GameDraw onDraw = (game) => game.canvas.clear("#000000");
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
typedef GameDraw = void Function(GameLoop game);
