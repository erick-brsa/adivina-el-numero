import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/theme/app_theme.dart';
import '../domain/services/secret_number_generator.dart';
import '../presentation/bloc/game_bloc.dart';
import '../presentation/pages/game_page.dart';

class GuessTheNumberApp extends StatelessWidget {
  const GuessTheNumberApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adivina el Número',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: BlocProvider(
        create: (_) => GameBloc(numberGenerator: RandomSecretNumberGenerator()),
        child: const GamePage(),
      ),
    );
  }
}
