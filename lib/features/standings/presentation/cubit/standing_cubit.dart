import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/features/standings/domain/repository/standing_repository.dart';
import 'package:prode_app/features/standings/presentation/cubit/standing_state.dart';

class StandingsCubit extends Cubit<StandingsState> {
  final StandingRepository repository;

  StandingsCubit(this.repository) : super(StandingsInitial());

  Future<void> loadStandings() async {
    emit(StandingsLoading());

    try {
      final standings = await repository.getStandings();
      emit(StandingsLoaded(standings));
    } catch (e) {
      emit(StandingsError(e.toString()));
    }
  }
}
