import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/game_bloc.dart';
import '../bloc/game_event.dart';
import '../bloc/game_state.dart';

class GuessInput extends StatefulWidget {
  const GuessInput({super.key});

  @override
  State<GuessInput> createState() => _GuessInputState();
}

class _GuessInputState extends State<GuessInput> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submit() {
    context.read<GameBloc>().add(GuessSubmitted(_controller.text));
  }

  @override
  Widget build(BuildContext context) {
    final errorText = context.select<GameBloc, String?>(
      (bloc) => bloc.state.errorMessage,
    );
    final isPlaying = context.select<GameBloc, bool>(
      (bloc) => bloc.state.isPlaying,
    );

    return BlocListener<GameBloc, GameState>(
      listenWhen: (previous, current) =>
          previous.attemptsMade != current.attemptsMade,
      listener: (context, state) {
        _controller.clear();
        if (state.isPlaying) _focusNode.requestFocus();
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _controller,
            focusNode: _focusNode,
            enabled: isPlaying,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: 'Número',
              hintText: 'Escribe tu número',
              errorText: errorText,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: isPlaying ? _submit : null,
            child: const Text('Adivinar'),
          ),
        ],
      ),
    );
  }
}
