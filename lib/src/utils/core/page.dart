// ignore_for_file: library_prefixes

import 'dart:async';

import 'package:tutisella/src/utils/core/page_info.dart';
import 'package:tutisella/tutisella.dart';

import 'page_info_server.dart'
    if (dart.library.js_interop) 'page_info_web.dart'
    as pageInfoPlatform;

class Page {
  final String path;
  final List<Block> Function(Map<String, dynamic> data)? builder;
  final Map<String, EventCallback> windowEvents;
  final Map<String, EventCallback> documentEvents;
  final List<Import>? imports;
  final bool? isDarkTheme;
  final TutisellaTheme? theme;
  final FutureOr<void> Function()? pageStarted;
  final Seo? seo;
  final Decoration? decoration;
  final bool? exportStatic;
  final bool cacheEnabled;
  final bool preloadEnabled;
  final Duration cacheDuration;
  final FutureOr<void> Function()? pageClosed;
  Page({
    required this.path,
    EventCallback? onLoad,
    EventCallback? onUnload,
    EventCallback? onBeforeUnload,
    EventCallback? onResize,
    EventCallback? onFocus,
    EventCallback? onBlur,
    EventCallback? onOnline,
    EventCallback? onOffline,
    EventCallback? onLanguageChange,
    EventCallback? onStorage,
    EventCallback? onHashChange,
    EventCallback? onPopState,
    EventCallback? onPageShow,
    EventCallback? onPageHide,
    EventCallback? onPageSwap,
    EventCallback? onPageReveal,
    EventCallback? onMessage,
    EventCallback? onMessageError,
    EventCallback? onError,
    EventCallback? onUnhandledRejection,
    EventCallback? onRejectionHandled,
    EventCallback? onBeforePrint,
    EventCallback? onAfterPrint,
    EventCallback? onAppInstalled,
    EventCallback? onBeforeInstallPrompt,
    EventCallback? onDeviceMotion,
    EventCallback? onDeviceOrientation,
    EventCallback? onDeviceOrientationAbsolute,
    EventCallback? onOrientationChange,
    EventCallback? onGamepadConnected,
    EventCallback? onGamepadDisconnected,
    EventCallback? onDOMContentLoaded,
    EventCallback? onReadyStateChange,
    EventCallback? onVisibilityChange,
    EventCallback? onFullscreenChange,
    EventCallback? onFullscreenError,
    EventCallback? onPointerLockChange,
    EventCallback? onPointerLockError,
    EventCallback? onSelectionChange,
    EventCallback? onSecurityPolicyViolation,
    EventCallback? onPrerenderingChange,
    EventCallback? onBeforeScriptExecute,
    EventCallback? onAfterScriptExecute,
    EventCallback? onScroll,
    EventCallback? onScrollEnd,
    EventCallback? onScrollSnapChange,
    EventCallback? onScrollSnapChanging,
    Map<String, EventCallback> windowEvents = const {},
    Map<String, EventCallback> documentEvents = const {},
    this.imports = const [],
    this.isDarkTheme = true,
    this.theme = const TutisellaTheme(),
    this.pageStarted,
    this.builder,
    this.seo,
    this.decoration,
    this.exportStatic = false,
    this.cacheEnabled = false,
    this.preloadEnabled = false,
    this.cacheDuration = const Duration(minutes: 5),
    this.pageClosed,
  }) : windowEvents = {
         'load': ?onLoad,
         'unload': ?onUnload,
         'beforeunload': ?onBeforeUnload,
         'resize': ?onResize,
         'focus': ?onFocus,
         'blur': ?onBlur,
         'online': ?onOnline,
         'offline': ?onOffline,
         'languagechange': ?onLanguageChange,
         'storage': ?onStorage,
         'hashchange': ?onHashChange,
         'popstate': ?onPopState,
         'pageshow': ?onPageShow,
         'pagehide': ?onPageHide,
         'pageswap': ?onPageSwap,
         'pagereveal': ?onPageReveal,
         'message': ?onMessage,
         'messageerror': ?onMessageError,
         'error': ?onError,
         'unhandledrejection': ?onUnhandledRejection,
         'rejectionhandled': ?onRejectionHandled,
         'beforeprint': ?onBeforePrint,
         'afterprint': ?onAfterPrint,
         'appinstalled': ?onAppInstalled,
         'beforeinstallprompt': ?onBeforeInstallPrompt,
         'devicemotion': ?onDeviceMotion,
         'deviceorientation': ?onDeviceOrientation,
         'deviceorientationabsolute': ?onDeviceOrientationAbsolute,
         'orientationchange': ?onOrientationChange,
         'gamepadconnected': ?onGamepadConnected,
         'gamepaddisconnected': ?onGamepadDisconnected,
         ...windowEvents,
       },
       documentEvents = {
         'DOMContentLoaded': ?onDOMContentLoaded,
         'readystatechange': ?onReadyStateChange,
         'visibilitychange': ?onVisibilityChange,
         'fullscreenchange': ?onFullscreenChange,
         'fullscreenerror': ?onFullscreenError,
         'pointerlockchange': ?onPointerLockChange,
         'pointerlockerror': ?onPointerLockError,
         'selectionchange': ?onSelectionChange,
         'securitypolicyviolation': ?onSecurityPolicyViolation,
         'prerenderingchange': ?onPrerenderingChange,
         'beforescriptexecute': ?onBeforeScriptExecute,
         'afterscriptexecute': ?onAfterScriptExecute,
         'scroll': ?onScroll,
         'scrollend': ?onScrollEnd,
         'scrollsnapchange': ?onScrollSnapChange,
         'scrollsnapchanging': ?onScrollSnapChanging,
         ...documentEvents,
       };
  static const PageInfo info = PageInfo();
  List<Block> buildContents(
    Map<String, dynamic> data, {
    Seo? effectiveSeo,
    bool staticExport = false,
    bool isDebugMode = false,
  }) {
    return pageInfoPlatform.withPageInfo(
      () => builder?.call(data) ?? <Block>[],
      path: path,
      seo: effectiveSeo ?? seo ?? const Seo(),
      isStatic: staticExport,
      isDebugMode: isDebugMode,
    );
  }
}
