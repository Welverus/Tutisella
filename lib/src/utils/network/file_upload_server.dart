import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:shelf/shelf.dart';

import '../helpers/print.dart' as log;
import 'file_rules.dart';

/// [🇬🇧] Access level for an uploaded file (`public` or `conditional`).
///
/// [🇹🇷] Yüklenen dosyanın erişim düzeyidir (`public` veya `conditional`).
///
/// [🇮🇳] अपलोड की गई फ़ाइल का एक्सेस स्तर (`public` या `conditional`) है।
///
/// Example:
/// ```dart
/// const approval = UploadApproval(access: FileAccess.public);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
enum FileAccess { public, conditional }

/// [🇬🇧] Approval decision returned from [FileUpload.onApprove] with access mode and metadata.
///
/// [🇹🇷] [FileUpload.onApprove] içinden erişim kipi ve ek verilerle döndürülen onay kararıdır.
///
/// [🇮🇳] [FileUpload.onApprove] से एक्सेस मोड और मेटाडेटा के साथ लौटाया गया स्वीकृति निर्णय है।
///
/// Example:
/// ```dart
/// return const UploadApproval(access: FileAccess.public);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class UploadApproval {
  final FileAccess access;
  final Map<String, dynamic> data;
  const UploadApproval({
    this.access = FileAccess.conditional,
    this.data = const {},
  });
}

/// [🇬🇧] Represents an incoming temporary upload waiting for validation in [FileUpload.onApprove].
///
/// [🇹🇷] [FileUpload.onApprove] içinde doğrulama bekleyen geçici yükleme dosyasını temsil eder.
///
/// [🇮🇳] [FileUpload.onApprove] में सत्यापन की प्रतीक्षा कर रही अस्थायी अपलोड फ़ाइल को दर्शाता है।
///
/// Example:
/// ```dart
/// if (file.extension == "png") return const UploadApproval();
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class UploadCandidate {
  final String name;
  final int size;
  final String mimeType;
  final File _file;
  UploadCandidate._(this.name, this.size, this.mimeType, this._file);
  String get extension => FileRules.extension(name);
  Stream<List<int>> read() => _file.openRead();
}

/// [🇬🇧] Metadata record of a stored uploaded file served by [FileUpload].
///
/// [🇹🇷] [FileUpload] tarafından saklanan ve sunulan yüklenmiş dosyanın kayıt bilgisidir.
///
/// [🇮🇳] [FileUpload] द्वारा संग्रहीत और परोसी गई अपलोड की गई फ़ाइल का मेटाडेटा रिकॉर्ड है।
///
/// Example:
/// ```dart
/// print(file.url);
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class UploadedFile {
  final String id;
  final String name;
  final int size;
  final String mimeType;
  final DateTime createdAt;
  final FileAccess access;
  final String _data;
  UploadedFile._({
    required this.id,
    required this.name,
    required this.size,
    required this.mimeType,
    required this.createdAt,
    required this.access,
    required this._data,
  });
  String get url => "${FileRules.filePath}$id";
  String get extension => FileRules.extension(name);
  Map<String, dynamic> get data {
    return jsonDecode(_data) as Map<String, dynamic>;
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "size": size,
      "mimeType": mimeType,
      "createdAt": createdAt.toIso8601String(),
      "access": access.name,
      "data": data,
    };
  }

  factory UploadedFile._fromJson(Map<String, dynamic> json) {
    return UploadedFile._(
      id: json["id"] as String,
      name: json["name"] as String,
      size: json["size"] as int,
      mimeType: json["mimeType"] as String,
      createdAt: DateTime.parse(json["createdAt"] as String),
      access: FileAccess.values.byName(json["access"] as String),
      data: jsonEncode(json["data"] as Map<String, dynamic>),
    );
  }
}

typedef _UploadResult = ({int status, String? url, String message});

