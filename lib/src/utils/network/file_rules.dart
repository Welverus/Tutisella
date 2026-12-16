class FileRules {
  static const String uploadPath = "/_tutisella/upload";
  static const String filePath = "/_tutisella/files/";
  static const List<String> defaultBlocked = [
    "apk",
    "xapk",
    "apks",
    "aab",
    "exe",
    "msi",
    "msix",
    "bat",
    "cmd",
    "com",
    "scr",
    "ps1",
    "vbs",
    "sh",
    "app",
    "dmg",
    "deb",
    "rpm",
    "dll",
    "so",
    "dylib",
    "jar",
  ];
  static Set<String> normalize(List<String> extensions) {
    return extensions.map((value) {
      return value.trim().toLowerCase().replaceFirst(".", "");
    }).toSet();
  }

  static bool validExtensions(Set<String> extensions) {
    return extensions.every(
      (value) => RegExp(r"^[a-z0-9][a-z0-9_+-]{0,19}$").hasMatch(value),
    );
  }

  static bool validName(String name) {
    return name.isNotEmpty &&
        name.length <= 200 &&
        name == name.trim() &&
        name != "." &&
        !name.endsWith(".") &&
        !RegExp(r"[\x00-\x1f\x7f/\\]").hasMatch(name);
  }

  static String extension(String name) {
    final index = name.lastIndexOf(".");
    if (index < 0) return "";
    return name.substring(index + 1).toLowerCase();
  }

  static bool accepts(String name, Set<String> allowed, Set<String> blocked) {
    if (!validName(name)) return false;
    final ext = extension(name);
    if (blocked.contains(ext)) return false;
    return allowed.isEmpty || allowed.contains(ext);
  }
}
