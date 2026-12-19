# File Upload

Receiving images, documents, or other files from a user's device and storing them on the server requires careful attention to security. File size, extension, who can upload, and who can download must always be checked.

Tutisella! splits the file upload process into two parts.

| Part | Where does it run? | What does it do? |
|---|---|---|
| `FileUpload` | Server | Enforces rules, checks permissions, and stores files on disk. |
| `pickFile()` | Client (browser) | Prompts the user to select a file, uploads it to the server, and returns the file URL. |

> If you want to read the file only in browser memory without sending it to the server, use the `showFilePicker`, `showFilesPicker`, and `showImagePicker` functions in the [Pickers](/docs/pickers) section.

## 1. Setting up FileUpload on the server

To enable file uploads, you need to pass a `FileUpload` object into `Tutisella().init()`.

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

When the server starts, `uploads` is prepared automatically, opening `POST /_tutisella/upload` for uploading and `GET /_tutisella/files/<id>` for downloading.

> `FileUpload` must only live in server code (`main`). It must not be placed in client code where pages and events are written.

### FileUpload parameters

| Parameter | Default | Description |
|---|---|---|
| `onAuthorize` | required | Determines whether the upload is allowed as soon as the request arrives. |
| `onApprove` | required | Approves or rejects permanent storage after the file is temporarily read. |
| `onAccess` | `null` | Download permission check for `conditional` files. |
| `directory` | `'.uploads'` | Directory where files will be stored. |
| `origin` | `null` | Expected origin address (`https://ornek.com`). If empty, the origin from the request is used. |
| `maxFileSize` | 20 MB | Maximum byte size of a single file. |
| `maxTotalSize` | 1 GB | Total byte limit of all uploaded files. |
| `maxFiles` | `10000` | Maximum number of files that can be stored. |
| `maxConcurrentUploads` | `4` | Maximum number of uploads that can be processed simultaneously. |
| `uploadTimeout` | 120 seconds | Timeout duration for an upload request. |
| `allowedExtensions` | `[]` | Allowed extensions. If empty, all extensions that are not blocked are accepted. |
| `blockedExtensions` | `FileRules.defaultBlocked` | List of blocked extensions. |

The `directory` path cannot be inside or above `assets` or public file directories. If there is a conflict, the server will not start.

## 2. Three-stage security flow

Every upload and access passes through three checks.

### 1) onAuthorize

Runs as soon as the browser sends the upload request, before the file body is read. You can check sessions, cookies, or headers here. If you return `false`, the request is immediately rejected with `403`.

```dart
onAuthorize: (request) {
  final token = request.headers['authorization'];
  return token != null && token.isNotEmpty;
},
```

### 2) onApprove

Runs after the file is placed in temporary storage. You receive an `UploadCandidate` object.

| Member | Type | Description |
|---|---|---|
| `name` | `String` | File name. |
| `size` | `int` | File size in bytes. |
| `mimeType` | `String` | Type detected from the file contents. |
| `extension` | `String` | Lowercase extension. |
| `read()` | `Stream<List<int>>` | Reads the contents of the file as a stream. |

Return `UploadApproval` to approve, or `null` to reject.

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

The `data` map inside `UploadApproval` is stored alongside the file as metadata.

### 3) onAccess

Performs access control when a file is downloaded or viewed.

`UploadApproval` provides two access modes:

| Access | Behavior |
|---|---|
| `FileAccess.public` | Anyone who knows the file URL can access the file. |
| `FileAccess.conditional` | The default mode. `onAccess` is called during download. |

> `UploadApproval` uses `FileAccess.conditional` by default. If you want the file to be directly public to everyone, specify `access: .public`; otherwise, be sure to define `onAccess`. If `onAccess` is not defined, access to conditional files is denied.

```dart
onAccess: (request, file) {
  return file.data['owner'] == 'ali';
},
```

## 3. File rules (FileRules)

`FileRules` provides built-in protection for file names and extensions.

- The `FileRules.defaultBlocked` list blocks executable and package files (`exe`, `apk`, `msi`, `bat`, `sh`, `ps1`, `jar`, `dll`, etc.) by default.
- A file name cannot be empty, cannot exceed 200 characters, cannot end with a dot, and cannot contain `/` or `\`.
- Tutisella! also checks the first bytes of the file content to reject disguised executable files.
- For images (`png`, `jpeg`, `gif`, `webp`), it determines the actual content type itself from the file bytes.

## 4. Using pickFile() on the client

`pickFile()` is called so the user can select a file from the browser and send it to the server.

```dart
String? uploadedUrl;

