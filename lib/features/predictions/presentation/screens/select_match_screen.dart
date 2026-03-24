import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/features/matches/presentation/bloc/matches_cubit.dart';
import 'package:prode_app/features/matches/presentation/bloc/matches_state.dart';
import 'package:prode_app/features/predictions/presentation/screens/add_predictions.dart';

class SelectMatchScreen extends StatefulWidget {
  const SelectMatchScreen({super.key});

  @override
  State<SelectMatchScreen> createState() => _SelectMatchScreenState();
}

class _SelectMatchScreenState extends State<SelectMatchScreen> {
  @override
  void initState() {
    super.initState();
    context.read<MatchesCubit>().loadMatches('wc_2026');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Seleccione el partido")),
      body: BlocBuilder<MatchesCubit, MatchesState>(
        builder: (context, state) {
          if (state is MatchesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is MatchesLoaded) {
            final availableMatches = state.matches
                .where((m) => m.homeScore == null && m.awayScore == null)
                .toList();

            return ListView.builder(
              itemCount: availableMatches.length,
              itemBuilder: (context, i) {
                final match = availableMatches[i];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListTile(
                    title: Text("${match.homeTeam} vs ${match.awayTeam}"),
                    subtitle: Text(match.dateTime.toString()),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddPredictionScreen(match: match),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
