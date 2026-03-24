import 'package:prode_app/features/world_cup/domain/entities/world_cup.dart';

abstract class WorldCupRepository {
  Future<List<WorldCup>> getWorldCups();
}
