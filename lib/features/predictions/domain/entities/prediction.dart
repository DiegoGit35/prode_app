class Prediction {
  final int id;
  final String matchId;
  final String userName;
  final int homeScore;
  final int awayScore;

  Prediction({
    required this.id,
    required this.matchId,
    required this.userName,
    required this.homeScore,
    required this.awayScore,
  });

  factory Prediction.fromJson(Map<String, dynamic> json) {
    return Prediction(
      id: json['id'],
      matchId: json['matchId'] ?? json['match_id'],
      userName: json['userName'] ?? json['user_name'],
      homeScore: json['homeScore'] ?? json['home_score'],
      awayScore: json['awayScore'] ?? json['away_score'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "matchId": matchId,
      "userName": userName,
      "homeScore": homeScore,
      "awayScore": awayScore,
    };
  }
}
