import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../bloc/game_bloc.dart';
import '../bloc/game_state.dart';
import 'hint_column.dart';

class HintColumns extends StatelessWidget {
  const HintColumns({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc, GameState>(
      buildWhen: (previous, current) =>
          previous.greaterThanGuesses != current.greaterThanGuesses ||
          previous.lessThanGuesses != current.lessThanGuesses ||
          previous.history != current.history,
      builder: (context, state) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: HintColumn(
                title: 'Mayor que',
                entries: [
                  for (final number in state.greaterThanGuesses)
                    (label: '$number', color: AppColors.higherHint),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: HintColumn(
                title: 'Menor que',
                entries: [
                  for (final number in state.lessThanGuesses)
                    (label: '$number', color: AppColors.lowerHint),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: HintColumn(
                title: 'Historial',
                entries: [
                  for (final result in state.history)
                    (
                      label: '${result.secretNumber}',
                      color: result.didWin
                          ? AppColors.success
                          : AppColors.failure,
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
