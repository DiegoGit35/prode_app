import 'package:prode_app/core/api/api_client.dart';
import 'package:prode_app/features/predictions/domain/entities/prediction.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PredictionRemoteDatasource {
  final ApiClient api;

  PredictionRemoteDatasource(this.api);

  Future<List<Prediction>> getPredictions() async {
    final response = await api.get("/predictions");

    final List data = response;

    return data.map((json) => Prediction.fromJson(json)).toList();
  }

  Future<void> addPrediction(
    String matchId,
    int homeScore,
    int awayScore,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final userName = prefs.getString("userName");

    await api.post("/predictions", {
      "matchId": matchId,
      "userName": userName,
      "homeScore": homeScore,
      "awayScore": awayScore,
    });
  }
}
