import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() => runApp(MpiraApp());

class MpiraApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mpira Wangu v2',
      theme: ThemeData(primarySwatch: Colors.green),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List matches = [];
  bool loading = true;
  String error = '';

  // WEKA TOKEN YAKO HAPA - kati ya alama hizi ' '
  final String apiToken = 'WEKA_TOKEN_YAKO_HAPA';

  @override
  void initState() {
    super.initState();
    fetchMatches();
  }

  Future<void> fetchMatches() async {
    try {
      final res = await http.get(
        Uri.parse('https://api.football-data.org/v4/matches'),
        headers: {'X-Auth-Token': apiToken},
      );
      if (res.statusCode == 200) {
        setState(() {
          matches = jsonDecode(res.body)['matches'];
          loading = false;
        });
      } else {
        setState(() {
          error = 'Kosa: ${res.statusCode} - Angalia Token';
          loading = false;
        });
      }
    } catch (e) {
      setState(() { error = 'Hakuna internet'; loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('⚽ Mpira Wangu')),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : error.isNotEmpty
              ? Center(child: Text(error))
              : matches.isEmpty
                  ? Center(child: Text('Hakuna mechi leo'))
                  : ListView.builder(
                      itemCount: matches.length,
                      itemBuilder: (c, i) {
                        final m = matches[i];
                        final home = m['homeTeam']['shortName'] ?? m['homeTeam']['name'];
                        final away = m['awayTeam']['shortName'] ?? m['awayTeam']['name'];
                        final score = m['score']['fullTime'];
                        final status = m['status'];
                        return Card(
                          margin: EdgeInsets.all(8),
                          child: ListTile(
                            title: Text('$home vs $away', style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text('${m['competition']['name']} • $status'),
                            trailing: Text(
                              score['home'] == null ? 'VS' : '${score['home']} - ${score['away']}',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                        );
                      },
                    ),
      floatingActionButton: FloatingActionButton(
        onPressed: () { setState(() { loading = true; }); fetchMatches(); },
        child: Icon(Icons.refresh),
      ),
    );
  }
}
