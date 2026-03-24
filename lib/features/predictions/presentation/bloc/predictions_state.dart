import 'package:prode_app/features/predictions/domain/entities/prediction.dart';

abstract class PredictionsState {}

class PredictionsInitial extends PredictionsState {}

class PredictionsLoading extends PredictionsState {}

class PredictionsLoaded extends PredictionsState {
  final List<Prediction> predictions;

  PredictionsLoaded(this.predictions);
}

class PredictionsError extends PredictionsState {
  final String message;

  PredictionsError(this.message);
}
