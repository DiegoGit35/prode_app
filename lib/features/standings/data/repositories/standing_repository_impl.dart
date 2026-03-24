import 'package:prode_app/features/standings/data/datasources/standing_datasource.dart';
import 'package:prode_app/features/standings/domain/repository/standing_repository.dart';

import '../models/standing.dart';

class StandingRepositoryImpl implements StandingRepository {
  final StandingRemoteDatasource datasource;

  StandingRepositoryImpl(this.datasource);

  @override
  Future<List<Standing>> getStandings() {
    return datasource.getStandings();
  }
}
