import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart';

class CompressService {
  Future<String> compressToUnder10MB(String inputPath, String outputPath) async {
    String command = '-i $inputPath '
        '-s 256x144 '
        '-r 15 '
        '-b:v 300k '
        '-b:a 32k '
        '-c:v libx265 '
        '-c:a aac '
        '-vf "unsharp=5:5:1.0:5:5:0.0,eq=contrast=1.15:brightness=0.05:saturation=1.2,hqdn3d" '
        '-preset veryfast '
        '$outputPath';
    await FFmpegKit.execute(command);
    return outputPath;
  }

  bool isUnder10MB(int fileSizeInBytes) {
    double sizeInMB = fileSizeInBytes / (1024 * 1024);
    return sizeInMB < 10;
  }
}
