import 'package:flutter/material.dart';
import '../services/offline_service.dart';

class DownloadScreen extends StatefulWidget {
  const DownloadScreen({super.key});
  @override
  State<DownloadScreen> createState() => _DownloadScreenState();
}
class _DownloadScreenState extends State<DownloadScreen> {
  double progress = 0;
  String status = 'Tayari Kupakua';
  bool allowMobile = false;
  final svc = OfflineService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pakua Video')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          SwitchListTile(title: const Text('Ruhusu Mobile Data'), value: allowMobile, onChanged: (v) => setState(() => allowMobile = v)),
          const SizedBox(height: 20),
          LinearProgressIndicator(value: progress / 10),
          Text('${progress.toStringAsFixed(1)} MB / 10 MB'),
          Text(status),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: () async {
            setState(() { status = 'Inapakua...'; });
            try {
              await svc.downloadForAppOnly(videoUrl: 'https://example.com/video.mp4', matchName: 'yanga_simba', allowMobileData: allowMobile, onProgress: (mb) => setState(() => progress = mb), onWarning: (w) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(w))));
              setState(() { status = 'Imepakuliwa!'; });
            } catch (e) { setState(() { status = e.toString(); }); }
          }, child: const Text('Pakua Sasa (7MB)')),
        ]),
      ),
    );
  }
}
