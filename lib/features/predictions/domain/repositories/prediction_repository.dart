import 'package:prode_app/features/predictions/domain/entities/prediction.dart';

abstract class PredictionRepository {
  Future<List<Prediction>> getPredictions();

  Future<void> addPrediction(
    String matchId,
    int homeScore,
    int awayScore,
  ) async {}
}
