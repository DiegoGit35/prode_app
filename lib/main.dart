import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/core/api/api_client.dart';
import 'package:prode_app/features/auth/domain/repository/auth_repository.dart';
import 'package:prode_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:prode_app/features/matches/data/match_remote_datasource.dart';
import 'package:prode_app/features/matches/data/match_repository_impl.dart';
import 'package:prode_app/features/matches/domain/repositories/match_repository.dart';
import 'package:prode_app/features/matches/presentation/bloc/matches_cubit.dart';
import 'package:prode_app/features/predictions/data/datasources/predictions_datasources.dart';
import 'package:prode_app/features/predictions/data/repositories/prediction_respository_impl.dart';
import 'package:prode_app/features/predictions/domain/repositories/prediction_repository.dart';
import 'package:prode_app/features/predictions/presentation/bloc/predictions_cubit.dart';
import 'package:prode_app/features/standings/data/datasources/standing_datasource.dart';
import 'package:prode_app/features/standings/data/repositories/standing_repository_impl.dart';
import 'package:prode_app/features/standings/domain/repository/standing_repository.dart';
import 'package:prode_app/features/standings/presentation/cubit/standing_cubit.dart';
import 'package:prode_app/features/world_cup/data/repositories/world_cup_repository_imp.dart';
import 'package:prode_app/features/world_cup/domain/repositories/world_cup_repository.dart';
import 'package:prode_app/features/world_cup/presentation/bloc/world_cup_cubit.dart';
import 'package:prode_app/shared/app_screen.dart';

void main() {
  const baseUrl = "http://localhost:8080";

  final api = ApiClient(baseUrl);
  final authRepository = AuthRepository(api);

  final matchDatasource = MatchRemoteDatasource(api);
  final MatchRepository matchRepository = MatchRepositoryImpl(matchDatasource);

  final worldCupRepository = WorldCupRepositoryImpl(baseUrl: baseUrl);

  final predictionDatasource = PredictionRemoteDatasource(api);
  final predictionRepository = PredictionRepositoryImpl(predictionDatasource);

  final standingDatasource = StandingRemoteDatasource(api);
  final standingRepository = StandingRepositoryImpl(standingDatasource);

  runApp(
    MyApp(
      authRepository: authRepository,
      matchRepository: matchRepository,
      worldCupRepository: worldCupRepository,
      predictionRepository: predictionRepository,
      standingRepository: standingRepository,
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  final MatchRepository matchRepository;
  final WorldCupRepository worldCupRepository;
  final PredictionRepository predictionRepository;
  final StandingRepository standingRepository;

  const MyApp({
    super.key,
    required this.authRepository,
    required this.matchRepository,
    required this.worldCupRepository,
    required this.predictionRepository,
    required this.standingRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => WorldCupsCubit(worldCupRepository)..loadWorldCups(),
        ),
        BlocProvider(create: (_) => MatchesCubit(matchRepository)),
        BlocProvider(
          create: (_) =>
              PredictionsCubit(predictionRepository)..loadPredictions(),
        ),
        BlocProvider(
          create: (_) => StandingsCubit(standingRepository)..loadStandings(),
        ),
        BlocProvider(create: (_) => AuthCubit(authRepository)..checkSession()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Prode App',
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,

          primaryColor: const Color(0xFF74ACDF),

          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF74ACDF),
            primary: const Color(0xFF74ACDF),
            secondary: const Color(0xFFF6B40E),
          ),

          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF74ACDF),
            foregroundColor: Colors.white,
            elevation: 2,
          ),

          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            selectedItemColor: Color(0xFF74ACDF),
            unselectedItemColor: Colors.grey,
          ),

          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF74ACDF),
              foregroundColor: Colors.white,
            ),
          ),
        ),
        home: const AppScreen(),
      ),
    );
  }
}
