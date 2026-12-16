import '../core/block.dart';
import '../../decoration.dart';
import '../helpers/print.dart' as log;
import 'toast_position.dart';

void setState() {}
String? showToast({
  required Block content,
  ToastPosition position = ToastPosition.bottomCenter,
  Duration duration = const Duration(seconds: 5),
  Duration animationDuration = const Duration(milliseconds: 400),
  bool autoDismiss = true,
  bool swipeToDismiss = true,
  bool pauseOnHover = true,
  bool showCloseButton = true,
  Decoration? decoration,
  void Function()? onClose,
  void Function()? onTap,
}) {
  log.warning("showToast yalnızca istemcide kullanılabilir.", sender: "TOAST");
  return null;
}

void removeToast(String? id) {}
void removeAllToasts() {}
Future<dynamic> showModal({
  required String title,
  required List<Block> buttons,
  Decoration? decoration,
  Decoration? titleDecoration,
  double maxHeight = 70,
  bool dismissible = true,
  bool closeOnEscape = true,
  Duration animationDuration = const Duration(milliseconds: 300),
}) async {
  log.warning("showModal yalnızca istemcide kullanılabilir.", sender: "MODAL");
  return null;
}

Future<void> closeModal([dynamic result]) async {}
Future<dynamic> showDialog({
  required Block content,
  bool dismissible = true,
  bool closeOnEscape = true,
  Duration animationDuration = const Duration(milliseconds: 200),
  String label = "Dialog",
}) async {
  log.warning(
    "showDialog yalnızca istemcide kullanılabilir.",
    sender: "DIALOG",
  );
  return null;
}

Future<void> closeDialog([dynamic result]) async {}
