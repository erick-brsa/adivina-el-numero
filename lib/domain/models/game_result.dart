import 'package:equatable/equatable.dart';

class GameResult extends Equatable {
  const GameResult({required this.secretNumber, required this.didWin});

  final int secretNumber;
  final bool didWin;

  @override
  List<Object?> get props => [secretNumber, didWin];
}
