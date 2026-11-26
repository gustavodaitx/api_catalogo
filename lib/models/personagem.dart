class Personagem {
  final int id;
  final String name;
  final String ki;
  final String race;
  final String gender;
  final String image;

  const Personagem({
    required this.id,
    required this.name,
    required this.ki,
    required this.race,
    required this.gender,
    required this.image,
  });

  factory Personagem.fromJson(Map<String, dynamic> json) {
    return Personagem(
      id: json['id'] is int
          ? json['id'] as int
          : (int.tryParse(json['id']?.toString() ?? '') ?? 0),
      name: (json['name'] != null && json['name'].toString().trim().isNotEmpty)
          ? json['name'].toString().trim()
          : 'Não informado',
      ki: (json['ki'] != null && json['ki'].toString().trim().isNotEmpty)
          ? json['ki'].toString().trim()
          : 'Não informado',
      race: (json['race'] != null && json['race'].toString().trim().isNotEmpty)
          ? json['race'].toString().trim()
          : 'Não informado',
      gender: (json['gender'] != null && json['gender'].toString().trim().isNotEmpty)
          ? json['gender'].toString().trim()
          : 'Não informado',
      image: (json['image'] != null && json['image'].toString().trim().isNotEmpty)
          ? json['image'].toString().trim()
          : '',
    );
  }
}
