class PokeEntity {
  final String name;
  final String url;

  PokeEntity({required this.name, required this.url});

  factory PokeEntity.fromJson(Map<String, dynamic> json) {
    return PokeEntity(
      name: json['name'],
      url: json['url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'url': url,
    };
  }
}