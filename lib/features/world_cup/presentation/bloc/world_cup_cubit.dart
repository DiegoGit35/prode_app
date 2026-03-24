import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/features/world_cup/domain/repositories/world_cup_repository.dart';
import 'package:prode_app/features/world_cup/presentation/bloc/world_cup_state.dart';

class WorldCupsCubit extends Cubit<WorldCupsState> {
  final WorldCupRepository repository;

  WorldCupsCubit(this.repository) : super(WorldCupsLoading());

  Future<void> loadWorldCups() async {
    try {
      final cups = await repository.getWorldCups();
      emit(WorldCupsLoaded(cups));
    } catch (e) {
      emit(WorldCupsError(e.toString()));
    }
  }
}
