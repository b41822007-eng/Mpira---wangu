import 'package:flutter/material.dart';
class OfflineLibraryScreen extends StatelessWidget {
  const OfflineLibraryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Maktaba ya Offline')),
      body: ListView(children: const [
        ListTile(leading: Icon(Icons.video_library), title: Text('Yanga vs Simba - 7MB'), subtitle: Text('Imehifadhiwa • Itachezwa hapa tu'), trailing: Icon(Icons.play_arrow)),
        ListTile(leading: Icon(Icons.video_library), title: Text('Arsenal vs Chelsea - 8MB'), subtitle: Text('Imehifadhiwa • Itachezwa hapa tu'), trailing: Icon(Icons.play_arrow)),
      ]),
    );
  }
}
