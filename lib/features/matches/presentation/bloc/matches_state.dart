import 'package:prode_app/features/matches/domain/entities/match.dart';

abstract class MatchesState {}

class MatchesInitial extends MatchesState {}

class MatchesLoading extends MatchesState {}

class MatchesLoaded extends MatchesState {
  final List<Match> matches;

  MatchesLoaded(this.matches);
}

class MatchesError extends MatchesState {
  final String message;

  MatchesError(this.message);
}
