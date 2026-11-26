import 'package:flutter/material.dart';
import '../models/personagem.dart';
import '../services/api_service.dart';
import 'detalhe_personagem_screen.dart';

class ListaPersonagensScreen extends StatefulWidget {
  const ListaPersonagensScreen({super.key});

  @override
  State<ListaPersonagensScreen> createState() => _ListaPersonagensScreenState();
}

class _ListaPersonagensScreenState extends State<ListaPersonagensScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Personagem>> _futurePersonagens;

  static const Color primaryTeal = Color(0xFF005F60);
  static const Color backgroundGelo = Color(0xFFF4F8F8);
  static const Color textDarkNavy = Color(0xFF102A43);
  static const Color borderCard = Color(0xFFE0EAEA);
  static const Color imageBg = Color(0xFFF3F6F6);

  @override
  void initState() {
    super.initState();
    _futurePersonagens = _apiService.fetchPersonagens();
  }

  void _carregarPersonagens() {
    setState(() {
      _futurePersonagens = _apiService.fetchPersonagens();
    });
  }

  Widget _buildThumbnail(String imageUrl) {
    if (imageUrl.isEmpty) {
      return Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: imageBg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Icon(
          Icons.person,
          size: 32,
          color: Color(0xFF64748B),
        ),
      );
    }

    return Container(
      width: 60,
      height: 60,
      padding: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        color: imageBg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: Image.network(
          imageUrl,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Icon(
                Icons.broken_image,
                size: 28,
                color: Color(0xFF64748B),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundGelo,
      appBar: AppBar(
        backgroundColor: primaryTeal,
        title: const Text(
          'ExploraAPI',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: 'Atualizar',
            onPressed: _carregarPersonagens,
          ),
        ],
      ),
      body: FutureBuilder<List<Personagem>>(
        future: _futurePersonagens,
        builder: (context, snapshot) {
          // 1. Estado Carregando
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEBF6F6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          color: Color(0xFF14B8A6),
                        ),
                      ),
                      SizedBox(width: 14),
                      Text(
                        'Carregando',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: textDarkNavy,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          // 2. Estado Erro
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDECEC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        color: Color(0xFFDC2626),
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      const Flexible(
                        child: Text(
                          'Falha ao carregar',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: textDarkNavy,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryTeal,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: _carregarPersonagens,
                        child: const Text('Tentar novamente'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          // 3. Estado Lista Vazia
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F3F5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.inventory_2_outlined,
                        color: Color(0xFF64748B),
                        size: 28,
                      ),
                      SizedBox(width: 14),
                      Text(
                        'Nenhum item encontrado',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: textDarkNavy,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          // 4. Estado Sucesso
          final personagens = snapshot.data!;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
                child: Text(
                  'Catálogo de personagens',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textDarkNavy,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: personagens.length,
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                  itemBuilder: (context, index) {
                    final personagem = personagens[index];
                    return Card(
                      color: Colors.white,
                      elevation: 1,
                      margin: const EdgeInsets.symmetric(vertical: 5.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        side: const BorderSide(color: borderCard),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 6.0,
                        ),
                        leading: _buildThumbnail(personagem.image),
                        title: Text(
                          personagem.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: textDarkNavy,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text(
                            'Raça: ${personagem.race}',
                            style: const TextStyle(
                              color: Color(0xFF486581),
                              fontSize: 14,
                            ),
                          ),
                        ),
                        trailing: const Icon(
                          Icons.chevron_right,
                          color: primaryTeal,
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetalhePersonagemScreen(personagem: personagem),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
