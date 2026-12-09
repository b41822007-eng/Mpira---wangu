import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mpira Wangu')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Mechi Kubwa Leo', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _card('Yanga vs Simba', 'Leo 16:00 • NBC Premier League'),
          _card('Arsenal vs Chelsea', 'Leo 18:30 • Premier League'),
          _card('Real Madrid vs Barcelona', 'Kesho 22:00 • La Liga'),
          const SizedBox(height: 20),
          ElevatedButton.icon(onPressed: () => Navigator.pushNamed(context, '/downloads'), icon: const Icon(Icons.download), label: const Text('Pakua Video')),
          const SizedBox(height: 8),
          ElevatedButton.icon(onPressed: () => Navigator.pushNamed(context, '/offline'), icon: const Icon(Icons.offline_pin), label: const Text('Maktaba ya Offline')),
        ],
      ),
    );
  }
  Widget _card(String title, String sub) {
    return Card(child: ListTile(leading: const Icon(Icons.sports_soccer), title: Text(title), subtitle: Text(sub), trailing: const Icon(Icons.play_circle_fill, color: Colors.green)));
  }
}
