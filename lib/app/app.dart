import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

class GuessTheNumberApp extends StatelessWidget {
  const GuessTheNumberApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adivina el Número',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const Scaffold(
        body: Center(child: Text('Adivina el Número')),
      ),
    );
  }
}
