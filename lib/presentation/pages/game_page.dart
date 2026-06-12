import 'package:flutter/material.dart';

import '../widgets/attempts_counter.dart';
import '../widgets/difficulty_selector.dart';
import '../widgets/game_result_banner.dart';
import '../widgets/guess_input.dart';
import '../widgets/hint_columns.dart';

const double _hintColumnsHeight = 300;

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adivina el número')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const GuessInput(),
              const SizedBox(height: 16),
              const AttemptsCounter(),
              const GameResultBanner(),
              const SizedBox(height: 16),
              const SizedBox(height: _hintColumnsHeight, child: HintColumns()),
              const SizedBox(height: 16),
              const DifficultySelector(),
            ],
          ),
        ),
      ),
    );
  }
}
