import 'package:equatable/equatable.dart';
import 'package:puzzle_app/src/domain/models/puzzle.dart';

class GameState extends Equatable {
  final int crossAxisCount;
  final Puzzle puzzle;
  final bool solved;
  final int moves;

  const GameState({
    required this.crossAxisCount,
    required this.puzzle,
    required this.solved,
    required this.moves,
  });

  GameState copyWidth({
    int? crossAxisCount, // ? para parametros opcionales
    int? moves, // Va su valor o Null
    Puzzle? puzzle,
    bool? solved,
  }) {
    return GameState(
      moves: moves ?? this.moves,
      crossAxisCount: crossAxisCount ?? this.crossAxisCount,
      puzzle: puzzle ?? this.puzzle,
      solved: solved ?? this.solved,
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
  List<Object?> get props => [moves, crossAxisCount, puzzle, solved];
}
