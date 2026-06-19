import 'package:flutter/foundation.dart';
import 'package:puzzle_app/src/domain/models/puzzle.dart';
import 'package:puzzle_app/src/domain/models/tile.dart';
import 'package:puzzle_app/src/domain/solvers/a_star_solver.dart';
import 'package:puzzle_app/src/ui/pages/game/controller/game_state.dart';
import 'dart:async';

class GameController extends ChangeNotifier {
  GameState _state = GameState(
    crossAxisCount: 3,
    puzzle: Puzzle.create(3),
    solved: false,
    moves: 0,
    status: GameStatus.created,
  );

  final StreamController<void> _streamController = StreamController.broadcast();
  Stream<void> get onFinish => _streamController.stream;
  final ValueNotifier<int> time = ValueNotifier(0);
  Timer? _timer;

  GameState get state => _state;

  Puzzle get puzzle => _state.puzzle; //*

  void onTileTapped(Tile tile) {
    final canMove = state.puzzle.canMove(tile.position);

    if (canMove) {
      final newPuzzle = puzzle.move(tile);
      final solved = newPuzzle.isSolved();
      _state = state.copyWith(
        puzzle: puzzle.move(tile), //*
        moves: state.moves + 1,
        status: solved ? GameStatus.solved : state.status,
      );
      notifyListeners();

      if (solved) {
        _timer?.cancel();
        _streamController.sink.add(null);
      }
    }
  }

  void shuffle() {
    if (_timer != null) {
      time.value = 0;
      _timer!.cancel();
    }

    _state = state.copyWith(
      puzzle: puzzle.shuffle(), //*
      status: GameStatus.playing,
      moves: 0,
      solved: false, //
    );
    notifyListeners(); // to update the list
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      time.value++;
    });
  }

  void variableGrid(int crossAxisCount) {
    _timer?.cancel();
    time.value = 0;
    final newState = GameState(
      crossAxisCount: crossAxisCount,
      puzzle: Puzzle.create(crossAxisCount),
      solved: false,
      moves: 0,
      status: GameStatus.created,
    );
    _state = newState;
    notifyListeners();
  }

  bool get canResolve {
    return (state.crossAxisCount == 3) &&
        state.status != GameStatus.solved &&
        state.status != GameStatus.resolving;
  }

  Future<void> resolve() async {
    if (!canResolve) return;

    _timer?.cancel();

    final solver = const AStarSolver();
    final path = solver.solve(puzzle);

    if (path.length < 2) {
      return;
    }

    _state = state.copyWith(status: GameStatus.resolving);
    notifyListeners();

    for (final next in path.skip(1)) {
      await Future.delayed(const Duration(milliseconds: 250));
      _state = state.copyWith(puzzle: next, moves: state.moves + 1);
      notifyListeners();
    }

    _state = state.copyWith(status: GameStatus.solved, solved: true);
    notifyListeners();
    _streamController.sink.add(null);
  }

  @override
  void dispose() {
    _streamController.close();
    _timer?.cancel();
    super.dispose();
  }
}
