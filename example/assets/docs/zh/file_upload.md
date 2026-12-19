# 文件上传

从用户的设备接收图片、文档或其他文件并保存在服务器上，在安全方面需要格外小心。文件大小、扩展名、谁可以上传以及谁可以下载都必须加以控制。

Tutisella! 将文件上传流程分为两部分。

| 部分 | 运行位置 | 作用 |
|---|---|---|
| `FileUpload` | 服务器 | 执行规则、检查权限并将文件保存在磁盘上。 |
| `pickFile()` | 客户端（浏览器） | 让用户选择文件、上传至服务器并返回文件地址。 |

> 如果只想在浏览器内存中读取文件而不发送到服务器，请使用[选择器](/docs/pickers)章节中的 `showFilePicker`、`showFilesPicker` 和 `showImagePicker` 函数。

## 1. 在服务器上配置 FileUpload

要启用文件上传，你需要在 `Tutisella().init()` 中传入一个 `FileUpload` 对象。

```dart
import 'package:tutisella/tutisella.dart';

void main(List<String> arguments) {
  final uploads = FileUpload(
    directory: '.uploads',
    allowedExtensions: ['png', 'jpg', 'jpeg', 'webp'],
    maxFileSize: 5 * 1024 * 1024,
    onAuthorize: (request) {
      return true;
    },
    onApprove: (request, file) {
      return UploadApproval(
        access: .public,
        data: {'uploadedBy': 'guest'},
      );
    },
  );

  Tutisella().init(
    pages,
    fileUpload: uploads,
  );
}
```

服务器启动时，`uploads` 会自动准备就绪，开放 `POST /_tutisella/upload` 地址用于上传，以及 `GET /_tutisella/files/<id>` 地址用于下载。

> `FileUpload` 只能存在于服务器代码（`main`）中，不应放在编写页面和事件的客户端代码中。

### FileUpload 参数

| 参数 | 默认值 | 说明 |
|---|---|---|
| `onAuthorize` | 必填 | 在请求到达时立即决定是否允许上传。 |
| `onApprove` | 必填 | 在临时读取文件后，批准或拒绝永久保存。 |
| `onAccess` | `null` | 对条件访问（`conditional`）文件进行下载权限检查。 |
| `directory` | `'.uploads'` | 用于保存文件的文件夹。 |
| `origin` | `null` | 预期的来源地址（`https://ornek.com`）。如果为空，则使用请求中的来源。 |
| `maxFileSize` | 20 MB | 单个文件的最大字节大小。 |
| `maxTotalSize` | 1 GB | 所有已上传文件的总字节上限。 |
| `maxFiles` | `10000` | 最多可保存的文件数量。 |
| `maxConcurrentUploads` | `4` | 可同时处理的最大上传数量。 |
| `uploadTimeout` | 120 秒 | 上传请求的超时时间。 |
| `allowedExtensions` | `[]` | 允许的扩展名。如果为空，则接受所有未被禁止的扩展名。 |
| `blockedExtensions` | `FileRules.defaultBlocked` | 被禁止的扩展名列表。 |

`directory` 路径不能位于 `assets` 或公开文件夹内部或其上级目录中。如果存在冲突，服务器将无法启动。

## 2. 三阶段安全流程

每次上传和访问都会经过三项检查。

### 1) onAuthorize

在浏览器发送上传请求时立即执行，早于读取文件主体。你可以在此处进行会话、Cookie 或请求头检查。如果返回 `false`，请求将立即以 `403` 被拒绝。

```dart
onAuthorize: (request) {
  final token = request.headers['authorization'];
  return token != null && token.isNotEmpty;
},
```

### 2) onApprove

在文件进入临时区域后执行。你会收到一个 `UploadCandidate` 对象。

| 成员 | 类型 | 说明 |
|---|---|---|
| `name` | `String` | 文件名。 |
| `size` | `int` | 以字节为单位的文件大小。 |
| `mimeType` | `String` | 从文件内容中检测到的类型。 |
| `extension` | `String` | 小写扩展名。 |
| `read()` | `Stream<List<int>>` | 以流的方式读取文件内容。 |

返回 `UploadApproval` 表示批准，返回 `null` 表示拒绝。

```dart
onApprove: (request, file) {
  if (!file.mimeType.startsWith('image/')) {
    return null;
  }
  return UploadApproval(
    access: .conditional,
    data: {'originalName': file.name},
  );
},
```

`UploadApproval` 中的 `data` 映射会作为元数据保存在文件旁边。

### 3) onAccess

在下载或查看文件时执行访问控制。

`UploadApproval` 提供两种访问模式：

| 访问模式 | 行为 |
|---|---|
| `FileAccess.public` | 知道文件地址的任何人都可以访问该文件。 |
| `FileAccess.conditional` | 默认模式。在下载时会调用 `onAccess`。 |

> `UploadApproval` 默认使用 `FileAccess.conditional`。如果你希望文件直接对所有人公开，请指定 `access: .public`，否则务必定义 `onAccess`。如果未定义 `onAccess`，对条件访问文件的访问将被拒绝。

```dart
onAccess: (request, file) {
  return file.data['owner'] == 'ali';
},
```

## 3. 文件规则（FileRules）

`FileRules` 为文件名和扩展名提供内置保护。

- `FileRules.defaultBlocked` 列表默认会拦截可执行文件和安装包文件（如 `exe`、`apk`、`msi`、`bat`、`sh`、`ps1`、`jar`、`dll` 等）。
- 文件名不能为空，不能超过 200 个字符，不能以点号结尾，且不能包含 `/` 或 `\`。
- Tutisella! 还会检查文件内容的开头字节，从而拒绝伪装的可执行文件。
- 对于图片（`png`、`jpeg`、`gif`、`webp`），它会根据文件字节自行判断真实的内容类型。

## 4. 在客户端中使用 pickFile()

要让用户在浏览器中选择文件并发送到服务器，需要调用 `pickFile()`。

```dart
String? uploadedUrl;

