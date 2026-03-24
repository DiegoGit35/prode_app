class Standing {
  final String userName;
  final int points;
  final int exactScores;
  final int correctResults;

  Standing({
    required this.userName,
    required this.points,
    required this.exactScores,
    required this.correctResults,
  });

  factory Standing.fromJson(Map<String, dynamic> json) {
    return Standing(
      userName: json['userName'],
      points: json['points'],
      exactScores: json['exactScores'],
      correctResults: json['correctResults'],
    );
  }
}
// class Standing {
//   final String userName;
//   final int points;

//   Standing({required this.userName, required this.points});

//   factory Standing.fromJson(Map<String, dynamic> json) {
//     return Standing(
//       userName: json['userName'] as String,
//       points: json['points'] as int,
//     );
//   }
// }