/// [🇬🇧] Configures server-side file upload storage, limits, authorization, and serving rules.
///
/// [🇹🇷] Sunucu tarafında dosya yükleme depolamasını, sınırlarını, yetkisini ve sunum kurallarını ayarlar.
///
/// [🇮🇳] सर्वर-साइड फ़ाइल अपलोड स्टोरेज, सीमाएँ, अनुमति और सर्विंग नियम कॉन्फ़िगर करता है।
///
/// Example:
/// ```dart
/// FileUpload(
///   onAuthorize: (req) => true,
///   onApprove: (req, file) => const UploadApproval(),
/// )
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
class FileUpload {
  /// [🇬🇧] Filesystem directory path where uploaded files and metadata are stored.
  ///
  /// [🇹🇷] Yüklenen dosyaların ve kayıtların saklandığı sunucu klasör yoludur.
  ///
  /// [🇮🇳] अपलोड की गई फ़ाइलों और मेटाडेटा को सहेजने वाला सर्वर फ़ोल्डर पथ है।
  final String directory;
  /// [🇬🇧] Allowed request origin enforcing same-origin upload security.
  ///
  /// [🇹🇷] Yükleme güvenliği için izin verilen kaynak adresidir (`origin`).
  ///
  /// [🇮🇳] अपलोड सुरक्षा के लिए अनुमत स्रोत (`origin`) पता है।
  final String? origin;
  /// [🇬🇧] Maximum allowed size in bytes for a single uploaded file.
  ///
  /// [🇹🇷] Tek bir yüklenen dosya için izin verilen en yüksek bayt boyutudur.
  ///
  /// [🇮🇳] एक अपलोड की गई फ़ाइल के लिए अधिकतम अनुमत आकार (बाइट्स में) है।
  final int maxFileSize;
  /// [🇬🇧] Maximum total storage size in bytes across all uploaded files.
  ///
  /// [🇹🇷] Tüm yüklenen dosyalar için toplam depolama sınırıdır (bayt).
  ///
  /// [🇮🇳] सभी अपलोड की गई फ़ाइलों के लिए कुल स्टोरेज सीमा (बाइट्स में) है।
  final int maxTotalSize;
  /// [🇬🇧] Maximum number of stored files permitted in [directory].
  ///
  /// [🇹🇷] [directory] içinde saklanmasına izin verilen en yüksek dosya sayısıdır.
  ///
  /// [🇮🇳] [directory] में संग्रहीत की जा सकने वाली अधिकतम फ़ाइल संख्या है।
  final int maxFiles;
  /// [🇬🇧] Maximum concurrent uploads processed at the same time.
  ///
  /// [🇹🇷] Aynı anda işlenen en yüksek eşzamanlı yükleme sayısıdır.
  ///
  /// [🇮🇳] एक साथ प्रोसेस होने वाले अधिकतम समवर्ती अपलोड की संख्या है।
  final int maxConcurrentUploads;
  /// [🇬🇧] Timeout limit for reading a single uploaded file stream.
  ///
  /// [🇹🇷] Tek bir dosya yükleme akışını okumak için zaman aşımı süresidir.
  ///
  /// [🇮🇳] एक फ़ाइल अपलोड स्ट्रीम पढ़ने की समय-सीमा है।
  final Duration uploadTimeout;
  /// [🇬🇧] Authorization callback checking whether the request is allowed to upload.
  ///
  /// [🇹🇷] İsteğin dosya yükleme yetkisine sahip olup olmadığını doğrulayan geri çağrıdır.
  ///
  /// [🇮🇳] अनुरोध को फ़ाइल अपलोड करने की अनुमति है या नहीं, यह जाँचने वाला कॉलबैक है।
  final FutureOr<bool> Function(Request request) onAuthorize;
  /// [🇬🇧] Validation callback approving or rejecting a temporary [UploadCandidate].
  ///
  /// [🇹🇷] Geçici [UploadCandidate] dosyasını onaylayan veya reddeden geri çağrıdır.
  ///
  /// [🇮🇳] अस्थायी [UploadCandidate] को स्वीकृत या अस्वीकृत करने वाला कॉलबैक है।
  final FutureOr<UploadApproval?> Function(
    Request request,
    UploadCandidate file,
  )
  onApprove;
  /// [🇬🇧] Access callback evaluated when requesting conditional uploaded files.
  ///
  /// [🇹🇷] Koşullu erişime sahip dosyalar istendiğinde çalışan yetki kontrolüdür.
  ///
  /// [🇮🇳] सशर्त फ़ाइलों का अनुरोध करते समय चलने वाला एक्सेस कॉलबैक है।
  final FutureOr<bool> Function(Request request, UploadedFile file)? onAccess;
  final Set<String> _allowed;
  final Set<String> _blocked;
  final Map<String, UploadedFile> _files = {};
  final Set<String> _deleting = {};
  final Random _random = Random.secure();
  final RegExp _idPattern = RegExp(r"^[a-f0-9]{32}$");
  Directory? _root;
  Future<bool>? _initializing;
  bool _healthy = false;
  int _used = 0;
  int _reserved = 0;
  int _active = 0;
  FileUpload({
    this.directory = ".uploads",
    this.origin,
    this.maxFileSize = 20 * 1024 * 1024,
    this.maxTotalSize = 1024 * 1024 * 1024,
    this.maxFiles = 10000,
    this.maxConcurrentUploads = 4,
    this.uploadTimeout = const Duration(seconds: 120),
    List<String> allowedExtensions = const [],
    List<String> blockedExtensions = FileRules.defaultBlocked,
    required this.onAuthorize,
    required this.onApprove,
    this.onAccess,
  }) : _allowed = FileRules.normalize(allowedExtensions),
       _blocked = FileRules.normalize(blockedExtensions);
  int get activeUploads => _active;
  int get reservedSize => _reserved;
  bool get isReady => _root != null && _healthy;
  String _join(String first, String second) {
    return "$first${Platform.pathSeparator}$second";
  }

