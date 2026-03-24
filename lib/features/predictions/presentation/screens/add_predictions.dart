import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/features/matches/presentation/bloc/matches_cubit.dart';
import 'package:prode_app/features/predictions/presentation/bloc/predictions_cubit.dart';
import 'package:prode_app/features/matches/domain/entities/match.dart';

class AddPredictionScreen extends StatefulWidget {
  final Match match;

  const AddPredictionScreen({super.key, required this.match});

  @override
  State<AddPredictionScreen> createState() => _AddPredictionScreenState();
}

class _AddPredictionScreenState extends State<AddPredictionScreen> {
  String? selectedMatchId;
  final homeController = TextEditingController();
  final awayController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final matchesState = context.watch<MatchesCubit>().state;

    return Scaffold(
      appBar: AppBar(title: const Text("Añadir Predicción")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// PARTIDO SELECCIONADO
            Text(
              "${widget.match.homeTeam} vs ${widget.match.awayTeam}",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            /// INPUT GOLES
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _scoreInput(homeController),

                const SizedBox(width: 12),

                const Text(
                  "-",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(width: 12),

                _scoreInput(awayController),
              ],
            ),

            const SizedBox(height: 40),

            /// BOTON GUARDAR
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final home = int.parse(homeController.text);
                  final away = int.parse(awayController.text);

                  context.read<PredictionsCubit>().addPrediction(
                    widget.match.id,
                    home,
                    away,
                  );

                  Navigator.pop(context);
                },
                child: const Text("Guargar predicción"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _scoreInput(TextEditingController controller) {
    return SizedBox(
      width: 70,
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFF74ACDF),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }
}
