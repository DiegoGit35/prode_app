import 'package:prode_app/features/matches/domain/entities/match.dart';

abstract class MatchRepository {
  Future<List<Match>> getMatches();

  Future<List<Match>> getMatchesByWorldCup(String worldCupId);
}
