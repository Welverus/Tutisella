class Assets {
  static String get(String path) {
    return "/assets/${path.split("/").map(Uri.encodeComponent).join("/")}";
  }
}
