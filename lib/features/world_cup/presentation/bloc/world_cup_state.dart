import 'package:prode_app/features/world_cup/domain/entities/world_cup.dart';

abstract class WorldCupsState {}

class WorldCupsLoading extends WorldCupsState {}

class WorldCupsLoaded extends WorldCupsState {
  final List<WorldCup> worldCups;

  WorldCupsLoaded(this.worldCups);
}

class WorldCupsError extends WorldCupsState {
  final String message;

  WorldCupsError(this.message);
}
