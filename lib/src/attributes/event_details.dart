part of '../attributes.dart';

typedef EventCallback = void Function(EventDetails details);

class EventTargetDetails {
  final Object? Function(String property) _read;
  EventTargetDetails(this._read);
  T? get<T>(String property) {
    final value = _read(property);
    return value is T ? value : null;
  }

  String? get id => get<String>("id");
  String? get tag => get<String>("tagName")?.toLowerCase();
  String? get text => get<String>("textContent");
  String? get value => get<String>("value");
  String? get className => get<String>("className");
  bool? get checked => get<bool>("checked");
  bool? get disabled => get<bool>("disabled");
  num? get scrollTop => get<num>("scrollTop");
  num? get scrollLeft => get<num>("scrollLeft");
  num? get scrollHeight => get<num>("scrollHeight");
  num? get scrollWidth => get<num>("scrollWidth");
  num? get clientHeight => get<num>("clientHeight");
  num? get clientWidth => get<num>("clientWidth");
}

class EventDetails {
  final String type;
  final EventTargetDetails target;
  final EventTargetDetails currentTarget;
  final Object? Function(String property) read;
  final void Function() preventDefault;
  final void Function() stopPropagation;
  final void Function() stopImmediatePropagation;
  EventDetails({
    required this.type,
    required this.target,
    required this.currentTarget,
    required this.read,
    required this.preventDefault,
    required this.stopPropagation,
    required this.stopImmediatePropagation,
  });
  T? get<T>(String property) {
    final value = read(property);
    return value is T ? value : null;
  }

  String? get id => currentTarget.id;
  String? get value => target.value;
  bool? get checked => target.checked;
  String? get key => get<String>("key");
  String? get code => get<String>("code");
  String? get data => get<String>("data");
  String? get inputType => get<String>("inputType");
  num? get clientX => get<num>("clientX");
  num? get clientY => get<num>("clientY");
  num? get pageX => get<num>("pageX");
  num? get pageY => get<num>("pageY");
  num? get screenX => get<num>("screenX");
  num? get screenY => get<num>("screenY");
  num? get offsetX => get<num>("offsetX");
  num? get offsetY => get<num>("offsetY");
  num? get movementX => get<num>("movementX");
  num? get movementY => get<num>("movementY");
  num? get button => get<num>("button");
  num? get buttons => get<num>("buttons");
  num? get deltaX => get<num>("deltaX");
  num? get deltaY => get<num>("deltaY");
  num? get deltaZ => get<num>("deltaZ");
  num? get pressure => get<num>("pressure");
  num? get pointerId => get<num>("pointerId");
  String? get pointerType => get<String>("pointerType");
  bool? get ctrlKey => get<bool>("ctrlKey");
  bool? get shiftKey => get<bool>("shiftKey");
  bool? get altKey => get<bool>("altKey");
  bool? get metaKey => get<bool>("metaKey");
  bool? get repeat => get<bool>("repeat");
  bool? get bubbles => get<bool>("bubbles");
  bool? get cancelable => get<bool>("cancelable");
  bool? get defaultPrevented => get<bool>("defaultPrevented");
  num? get timeStamp => get<num>("timeStamp");
}
