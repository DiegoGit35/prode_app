class Match {
  final String id;
  final DateTime dateTime;
  final String homeTeam;
  final String awayTeam;
  final int? homeScore;
  final int? awayScore;

  Match({
    required this.id,
    required this.dateTime,
    required this.homeTeam,
    required this.awayTeam,
    this.homeScore,
    this.awayScore,
  });

  factory Match.fromJson(Map<String, dynamic> json) {
    return Match(
      id: json['id'],
      dateTime: DateTime.parse(json['dateTime']),
      homeTeam: json['homeTeam'],
      awayTeam: json['awayTeam'],
      homeScore: json['homeScore'],
      awayScore: json['awayScore'],
    );
  }
}