  String _newId() {
    return List.generate(
      16,
      (_) => _random.nextInt(256).toRadixString(16).padLeft(2, "0"),
    ).join();
  }

  Directory _folder(String id) {
    return Directory(_join(_root!.path, id));
  }

  File _blob(String id) {
    return File(_join(_folder(id).path, "file"));
  }

  bool _inside(String child, String parent) {
    if (Platform.isWindows) {
      child = child.toLowerCase();
      parent = parent.toLowerCase();
    }
    final prefix = parent.endsWith(Platform.pathSeparator)
        ? parent
        : "$parent${Platform.pathSeparator}";
    return child == parent || child.startsWith(prefix);
  }

  Future<bool> initialize({List<String> publicDirectories = const []}) {
    return _initializing ??= _initialize(publicDirectories);
  }

  Future<bool> _initialize(List<String> publicDirectories) async {
    try {
      if (directory.trim().isEmpty ||
          maxFileSize <= 0 ||
          maxTotalSize < maxFileSize ||
          maxFiles <= 0 ||
          maxConcurrentUploads <= 0 ||
          uploadTimeout.inMicroseconds <= 0 ||
          !FileRules.validExtensions(_allowed) ||
          !FileRules.validExtensions(_blocked)) {
        log.error("Geçersiz dosya yükleme ayarları.", sender: "UPLOAD");
        return false;
      }
      if (origin != null) {
        final uri = Uri.tryParse(origin!);
        if (uri == null ||
            !const {"http", "https"}.contains(uri.scheme) ||
            uri.host.isEmpty ||
            uri.userInfo.isNotEmpty ||
            uri.origin != origin) {
          log.error("Geçersiz origin ayarı.", sender: "UPLOAD");
          return false;
        }
      }
      final dir = Directory(directory).absolute;
      await dir.create(recursive: true);
      final real = await dir.resolveSymbolicLinks();
      for (final path in ["assets", ...publicDirectories]) {
        final public = Directory(path);
        if (!await public.exists()) continue;
        final location = await public.resolveSymbolicLinks();
        if (_inside(real, location) || _inside(location, real)) {
          log.error(
            "Yükleme dizini açık dosya dizinleriyle çakışıyor.",
            sender: "UPLOAD",
          );
          return false;
        }
      }
      final root = Directory(real);
      await for (final entity in root.list(followLinks: false)) {
        final name = entity.uri.pathSegments
            .where((value) => value.isNotEmpty)
            .last;
        if (name.startsWith(".pending-") &&
            _idPattern.hasMatch(name.substring(9))) {
          if (entity is! Directory) return false;
          await entity.delete(recursive: true);
          continue;
        }
        if (!_idPattern.hasMatch(name)) continue;
        if (entity is! Directory) return false;
        final meta = File(_join(entity.path, "metadata.json"));
        final file = File(_join(entity.path, "file"));
        if (await FileSystemEntity.type(meta.path, followLinks: false) !=
                FileSystemEntityType.file ||
            await FileSystemEntity.type(file.path, followLinks: false) !=
                FileSystemEntityType.file ||
            await meta.length() > 32768) {
          log.error("Geçersiz dosya kaydı.", sender: "UPLOAD");
          return false;
        }
        final item = UploadedFile._fromJson(
          jsonDecode(await meta.readAsString()) as Map<String, dynamic>,
        );
        if (item.id != name ||
            !FileRules.validName(item.name) ||
            item.size < 0 ||
            item.size != await file.length() ||
            !_safeMimeTypes.contains(item.mimeType)) {
          log.error("Dosya kaydı doğrulanamadı.", sender: "UPLOAD");
          return false;
        }
        _files[item.id] = item;
        _used += item.size;
      }
      _root = root;
      _healthy = true;
      log.success("${_files.length} dosya hazır.", sender: "UPLOAD");
      return true;
    } catch (e) {
      log.error("Dosya sistemi başlatılamadı: $e", sender: "UPLOAD");
      return false;
    }
  }