Page(
  path: '/',
  builder: (data) => [
    .column(
      gap: .px(12),
      contents: [
        .button(
          text: 'Upload Image',
          onClick: (details) async {
            final url = await pickFile(
              allowedExtensions: ['png', 'jpg', 'webp'],
              maxFileSize: 5 * 1024 * 1024,
            );
            if (url == null) {
              showErrorToast('File upload failed.');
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

When the upload succeeds, `pickFile()` returns an address in the format `/_tutisella/files/<32-character-id>`. If the user cancels the selection, a rule is violated, or the server rejects it, `null` is returned.

### pickFile parameters

| Parameter | Default | Description |
|---|---|---|
| `allowedExtensions` | `[]` | Extensions allowed in the file picker. |
| `blockedExtensions` | `FileRules.defaultBlocked` | Extensions that cannot be selected. |
| `maxFileSize` | `null` | Client-side maximum byte limit. |
| `timeout` | 150 seconds | Upload request timeout duration. |

Client-side `allowedExtensions` and `maxFileSize` checks provide fast feedback to the user. The actual security boundary is always the `FileUpload` settings on the server.

## 5. Managing uploaded files on the server

You can read, create, or delete files stored on the server through the `FileUpload` object.

```dart
final file = uploads.get(url);
if (file != null) {
  print('${file.name} - ${file.size} bytes');
}
```

### UploadedFile properties

| Member | Type | Description |
|---|---|---|
| `id` | `String` | 32-character unique ID. |
| `url` | `String` | `/_tutisella/files/<id>` access URL. |
| `name` | `String` | Original file name. |
| `extension` | `String` | Lowercase extension. |
| `size` | `int` | Size in bytes. |
| `mimeType` | `String` | Verified content type. |
| `createdAt` | `DateTime` | Upload timestamp. |
| `access` | `FileAccess` | Access type (`public` or `conditional`). |
| `data` | `Map<String, dynamic>` | Metadata saved inside `onApprove`. |

### Management methods

Most methods accept both a standalone `id` and a full `url` (`/ _tutisella/files/<id>`).

| Method | Description |
|---|---|
| `get(idOrUrl)` | Returns the stored `UploadedFile` info. |
| `getAll()` | Returns a list of all files. |
| `exists(idOrUrl)` | Checks whether the file exists. |
| `getSize(idOrUrl)` | Returns the byte size of a single file. |
| `getTotalSize()` | Returns the total used space in bytes. |
| `getCount()` | Returns the number of stored files. |
| `openRead(idOrUrl)` | Opens the file content as a `Stream<List<int>>`. |
| `create(name:, bytes:, approval:)` | Saves a new file directly from within the server. |
| `remove(idOrUrl)` | Deletes the file from disk and records. |
| `removeWhere(condition)` | Deletes files matching the condition and returns the deleted count. |
| `removeAll()` | Deletes all uploaded files. |

For example, to clean up files older than 30 days:

```dart
final sinir = DateTime.now().subtract(Duration(days: 30));
await uploads.removeWhere((file) => file.createdAt.isBefore(sinir));
```

## 6. Common mistakes

**The file uploaded, but when I go to the image or URL I get `403`.**
`UploadApproval()` uses `access: .conditional` by default. If you want the file to be public to everyone, pass `access: .public`; if it should be restricted, define `onAccess` inside `FileUpload`.

**I selected a file with `pickFile()`, but it returned `null`.**
It could be one of these reasons:
- The user canceled the file dialog.
- The extension is outside `allowedExtensions` or inside `blockedExtensions`.
- The size exceeded the `maxFileSize` limit.
- `fileUpload` is not defined on the server, or `onAuthorize` / `onApprove` rejected it.

**I passed both `allowedExtensions` and `blockedExtensions` at the same time, and the picker didn't open.**
If all the extensions you allowed are also in the blocked list, there are no selectable types left and `pickFile()` immediately returns `null`.

**I put the `.uploads` directory inside `assets/`, and the server didn't start.**
For security reasons, the upload directory cannot conflict with the public `assets` folder. Use a separate directory name like `.uploads`.

## Summary

| Need | Use |
|---|---|
| Enable the upload system on the server | `Tutisella().init(pages, fileUpload: FileUpload(...))` |
| Control who can upload | `onAuthorize` |
| Inspect the file and choose the access type | `onApprove` and `UploadApproval` |
| Grant conditional download permission | `onAccess` |
| Pick and upload a file from the browser | `pickFile()` |
| Read a file only in the browser | `showFilePicker()`, `showImagePicker()` |
| Read or delete stored files | `get`, `openRead`, `remove`, `removeWhere` |