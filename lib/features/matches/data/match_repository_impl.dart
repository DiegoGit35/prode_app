import 'package:prode_app/features/matches/data/match_remote_datasource.dart';
import 'package:prode_app/features/matches/domain/repositories/match_repository.dart';
import 'package:prode_app/features/matches/domain/entities/match.dart';

class MatchRepositoryImpl implements MatchRepository {
  final MatchRemoteDatasource remote;

  MatchRepositoryImpl(this.remote);

  @override
  Future<List<Match>> getMatchesByWorldCup(String worldCupId) {
    return remote.getMatchesByWorldCup(worldCupId);
  }

  @override
  Future<List<Match>> getMatches() {
    return remote.getMatches();
  }
}
