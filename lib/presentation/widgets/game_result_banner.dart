import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../bloc/game_bloc.dart';
import '../bloc/game_event.dart';
import '../bloc/game_state.dart';

class GameResultBanner extends StatelessWidget {
  const GameResultBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc, GameState>(
      buildWhen: (previous, current) =>
          previous.status != current.status ||
          previous.secretNumber != current.secretNumber,
      builder: (context, state) {
        final Widget child = state.isGameOver
            ? _ResultCard(
                key: ValueKey('${state.status}-${state.secretNumber}'),
                won: state.status == GameStatus.won,
                secretNumber: state.secretNumber,
              )
            : const SizedBox.shrink(key: ValueKey('none'));

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.85, end: 1).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
              ),
              child: child,
            ),
          ),
          child: child,
        );
      },
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({super.key, required this.won, required this.secretNumber});

  final bool won;
  final int secretNumber;

  @override
  Widget build(BuildContext context) {
    final color = won ? AppColors.success : AppColors.failure;

    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.40)),
      ),
      child: Column(
        children: [
          Text(
            won ? '¡Adivinaste!' : '¡Te quedaste sin intentos!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'El número secreto era',
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 6),
          Text(
            '$secretNumber',
            style: TextStyle(
              fontSize: 44,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          const SizedBox(height: 14),
          FilledButton(
            onPressed: () =>
                context.read<GameBloc>().add(const GameRestarted()),
            child: const Text('Jugar de nuevo'),
          ),
        ],
      ),
    );
  }
}
