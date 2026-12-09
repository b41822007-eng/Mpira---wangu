import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

class OfflineService {
  Future<String> getConnectionType() async {
    return 'WiFi';
  }

  Future<String> downloadForAppOnly({
    required String videoUrl,
    required String matchName,
    required bool allowMobileData,
    required Function(double) onProgress,
    required Function(String) onWarning,
  }) async {
    final dir = await getApplicationDocumentsDirectory();
    final savePath = '${dir.path}/$matchName.mp4';
    if (await File(savePath).exists()) return savePath;
    await Dio().download(videoUrl, savePath, onReceiveProgress: (received, total) {
      double mb = received / (1024 * 1024);
      if (mb > 10) throw Exception('Imepita 10MB');
      onProgress(mb);
    });
    return savePath;
  }

  Future<File> getVideoForPlayback(String matchName) async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$matchName.mp4');
  }

  Future<List<File>> getDownloadedVideos() async {
    final dir = await getApplicationDocumentsDirectory();
    return dir.listSync().whereType<File>().where((f) => f.path.endsWith('.mp4')).toList();
  }
}
