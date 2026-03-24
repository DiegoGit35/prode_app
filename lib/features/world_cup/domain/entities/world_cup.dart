class WorldCup {
  final String id;
  final String name;
  final int year;
  final String hostCountry;

  WorldCup({
    required this.id,
    required this.name,
    required this.year,
    required this.hostCountry,
  });

  factory WorldCup.fromJson(Map<String, dynamic> json) {
    return WorldCup(
      id: json['id'],
      name: json['name'],
      year: json['year'],
      hostCountry: json['hostCountry'],
    );
  }
}
