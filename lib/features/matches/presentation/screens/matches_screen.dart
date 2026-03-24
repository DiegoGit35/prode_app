import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/features/matches/presentation/bloc/matches_cubit.dart';
import 'package:prode_app/features/matches/presentation/bloc/matches_state.dart';
import 'package:prode_app/features/world_cup/presentation/bloc/world_cup_cubit.dart';
import 'package:prode_app/features/world_cup/presentation/bloc/world_cup_state.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  String? selectedWorldCup;

  @override
  void initState() {
    super.initState();
    context.read<WorldCupsCubit>().loadWorldCups();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Partidos')),
      body: Column(
        children: [
          BlocBuilder<WorldCupsCubit, WorldCupsState>(
            builder: (context, state) {
              if (state is WorldCupsLoaded) {
                final cups = state.worldCups;

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.emoji_events,
                          color: Color(0xFF74ACDF),
                          size: 28,
                        ),

                        const SizedBox(width: 12),

                        const Text(
                          "Mundial de fútbol",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        const Spacer(),

                        DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: selectedWorldCup,
                            hint: const Text("Seleccione"),
                            items: cups.map((cup) {
                              return DropdownMenuItem(
                                value: cup.id,
                                child: Text("${cup.name} ${cup.year}"),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedWorldCup = value;
                              });

                              if (value != null) {
                                context.read<MatchesCubit>().loadMatches(value);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              if (state is WorldCupsLoading) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              return const SizedBox();
            },
          ),

          /// LISTA DE MATCHES
          Expanded(
            child: BlocBuilder<MatchesCubit, MatchesState>(
              builder: (context, state) {
                if (state is MatchesLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is MatchesLoaded) {
                  final matches = state.matches;

                  return ListView.builder(
                    itemCount: matches.length,
                    itemBuilder: (_, i) {
                      final match = matches[i];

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
                              /// EQUIPOS Y RESULTADO
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  /// LOCAL
                                  Expanded(
                                    child: Text(
                                      match.homeTeam,
                                      textAlign: TextAlign.right,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  /// SCORE
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF74ACDF),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      "${match.homeScore ?? "-"} - ${match.awayScore ?? "-"}",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  /// VISITANTE
                                  Expanded(
                                    child: Text(
                                      match.awayTeam,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              /// FECHA
                              Text(
                                match.dateTime.toString(),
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

                if (state is MatchesError) {
                  return Center(child: Text(state.message));
                }

                return const Center(child: Text("Select a World Cup"));
              },
            ),
          ),
        ],
      ),
    );
  }
}
