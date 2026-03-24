import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/prediction_repository.dart';
import 'predictions_state.dart';

class PredictionsCubit extends Cubit<PredictionsState> {
  final PredictionRepository repository;

  PredictionsCubit(this.repository) : super(PredictionsInitial());

  Future<void> loadPredictions() async {
    emit(PredictionsLoading());

    try {
      final predictions = await repository.getPredictions();
      emit(PredictionsLoaded(predictions));
    } catch (e) {
      emit(PredictionsError(e.toString()));
    }
  }

  Future<void> addPrediction(
    String matchId,
    int homeScore,
    int awayScore,
  ) async {
    try {
      await repository.addPrediction(matchId, homeScore, awayScore);

      await loadPredictions();
    } catch (e) {
      emit(PredictionsError("Failed to save prediction"));
    }
  }
}