  static const _imageTypes = {
    "png": "image/png",
    "jpg": "image/jpeg",
    "jpeg": "image/jpeg",
    "gif": "image/gif",
    "webp": "image/webp",
  };
  static const _safeMimeTypes = {
    "image/png",
    "image/jpeg",
    "image/gif",
    "image/webp",
    "application/octet-stream",
  };
  bool _matches(List<int> bytes, List<int> pattern, [int offset = 0]) {
    if (bytes.length < offset + pattern.length) return false;
    for (int i = 0; i < pattern.length; i++) {
      if (bytes[offset + i] != pattern[i]) return false;
    }
    return true;
  }

  String _mime(List<int> bytes) {
    if (_matches(bytes, [137, 80, 78, 71, 13, 10, 26, 10])) {
      return "image/png";
    }
    if (_matches(bytes, [255, 216, 255])) {
      return "image/jpeg";
    }
    if (_matches(bytes, "GIF87a".codeUnits) ||
        _matches(bytes, "GIF89a".codeUnits)) {
      return "image/gif";
    }
    if (_matches(bytes, "RIFF".codeUnits) &&
        _matches(bytes, "WEBP".codeUnits, 8)) {
      return "image/webp";
    }
    return "application/octet-stream";
  }

  bool _isExecutable(List<int> bytes) {
    return _matches(bytes, [77, 90]) ||
        _matches(bytes, [127, 69, 76, 70]) ||
        _matches(bytes, [254, 237, 250, 206]) ||
        _matches(bytes, [254, 237, 250, 207]) ||
        _matches(bytes, [206, 250, 237, 254]) ||
        _matches(bytes, [207, 250, 237, 254]);
  }

  _UploadResult _result(int status, String message, [String? url]) {
    return (status: status, url: url, message: message);
  }

