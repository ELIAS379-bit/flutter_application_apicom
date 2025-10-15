class Pokemon {
  final String name;
  final String imageUrl;

  Pokemon({
    required this.name,
    required this.imageUrl,
  });
  factory Pokemon.fromJson(Map<String, dynamic> json) {
 
    final name = json['name'] as String;


    final sprites = json['sprites'] as Map<String, dynamic>;
    final imageUrl = sprites['front_default'] as String;

    return Pokemon(
      name: name,
      imageUrl: imageUrl,
    );
  }
}