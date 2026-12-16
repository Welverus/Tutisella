part of '../attributes.dart';

abstract class HtmlEventHandler {
  const HtmlEventHandler._(this.callback);
  final EventCallback callback;
}
