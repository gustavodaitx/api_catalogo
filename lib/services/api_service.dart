import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/personagem.dart';

class ApiService {
  static const String _url = 'https://dragonball-api.com/api/characters?limit=10';

  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Personagem>> fetchPersonagens() async {
    try {
      final response = await _client.get(Uri.parse(_url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(
          utf8.decode(response.bodyBytes),
        ) as Map<String, dynamic>;

        final List<dynamic> items = data['items'] as List<dynamic>? ?? [];

        return items
            .map((item) => Personagem.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Erro ao carregar dados: Status ${response.statusCode}');
      }
    } catch (e) {
      if (e is Exception && e.toString().contains('Erro ao carregar dados: Status')) {
        rethrow;
      }
      throw Exception('Falha ao conectar com o servidor: $e');
    }
  }
}
