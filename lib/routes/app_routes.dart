import 'package:flutter/material.dart';
import 'package:prode_app/features/matches/presentation/screens/matches_screen.dart';
import 'package:prode_app/features/predictions/presentation/screens/predictions_screen.dart';
import 'package:prode_app/features/standings/presentation/screens/standing_screen.dart';
import 'package:prode_app/shared/home_screen.dart';

class AppRoutes {
  static const home = "/";
  static const matches = "/matches";
  static const predictions = "/predictions";
  static const standings = "/standings";

  static Map<String, WidgetBuilder> routes = {
    home: (context) => const HomeScreen(),
    matches: (context) => const MatchesScreen(),
    predictions: (context) => const PredictionsScreen(),
    standings: (context) => const StandingsScreen(),
  };
}
