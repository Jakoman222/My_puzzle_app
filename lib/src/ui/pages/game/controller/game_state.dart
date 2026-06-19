import 'package:equatable/equatable.dart';
import 'package:puzzle_app/src/domain/models/puzzle.dart';

enum GameStatus { created, playing, paused, resolving, solved }

class GameState extends Equatable {
  final int crossAxisCount; // dimensiones de la grilla
  final Puzzle puzzle;
  final Puzzle initialPuzzle;
  final bool solved;
  final int moves;
  final GameStatus status;

  const GameState({
    required this.crossAxisCount,
    required this.puzzle,
    required this.initialPuzzle,
    required this.solved,
    required this.moves,
    required this.status,
  });

  GameState copyWith({
    int? crossAxisCount, // ? para parametros opcionales
    int? moves, // Va su valor o Null
    Puzzle? puzzle,
    Puzzle? initialPuzzle,
    bool? solved,
    GameStatus? status,
  }) {
    return GameState(
      moves: moves ?? this.moves,
      crossAxisCount: crossAxisCount ?? this.crossAxisCount,
      puzzle: puzzle ?? this.puzzle,
      initialPuzzle: initialPuzzle ?? this.initialPuzzle,
      solved: solved ?? this.solved,
      status: status ?? this.status,
    );
  }

  // ?? operator is called:
  // Null Coalescaling Operator
  // Operador de valor por defecto
  // -----------------------------
  // Si score NO es null
  //   usa score

  // Si score es null
  //   usa 0

  @override
  List<Object?> get props => [
    moves,
    crossAxisCount,
    puzzle,
    initialPuzzle,
    solved,
    status,
  ];
}
