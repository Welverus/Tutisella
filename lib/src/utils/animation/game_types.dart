import 'physics.dart';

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

typedef GameUpdate = void Function(GameLoop game, double delta);
typedef GameDraw = void Function(GameLoop game);
