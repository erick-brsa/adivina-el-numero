import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/game_bloc.dart';
import '../bloc/game_state.dart';
import '../widgets/attempts_counter.dart';
import '../widgets/guess_input.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adivina el número')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const GuessInput(),
              const SizedBox(height: 16),
              Center(
                child: BlocBuilder<GameBloc, GameState>(
                  buildWhen: (previous, current) =>
                      previous.attemptsRemaining != current.attemptsRemaining ||
                      previous.maxAttempts != current.maxAttempts,
                  builder: (context, state) => AttemptsCounter(
                    remaining: state.attemptsRemaining,
                    total: state.maxAttempts,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
