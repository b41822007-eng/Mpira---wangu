import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:encrypt/encrypt.dart' as encrypt;

class OfflineService {
  final _key = encrypt.Key.fromUtf8('mpira-wangu-1234567890123456');
  final _iv = encrypt.IV.fromLength(16);

  Future<String> getConnectionType() async {
    final result = await Connectivity().checkConnectivity();
    if (result == ConnectivityResult.wifi) return 'WiFi';
    if (result == ConnectivityResult.mobile) return 'Mobile Data';
    return 'Hakuna Mtandao';
  }

  Future<String> downloadForAppOnly({
    required String videoUrl,
    required String matchName,
    required bool allowMobileData,
    required Function(double) onProgress,
    required Function(String) onWarning,
  }) async {
    String connection = await getConnectionType();
    if (connection == 'Hakuna Mtandao') {
      throw Exception('Huna mtandao. Washa WiFi au Data');
    }
    if (connection == 'Mobile Data' && !allowMobileData) {
      throw Exception('Uko kwenye Mobile Data. Washa Ruhusu Mobile Data kwanza');
    }
    if (connection == 'Mobile Data' && allowMobileData) {
      onWarning('Uko kwenye Mobile Data. Video hii ni 7MB tu. Unaendelea?');
    }

    final dir = await getApplicationDocumentsDirectory();
    final savePath = '${dir.path}/$matchName.dat';
    if (await File(savePath).exists()) return savePath;

    final response = await Dio().get(
      videoUrl,
      options: Options(responseType: ResponseType.bytes),
      onReceiveProgress: (received, total) {
        double mb = received / (1024 * 1024);
        if (mb > 10) throw Exception('Imepita 10MB, imesimamishwa');
        onProgress(mb);
      },
    );

    final encrypter = encrypt.Encrypter(encrypt.AES(_key));
    final encrypted = encrypter.encryptBytes(response.data, iv: _iv);
    await File(savePath).writeAsBytes(encrypted.bytes);
    return savePath;
  }

  Future<File> getVideoForPlayback(String matchName) async {
    final dir = await getApplicationDocumentsDirectory();
    final encFile = File('${dir.path}/$matchName.dat');
    final encBytes = await encFile.readAsBytes();
    final encrypter = encrypt.Encrypter(encrypt.AES(_key));
    final decrypted = encrypter.decryptBytes(encrypt.Encrypted(encBytes), iv: _iv);
    final temp = File('${dir.path}/temp_play.mp4');
    await temp.writeAsBytes(decrypted);
    return temp;
  }

  Future<List<File>> getDownloadedVideos() async {
    final dir = await getApplicationDocumentsDirectory();
    return dir.listSync().whereType<File>().where((f) => f.path.endsWith('.dat')).toList();
  }
}
