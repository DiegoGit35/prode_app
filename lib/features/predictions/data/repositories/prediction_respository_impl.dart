import 'package:prode_app/features/predictions/data/datasources/predictions_datasources.dart';
import 'package:prode_app/features/predictions/domain/entities/prediction.dart';

import '../../domain/repositories/prediction_repository.dart';

class PredictionRepositoryImpl implements PredictionRepository {
  final PredictionRemoteDatasource datasource;

  PredictionRepositoryImpl(this.datasource);

  @override
  Future<List<Prediction>> getPredictions() {
    return datasource.getPredictions();
  }

  @override
  Future<void> addPrediction(
    String matchId,
    int homeScore,
    int awayScore,
  ) async {
    await datasource.addPrediction(matchId, homeScore, awayScore);
  }
}
