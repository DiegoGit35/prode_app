import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:prode_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:prode_app/features/auth/presentation/screens/login_screen.dart';
import 'package:prode_app/shared/home_screen.dart';

class AppScreen extends StatelessWidget {
  const AppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state is AuthAuthenticated) {
          return const HomeScreen();
        }

        if (state is AuthUnauthenticated) {
          return const LoginScreen();
        }

        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },
    );
  }
}
