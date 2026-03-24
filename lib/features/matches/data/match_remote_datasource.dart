import 'package:prode_app/core/api/api_client.dart';
import 'package:prode_app/features/matches/domain/entities/match.dart';

class MatchRemoteDatasource {
  final ApiClient api;

  MatchRemoteDatasource(this.api);

  Future<List<Match>> getMatchesByWorldCup(String worldCupId) async {
    final data = await api.get('/worldcups/$worldCupId/matches');

    return data.map<Match>((json) => Match.fromJson(json)).toList();
  }

  Future<List<Match>> getMatches() async {
    final data = await api.get('/matches');

    return data.map<Match>((json) => Match.fromJson(json)).toList();
  }
}
