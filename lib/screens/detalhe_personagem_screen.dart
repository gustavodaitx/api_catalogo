import 'package:flutter/material.dart';
import '../models/personagem.dart';

class DetalhePersonagemScreen extends StatelessWidget {
  final Personagem personagem;

  const DetalhePersonagemScreen({
    super.key,
    required this.personagem,
  });

  static const Color primaryTeal = Color(0xFF005F60);
  static const Color backgroundGelo = Color(0xFFF4F8F8);
  static const Color textDarkNavy = Color(0xFF102A43);
  static const Color borderCard = Color(0xFFE0EAEA);
  static const Color imageBg = Color(0xFFF3F6F6);

  Widget _buildImage() {
    if (personagem.image.isEmpty) {
      return Container(
        height: 260,
        width: double.infinity,
        decoration: BoxDecoration(
          color: imageBg,
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: const Center(
          child: Icon(
            Icons.person,
            size: 80,
            color: Color(0xFF64748B),
          ),
        ),
      );
    }

    return Container(
      height: 260,
      width: double.infinity,
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: imageBg,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.0),
        child: Image.network(
          personagem.image,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Icon(
                Icons.broken_image,
                size: 80,
                color: Color(0xFF64748B),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAttributeRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: primaryTeal,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                color: textDarkNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundGelo,
      appBar: AppBar(
        backgroundColor: primaryTeal,
        foregroundColor: Colors.white,
        title: Text(
          personagem.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Imagem de corpo inteiro sem cortes
            _buildImage(),
            const SizedBox(height: 20),

            // 2. Nome do personagem em destaque
            Text(
              personagem.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textDarkNavy,
              ),
            ),
            const SizedBox(height: 20),

            // 3. Card com os 4 atributos e dividers sutis
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: borderCard),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                children: [
                  _buildAttributeRow('ID:', '#${personagem.id}'),
                  const Divider(color: borderCard, height: 24),
                  _buildAttributeRow('Raça:', personagem.race),
                  const Divider(color: borderCard, height: 24),
                  _buildAttributeRow('Gênero:', personagem.gender),
                  const Divider(color: borderCard, height: 24),
                  _buildAttributeRow('Ki:', personagem.ki),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
