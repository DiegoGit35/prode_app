import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:prode_app/features/world_cup/domain/entities/world_cup.dart';

import '../../domain/repositories/world_cup_repository.dart';

class WorldCupRepositoryImpl implements WorldCupRepository {
  final String baseUrl;

  WorldCupRepositoryImpl({required this.baseUrl});

  @override
  Future<List<WorldCup>> getWorldCups() async {
    final response = await http.get(Uri.parse('$baseUrl/worldcups'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load world cups');
    }

    final List data = jsonDecode(response.body);

    return data.map((json) => WorldCup.fromJson(json)).toList();
  }
}
