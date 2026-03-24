import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/features/matches/presentation/bloc/matches_cubit.dart';
import 'package:prode_app/features/matches/presentation/bloc/matches_state.dart';
import 'package:prode_app/features/predictions/presentation/bloc/predictions_cubit.dart';
import 'package:prode_app/features/predictions/presentation/bloc/predictions_state.dart';
import 'package:prode_app/features/predictions/presentation/screens/select_match_screen.dart';
import 'package:prode_app/features/matches/domain/entities/match.dart';

class PredictionsScreen extends StatelessWidget {
  const PredictionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final matchesState = context.watch<MatchesCubit>().state;
    return Scaffold(
      appBar: AppBar(title: const Text("Predicciones")),
      body: BlocBuilder<PredictionsCubit, PredictionsState>(
        builder: (context, state) {
          if (state is PredictionsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PredictionsLoaded) {
            if (state.predictions.isEmpty) {
              return const Center(child: Text("No hay predicciones aún"));
            }

            return ListView.builder(
              itemCount: state.predictions.length,
              itemBuilder: (context, index) {
                final prediction = state.predictions[index];
                Match? match;

                if (matchesState is MatchesLoaded) {
                  try {
                    // for (var m in matchesState.matches) {
                    //   print("Match id: ${m.id}");
                    // }
                    match = matchesState.matches.firstWhere(
                      (m) => m.id == prediction.matchId,
                    );
                  } catch (_) {
                    match = null;
                  }
                }

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 12,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            /// HOME SCORE
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [_scoreBox(prediction.homeScore)],
                              ),
                            ),

                            const SizedBox(width: 12),

                            const Text(
                              "-",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(width: 12),

                            /// AWAY SCORE
                            Expanded(
                              child: Row(
                                children: [_scoreBox(prediction.awayScore)],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Text(
                          match != null
                              ? "${match.homeTeam} vs ${match.awayTeam} • ${match.dateTime}"
                              : "Partido: ${prediction.matchId}",
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          if (state is PredictionsError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox();
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SelectMatchScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

Widget _scoreBox(int score) {
  return Container(
    width: 40,
    height: 40,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: const Color(0xFF74ACDF), // celeste Argentina
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      score.toString(),
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
    ),
  );
}
