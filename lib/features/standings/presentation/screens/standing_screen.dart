import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/features/standings/presentation/cubit/standing_cubit.dart';
import 'package:prode_app/features/standings/presentation/cubit/standing_state.dart';

class StandingsScreen extends StatelessWidget {
  const StandingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tabla de posiciones")),
      body: BlocBuilder<StandingsCubit, StandingsState>(
        builder: (context, state) {
          if (state is StandingsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is StandingsLoaded) {
            return ListView.builder(
              itemCount: state.standings.length,
              itemBuilder: (context, index) {
                final standing = state.standings[index];

                return ListTile(
                  leading: Text("#${index + 1}"),
                  title: Text(standing.userName),
                  subtitle: Text(
                    "Exactos: ${standing.exactScores} | Correctos: ${standing.correctResults}",
                  ),
                  trailing: Text(
                    "${standing.points} pts",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              },
            );
          }

          if (state is StandingsError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox();
        },
      ),
    );
  }
}
