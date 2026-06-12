import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../bloc/game_bloc.dart';
import '../bloc/game_state.dart';

class AttemptsCounter extends StatelessWidget {
  const AttemptsCounter({super.key});

  Color _urgencyColor(int remaining, int total) {
    final ratio = total == 0 ? 1.0 : remaining / total;
    if (ratio <= 0.2) return AppColors.failure;
    if (ratio <= 0.4) return AppColors.lowerHint;
    return AppColors.textPrimary;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc, GameState>(
      buildWhen: (previous, current) =>
          previous.attemptsRemaining != current.attemptsRemaining ||
          previous.maxAttempts != current.maxAttempts,
      builder: (context, state) => Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Intentos',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 10),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: _urgencyColor(
                    state.attemptsRemaining,
                    state.maxAttempts,
                  ),
                ),
                child: Text(
                  '${state.attemptsRemaining} / ${state.maxAttempts}',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
