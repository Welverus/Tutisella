import 'animation_types.dart';
import 'game_types.dart';
import 'motion.dart';

Future<MotionPlayer?> animate(
  String id, {
  required List<MotionFrame> frames,
  Motion motion = const Motion(),
  Duration delay = Duration.zero,
  int repeat = 1,
  MotionDirection direction = MotionDirection.normal,
  bool keepEnd = false,
  bool respectReducedMotion = true,
}) async => null;
void stopAnimation(String id) {}
void stopAllAnimations() {}
GameLoop? startGame(
  String id, {
  required GameUpdate update,
  required GameDraw draw,
  int updatesPerSecond = 120,
  int maxStepsPerFrame = 8,
}) => null;
GameLoop? getGame(String id) => null;
void stopGame(String id) {}
void stopAllGames() {}
