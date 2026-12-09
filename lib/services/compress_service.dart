class CompressService {
  Future<String> compressToUnder10MB(String inputPath, String outputPath) async {
    return outputPath;
  }
  bool isUnder10MB(int fileSizeInBytes) {
    double sizeInMB = fileSizeInBytes / (1024 * 1024);
    return sizeInMB < 10;
  }
}
