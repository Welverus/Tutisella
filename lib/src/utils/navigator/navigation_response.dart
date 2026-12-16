import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:shelf/shelf.dart';

import '../core/page.dart';
import '../session/session_server.dart';

class NavigationResponse {
  static Response html(
    Page page,
    String html, {
    Request? request,
    required Map<String, String> headers,
  }) {
    if (SessionMiddleware.used) {
      return Response.ok(
        html,
        headers: {...headers, "Cache-Control": "private, no-store"},
      );
    }
    if (!page.cacheEnabled ||
        page.cacheDuration.inMilliseconds <= 0 ||
        request?.method != "GET") {
      return Response.ok(html, headers: headers);
    }
    final etag = '"${sha256.convert(utf8.encode(html))}"';
    final values = {
      ...headers,
      "Cache-Control": "private, no-cache, max-age=0, must-revalidate",
      "ETag": etag,
    };
    final match = request!.headers["if-none-match"];
    if (match != null &&
        match
            .split(",")
            .any(
              (value) => value.trim().replaceFirst(RegExp(r'^W/'), "") == etag,
            )) {
      return Response(304, headers: values);
    }
    return Response.ok(html, headers: values);
  }
}
