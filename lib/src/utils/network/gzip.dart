import 'dart:async';
import 'dart:io';

import 'package:shelf/shelf.dart';

class GzipMiddleware {
  static Handler wrap(Handler handler, {int level = 6, int minSize = 1024}) {
    final codec = GZipCodec(level: level);
    return (Request request) async {
      var response = await handler(request);
      final vary = response.headers["vary"] ?? "";
      final values = vary.split(",").map((e) => e.trim().toLowerCase());
      if (!values.contains("*") && !values.contains("accept-encoding")) {
        response = response.change(
          headers: {
            "vary": vary.isEmpty ? "Accept-Encoding" : "$vary, Accept-Encoding",
          },
        );
      }
      final type = (response.mimeType ?? "").toLowerCase();
      final status = response.statusCode;
      if (!_acceptsGzip(request) ||
          !_isCompressible(type) ||
          request.method == "HEAD" ||
          request.method == "CONNECT" ||
          request.headers.containsKey("range") ||
          request.headers.containsKey("authorization") ||
          request.headers.containsKey("cookie") ||
          response.headers.containsKey("set-cookie") ||
          response.headers.containsKey("content-encoding") ||
          response.headers.containsKey("content-range") ||
          response.headers.containsKey("transfer-encoding") ||
          (response.headers["cache-control"] ?? "").toLowerCase().contains(
            "no-transform",
          ) ||
          status < 200 ||
          status == 204 ||
          status == 205 ||
          status == 206 ||
          status == 304) {
        return response;
      }
      final length = response.contentLength;
      if (length != null && length < minSize) {
        return response;
      }
      Stream<List<int>> body;
      if (length == null) {
        final reader = StreamIterator(response.read());
        final chunks = <List<int>>[];
        int size = 0;
        try {
          while (size < minSize) {
            if (!await reader.moveNext()) {
              return response.change(body: chunks.expand((e) => e).toList());
            }
            chunks.add(reader.current);
            size += reader.current.length;
          }
        } catch (_) {
          await reader.cancel();
          rethrow;
        }
        body = _read(reader, chunks);
      } else {
        body = response.read();
      }
      return response.change(
        body: codec.encoder.bind(body),
        headers: {
          "content-encoding": "gzip",
          "content-length": null,
          "etag": null,
          "content-md5": null,
          "content-digest": null,
          "accept-ranges": "none",
        },
      );
    };
  }

  static Stream<List<int>> _read(
    StreamIterator<List<int>> reader,
    List<List<int>> chunks,
  ) async* {
    try {
      for (final chunk in chunks) {
        yield chunk;
      }
      while (await reader.moveNext()) {
        yield reader.current;
      }
    } finally {
      await reader.cancel();
    }
  }

  static bool _acceptsGzip(Request request) {
    final encodings = <String, double>{};
    final header = request.headers["accept-encoding"] ?? "";
    for (final value in header.toLowerCase().split(",")) {
      final parts = value.split(";");
      double quality = 1;
      for (final part in parts.skip(1)) {
        final param = part.trim().split("=");
        if (param.length == 2 && param.first.trim() == "q") {
          quality = double.tryParse(param.last.trim()) ?? 0;
        }
      }
      encodings[parts.first.trim()] = quality;
    }
    return (encodings["gzip"] ?? encodings["*"] ?? 0) > 0;
  }

  static bool _isCompressible(String type) {
    return type != "text/event-stream" &&
        (type.startsWith("text/") ||
            type == "application/javascript" ||
            type == "application/json" ||
            type == "application/xml" ||
            type == "application/wasm" ||
            type == "image/svg+xml" ||
            type.endsWith("+json") ||
            type.endsWith("+xml"));
  }
}
