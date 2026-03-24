import 'package:prode_app/core/api/api_client.dart';

import '../models/standing.dart';

class StandingRemoteDatasource {
  final ApiClient api;

  StandingRemoteDatasource(this.api);

  Future<List<Standing>> getStandings() async {
    final List data = await api.get("/standings");

    return data.map((json) => Standing.fromJson(json)).toList();
  }
}
