import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String apiKey = 'WEKA_API_KEY_YAKO_HAPA';
  static const String baseUrl = 'https://v3.football.api-sports.io';

  Future<List<dynamic>> getTodayFixtures() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/fixtures?date=2026-12-10&timezone=Africa/Dar_es_Salaam'),
        headers: {
          'x-rapidapi-key': apiKey,
          'x-rapidapi-host': 'v3.football.api-sports.io',
        },
      );
      if (response.statusCode == 200) {
        return json.decode(response.body)['response'];
      }
    } catch (e) {
      print('Kosa: $e');
    }
    return [
      {
        'teams': {
          'home': {'name': 'Simba SC'},
          'away': {'name': 'Yanga SC'}
        },
        'fixture': {'status': {'long': 'Sio kuanza'}},
      },
      {
        'teams': {
          'home': {'name': 'Real Madrid'},
          'away': {'name': 'Arsenal'}
        },
        'fixture': {'status': {'long': 'Live'}},
      },
    ];
  }
}