  Future<_UploadResult> _save({
    required String name,
    required Stream<List<int>> bytes,
    required FutureOr<UploadApproval?> Function(UploadCandidate candidate)
    approve,
    int? expectedLength,
  }) async {
    if (!isReady) {
      return _result(503, "Dosya sistemi hazır değil.");
    }
    if (!FileRules.accepts(name, _allowed, _blocked)) {
      return _result(415, "Dosya türü kabul edilmiyor.");
    }
    if (expectedLength != null && expectedLength > maxFileSize) {
      return _result(413, "Dosya çok büyük.");
    }
    if (_active >= maxConcurrentUploads) {
      return _result(503, "Yükleme kapasitesi dolu.");
    }
    if (_files.length + _active >= maxFiles) {
      return _result(507, "Dosya sayısı sınırı dolu.");
    }
    if (_used + _reserved >= maxTotalSize) {
      return _result(507, "Depolama kapasitesi dolu.");
    }
    _active++;
    final id = _newId();
    final staged = _folder(".pending-$id");
    final file = File(_join(staged.path, "file"));
    final watch = Stopwatch()..start();
    RandomAccessFile? writer;
    StreamIterator<List<int>>? reader;
    final header = <int>[];
    int size = 0;
    bool committed = false;
    bool created = false;
    try {
      if (_files.containsKey(id) || await staged.exists()) {
        return _result(503, "Dosya kimliği oluşturulamadı.");
      }
      await staged.create();
      created = true;
      writer = await file.open(mode: FileMode.write);
      reader = StreamIterator(bytes);
      while (true) {
        final remaining = uploadTimeout - watch.elapsed;
        if (remaining.inMicroseconds <= 0) {
          return _result(408, "Yükleme süresi doldu.");
        }
        if (!await reader.moveNext().timeout(remaining)) break;
        final chunk = reader.current;
        if (chunk.length > maxFileSize - size) {
          return _result(413, "Dosya çok büyük.");
        }
        if (chunk.length > maxTotalSize - _used - _reserved) {
          return _result(507, "Depolama kapasitesi dolu.");
        }
        size += chunk.length;
        _reserved += chunk.length;
        if (header.length < 16) {
          header.addAll(chunk.take(16 - header.length));
        }
        await writer.writeFrom(chunk);
      }
      await writer.flush();
      await writer.close();
      writer = null;
      if (expectedLength != null && expectedLength != size) {
        return _result(400, "Dosya boyutu uyuşmuyor.");
      }
      if (_isExecutable(header)) {
        return _result(415, "Çalıştırılabilir dosya reddedildi.");
      }
      final mimeType = _mime(header);
      final expectedMime = _imageTypes[FileRules.extension(name)];
      if (expectedMime != null && expectedMime != mimeType) {
        return _result(415, "Dosya içeriği uzantısıyla uyuşmuyor.");
      }
      final approval = await approve(
        UploadCandidate._(
          name,
          size,
          expectedMime ?? "application/octet-stream",
          file,
        ),
      );
      if (approval == null) {
        return _result(403, "Dosya onaylanmadı.");
      }
      if (approval.access == FileAccess.conditional && onAccess == null) {
        return _result(403, "Dosya erişim kuralı tanımlanmamış.");
      }
      final data = jsonEncode(approval.data);
      if (utf8.encode(data).length > 16384) {
        return _result(400, "Dosya ek verileri çok büyük.");
      }
      final item = UploadedFile._(
        id: id,
        name: name,
        size: size,
        mimeType: expectedMime ?? "application/octet-stream",
        createdAt: DateTime.now().toUtc(),
        access: approval.access,
        data: data,
      );
      final meta = File(_join(staged.path, "metadata.json"));
      await meta.writeAsString(jsonEncode(item.toJson()), flush: true);
      await staged.rename(_folder(id).path);
      _files[id] = item;
      _used += size;
      committed = true;
      return _result(201, "Dosya oluşturuldu.", item.url);
    } on TimeoutException {
      return _result(408, "Yükleme süresi doldu.");
    } catch (e) {
      log.error("Dosya oluşturulamadı: $e", sender: "UPLOAD");
      return _result(500, "Dosya oluşturulamadı.");
    } finally {
      try {
        await reader?.cancel();
      } catch (_) {}
      try {
        await writer?.close();
        if (!committed && created && await staged.exists()) {
          await staged.delete(recursive: true);
        }
      } catch (e) {
        _healthy = false;
        log.error("Geçici dosya temizlenemedi: $e", sender: "UPLOAD");
      }
      _reserved -= size;
      _active--;
    }
  }

  String? _id(String idOrUrl) {
    final id = idOrUrl.startsWith(FileRules.filePath)
        ? idOrUrl.substring(FileRules.filePath.length)
        : idOrUrl;
    return _idPattern.hasMatch(id) ? id : null;
  }

  UploadedFile? get(String idOrUrl) {
    final id = _id(idOrUrl);
    if (id == null || _deleting.contains(id)) return null;
    return _files[id];
  }

  List<UploadedFile> getAll() {
    return _files.values.where((file) => !_deleting.contains(file.id)).toList();
  }

  bool exists(String idOrUrl) => get(idOrUrl) != null;
  int? getSize(String idOrUrl) => get(idOrUrl)?.size;
  int getTotalSize() => _used;
  int getCount() => getAll().length;
  Stream<List<int>>? openRead(String idOrUrl) {
    final item = get(idOrUrl);
    return item == null ? null : _blob(item.id).openRead();
  }

  Future<String?> create({
    required String name,
    required Stream<List<int>> bytes,
    required UploadApproval approval,
  }) async {
    final result = await _save(
      name: name,
      bytes: bytes,
      approve: (_) => approval,
    );
    if (result.url == null) {
      log.warning(result.message, sender: "UPLOAD");
    }
    return result.url;
  }

  Future<bool> remove(String idOrUrl) async {
    final item = get(idOrUrl);
    if (item == null || _root == null) return false;
    if (!_deleting.add(item.id)) return false;
    try {
      final staged = await _folder(item.id)
          .rename(_folder(".pending-${item.id}").path);
      _files.remove(item.id);
      await staged.delete(recursive: true);
      _used -= item.size;
      return true;
    } catch (e) {
      _healthy = false;
      log.error("Dosya silinemedi: $e", sender: "UPLOAD");
      return false;
    } finally {
      _deleting.remove(item.id);
    }
  }

  Future<int> removeWhere(
    FutureOr<bool> Function(UploadedFile file) condition,
  ) async {
    int count = 0;
    for (final item in getAll()) {
      if (await condition(item) && await remove(item.id)) {
        count++;
      }
    }
    return count;
  }

