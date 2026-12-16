Future<String?> getTutisellaAsset(String file) async {
  return "/_tutisella/assets/${file.split("/").map(Uri.encodeComponent).join("/")}";
}
