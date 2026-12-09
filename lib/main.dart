import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/download_screen.dart';
import 'screens/offline_library_screen.dart';

void main() {
  runApp(MpiraWanguApp());
}

class MpiraWanguApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mpira Wangu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _index = 0;
  final List<Widget> _pages = [
    HomeScreen(),
    DownloadScreen(),
    OfflineLibraryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Nyumbani'),
          BottomNavigationBarItem(icon: Icon(Icons.download), label: 'Pakua'),
          BottomNavigationBarItem(icon: Icon(Icons.offline_bolt), label: 'Offline'),
        ],
      ),
    );
  }
}