  Future<int> removeAll() {
    return removeWhere((_) => true);
  }

  Response _json(int status, Map<String, dynamic> data) {
    return Response(
      status,
      body: jsonEncode(data),
      headers: {
        "Content-Type": "application/json; charset=utf-8",
        "Cache-Control": "no-store",
        "X-Content-Type-Options": "nosniff",
        if (status == 503) "Retry-After": "1",
      },
    );
  }

  Future<Response> handle(Request request) async {
    try {
      final path = "/${request.url.path}";
      if (path == FileRules.uploadPath) {
        return await _upload(request);
      }
      if (path.startsWith(FileRules.filePath)) {
        return await _download(request, path);
      }
      return Response.notFound("Dosya bulunamadı.");
    } catch (e) {
      log.error("Dosya isteği başarısız: $e", sender: "UPLOAD");
      return _json(500, {"error": "Dosya işlemi başarısız."});
    }
  }

  Future<Response> _upload(Request request) async {
    if (request.method != "POST") {
      return Response(405, headers: {"Allow": "POST"});
    }
    if (!isReady) {
      return _json(503, {"error": "Dosya sistemi hazır değil."});
    }
    final site = request.headers["sec-fetch-site"];
    if (request.headers["x-tutisella-upload"] != "1" ||
        request.headers["origin"] != (origin ?? request.requestedUri.origin) ||
        (site != null && site != "same-origin")) {
      return _json(403, {"error": "Geçersiz istek kaynağı."});
    }
    if (request.headers["content-type"] != "application/octet-stream") {
      return _json(415, {"error": "Geçersiz içerik türü."});
    }
    if (request.contentLength != null && request.contentLength! > maxFileSize) {
      return _json(413, {"error": "Dosya çok büyük."});
    }
    final encoded = request.headers["x-tutisella-filename"];
    if (encoded == null || encoded.length > 2400) {
      return _json(400, {"error": "Geçersiz dosya adı."});
    }
    String name;
    try {
      name = Uri.decodeComponent(encoded);
    } catch (_) {
      return _json(400, {"error": "Geçersiz dosya adı."});
    }
    if (!FileRules.accepts(name, _allowed, _blocked)) {
      return _json(415, {"error": "Dosya türü kabul edilmiyor."});
    }
    if (!await onAuthorize(request)) {
      return _json(403, {"error": "Yükleme yetkisi yok."});
    }
    final result = await _save(
      name: name,
      bytes: request.read(),
      expectedLength: request.contentLength,
      approve: (file) => onApprove(request, file),
    );
    if (result.url == null) {
      return _json(result.status, {"error": result.message});
    }
    return _json(result.status, {"url": result.url});
  }

  Future<Response> _download(Request request, String path) async {
    if (request.method != "GET" && request.method != "HEAD") {
      return Response(405, headers: {"Allow": "GET, HEAD"});
    }
    final item = get(path);
    if (item == null) {
      return _json(404, {"error": "Dosya bulunamadı."});
    }
    if (item.access == FileAccess.conditional) {
      final access = onAccess;
      if (access == null || !await access(request, item)) {
        return _json(403, {"error": "Dosyaya erişim reddedildi."});
      }
    }
    if (get(item.id) != item) {
      return _json(404, {"error": "Dosya bulunamadı."});
    }
    final file = _blob(item.id);
    if (await FileSystemEntity.type(file.path, followLinks: false) !=
        FileSystemEntityType.file) {
      return _json(404, {"error": "Dosya bulunamadı."});
    }
    final inline = item.mimeType.startsWith("image/");
    final name = Uri.encodeComponent(item.name)
        .replaceAll("'", "%27")
        .replaceAll("*", "%2A");
    return Response.ok(
      request.method == "HEAD" ? null : file.openRead(),
      headers: {
        "Content-Type": item.mimeType,
        "Content-Length": item.size.toString(),
        "Content-Disposition":
            "${inline ? "inline" : "attachment"}; filename*=UTF-8''$name",
        "Cache-Control": "private, no-store",
        "X-Content-Type-Options": "nosniff",
        "Content-Security-Policy": "sandbox; default-src 'none'",
        "X-Frame-Options": "DENY",
        if (item.access == FileAccess.conditional)
          "Cross-Origin-Resource-Policy": "same-origin",
      },
    );
  }
}
