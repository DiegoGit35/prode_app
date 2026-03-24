import 'package:prode_app/features/standings/data/models/standing.dart';

abstract class StandingRepository {
  Future<List<Standing>> getStandings();
}
