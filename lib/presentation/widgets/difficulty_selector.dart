import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../../domain/models/difficulty.dart';
import '../bloc/game_bloc.dart';
import '../bloc/game_event.dart';

class DifficultySelector extends StatefulWidget {
  const DifficultySelector({super.key});

  @override
  State<DifficultySelector> createState() => _DifficultySelectorState();
}

class _DifficultySelectorState extends State<DifficultySelector> {
  double? _dragValue;

  void _select(Difficulty difficulty) {
    context.read<GameBloc>().add(DifficultySelected(difficulty));
  }

  @override
  Widget build(BuildContext context) {
    final current = context.select<GameBloc, Difficulty>(
      (bloc) => bloc.state.difficulty,
    );
    final sliderValue = _dragValue ?? current.index.toDouble();
    final previewed = Difficulty.values[sliderValue.round()];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Dificultad',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        Slider(
          value: sliderValue,
          min: 0,
          max: (Difficulty.values.length - 1).toDouble(),
          divisions: Difficulty.values.length - 1,
          label: previewed.label,
          onChanged: (value) => setState(() => _dragValue = value),
          onChangeEnd: (value) {
            setState(() => _dragValue = null);
            _select(Difficulty.values[value.round()]);
          },
        ),
        Row(
          children: [
            for (final difficulty in Difficulty.values)
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _select(difficulty),
                  child: Text(
                    difficulty.label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: difficulty == previewed
                          ? FontWeight.w800
                          : FontWeight.w500,
                      color: difficulty == previewed
                          ? AppColors.seed
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