Page(
  path: '/',
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .button(
          text: '上传图片',
          onClick: (details) async {
            final url = await pickFile(
              allowedExtensions: ['png', 'jpg', 'webp'],
              maxFileSize: 5 * 1024 * 1024,
            );
            if (url == null) {
              showErrorToast('文件上传失败。');
              return;
            }
            uploadedUrl = url;
            setState();
          },
        ),
        if (uploadedUrl != null)
          .image(uploadedUrl!, width: 240),
      ],
    ),
  ],
)
```

上传成功后，`pickFile()` 会返回格式为 `/_tutisella/files/<32-karakter-kimlik>` 的地址。如果用户取消选择、不符合规则或被服务器拒绝，则会返回 `null`。

### pickFile 参数

| 参数 | 默认值 | 说明 |
|---|---|---|
| `allowedExtensions` | `[]` | 文件选择器中允许的扩展名。 |
| `blockedExtensions` | `FileRules.defaultBlocked` | 不可选择的扩展名。 |
| `maxFileSize` | `null` | 客户端最大字节限制。 |
| `timeout` | 150 秒 | 上传请求超时时间。 |

客户端的 `allowedExtensions` 和 `maxFileSize` 检查可以为用户提供快速反馈。真正的安全边界始终是服务器上的 `FileUpload` 设置。

## 5. 在服务器上管理已上传的文件

你可以通过 `FileUpload` 对象读取、创建或删除保存在服务器上的文件。

```dart
final file = uploads.get(url);
if (file != null) {
  print('${file.name} - ${file.size} 字节');
}
```

### UploadedFile 属性

| 成员 | 类型 | 说明 |
|---|---|---|
| `id` | `String` | 32 个字符的唯一标识。 |
| `url` | `String` | `/_tutisella/files/<id>` 访问地址。 |
| `name` | `String` | 原始文件名。 |
| `extension` | `String` | 小写扩展名。 |
| `size` | `int` | 以字节为单位的大小。 |
| `mimeType` | `String` | 已验证的内容类型。 |
| `createdAt` | `DateTime` | 上传时间。 |
| `access` | `FileAccess` | 访问类型（`public` 或 `conditional`）。 |
| `data` | `Map<String, dynamic>` | 在 `onApprove` 中保存的元数据。 |

### 管理方法

许多方法既接受单独的 `id`，也接受完整的 `url`（`/ _tutisella/files/<id>`）。

| 方法 | 说明 |
|---|---|
| `get(idOrUrl)` | 返回已保存的 `UploadedFile` 信息。 |
| `getAll()` | 返回所有文件的列表。 |
| `exists(idOrUrl)` | 检查文件是否存在。 |
| `getSize(idOrUrl)` | 返回单个文件的字节大小。 |
| `getTotalSize()` | 返回已使用的总空间（以字节为单位）。 |
| `getCount()` | 返回已保存的文件数量。 |
| `openRead(idOrUrl)` | 将文件内容作为 `Stream<List<int>>` 打开。 |
| `create(name:, bytes:, approval:)` | 直接从服务器内部保存新文件。 |
| `remove(idOrUrl)` | 从磁盘和记录中删除文件。 |
| `removeWhere(condition)` | 删除符合条件的文件，并返回被删除的数量。 |
| `removeAll()` | 删除所有已上传的文件。 |

例如，清理超过 30 天的文件：

```dart
final sinir = DateTime.now().subtract(Duration(days: 30));
await uploads.removeWhere((file) => file.createdAt.isBefore(sinir));
```

## 6. 常见错误

**文件已上传，但访问图片或地址时收到 `403`。**
`UploadApproval()` 默认使用 `access: .conditional`。如果你希望文件对所有人公开，请传入 `access: .public`；如果需要限制访问，请在 `FileUpload` 中定义 `onAccess`。

**我用 `pickFile()` 选择了文件，但返回了 `null`。**
可能是以下原因之一：
- 用户取消了文件选择窗口。
- 扩展名不在 `allowedExtensions` 中，或位于 `blockedExtensions` 中。
- 文件大小超过了 `maxFileSize` 限制。
- 服务器上未定义 `fileUpload`，或者被 `onAuthorize` / `onApprove` 拒绝。

**我同时传入了 `allowedExtensions` 和 `blockedExtensions`，选择器没有打开。**
如果你允许的所有扩展名同时都在被禁止列表中，就没有可选择的类型，`pickFile()` 会立即返回 `null`。

**我把 `.uploads` 文件夹放进了 `assets/` 里面，服务器无法启动。**
出于安全要求，上传目录不能与公开的 `assets` 文件夹冲突。请使用如 `.uploads` 这样单独的文件夹名称。

## 总结

| 需求 | 使用方法 |
|---|---|
| 在服务器上开启上传系统 | `Tutisella().init(pages, fileUpload: FileUpload(...))` |
| 决定谁可以上传 | `onAuthorize` |
| 检查文件并选择访问类型 | `onApprove` 和 `UploadApproval` |
| 授予条件下载权限 | `onAccess` |
| 从浏览器选择文件并上传 | `pickFile()` |
| 仅在浏览器中读取文件 | `showFilePicker()`, `showImagePicker()` |
| 读取或删除已保存的文件 | `get`, `openRead`, `remove`, `removeWhere` |