import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:prode_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:prode_app/features/predictions/presentation/screens/predictions_screen.dart';
import 'package:prode_app/features/standings/presentation/screens/standing_screen.dart';
import '../features/matches/presentation/screens/matches_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  final screens = const [
    MatchesScreen(),
    PredictionsScreen(),
    StandingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        titleSpacing: 0,
        title: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            if (state is AuthAuthenticated) {
              return Row(
                children: [
                  const SizedBox(width: 8),

                  const Icon(Icons.sports_soccer, size: 28),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Prode",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Bienvenido ${state.userName}",
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),

                  CircleAvatar(
                    radius: 16,
                    child: Text(
                      state.userName[0].toUpperCase(),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),

                  IconButton(
                    icon: const Icon(Icons.logout),
                    onPressed: () {
                      context.read<AuthCubit>().logout();
                    },
                  ),
                ],
              );
            }

            return const Row(
              children: [
                Icon(Icons.sports_soccer),
                SizedBox(width: 10),
                Text("Prode"),
              ],
            );
          },
        ),
      ),
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (newIndex) {
          setState(() {
            index = newIndex;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_soccer),
            label: "Partidos",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.psychology),
            label: "Predicciones",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: "Tabla de posiciones",
          ),
        ],
      ),
    );
  }
}
