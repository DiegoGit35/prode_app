import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/features/matches/domain/repositories/match_repository.dart';
import 'package:prode_app/features/matches/presentation/bloc/matches_state.dart';

class MatchesCubit extends Cubit<MatchesState> {
  final MatchRepository repository;

  MatchesCubit(this.repository) : super(MatchesInitial());

  Future<void> loadMatches(String worldCupId) async {
    emit(MatchesLoading());

    try {
      final matches = await repository.getMatchesByWorldCup(worldCupId);
      emit(MatchesLoaded(matches));
    } catch (e) {
      emit(MatchesError(e.toString()));
    }
  }
}
