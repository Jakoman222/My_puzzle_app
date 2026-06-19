import 'package:flutter/foundation.dart';
import 'package:puzzle_app/src/domain/models/puzzle.dart';
import 'package:puzzle_app/src/domain/models/tile.dart';
import 'package:puzzle_app/src/domain/solvers/a_star_solver.dart';
import 'package:puzzle_app/src/ui/pages/game/controller/game_state.dart';
import 'package:puzzle_app/src/ui/pages/game/services/image_picker_service.dart';
import 'dart:async';

class GameController extends ChangeNotifier {
  final ImagePickerService _imagePickerService = ImagePickerService();

  GameState _state = GameState(
    crossAxisCount: 3,
    puzzle: Puzzle.create(3),
    initialPuzzle: Puzzle.create(3),
    solved: false,
    moves: 0,
    status: GameStatus.created,
    puzzleMode: PuzzleMode.numeric,
    selectedImagePath: 'assets/img/landscape1.jpg',
  );

  final StreamController<void> _streamController = StreamController.broadcast();
  Stream<void> get onFinish => _streamController.stream;
  final ValueNotifier<int> time = ValueNotifier(0);
  Timer? _timer;

  GameState get state => _state;

  Puzzle get puzzle => _state.puzzle; //*

  void onTileTapped(Tile tile) {
    if (state.status != GameStatus.playing) return;

    final canMove = state.puzzle.canMove(tile.position);

    if (canMove) {
      final newPuzzle = puzzle.move(tile);
      final solved = newPuzzle.isSolved();
      _state = state.copyWith(
        puzzle: newPuzzle, //*
        moves: state.moves + 1,
        solved: solved,
        status: solved ? GameStatus.solved : state.status,
      );
      notifyListeners();

      if (solved) {
        _timer?.cancel();
        _streamController.sink.add(null);
      }
    }
  }

  void togglePlayPause() {
    if (state.status == GameStatus.solved ||
        state.status == GameStatus.resolving) {
      return;
    }

    if (state.status == GameStatus.playing) {
      _timer?.cancel();
      _state = state.copyWith(status: GameStatus.paused);
    } else {
      if (state.status == GameStatus.created && state.puzzle.isSolved()) {
        final newPuzzle = puzzle.shuffle();
        _state = state.copyWith(
          puzzle: newPuzzle,
          initialPuzzle: newPuzzle,
          moves: 0,
          solved: false,
        );
      }
      _startTimer();
      _state = state.copyWith(status: GameStatus.playing);
    }

    notifyListeners();
  }

  void shuffle() {
    _timer?.cancel();
    time.value = 0;
    final newPuzzle = puzzle.shuffle();

    _state = state.copyWith(
      puzzle: newPuzzle, //*
      initialPuzzle: newPuzzle,
      status: GameStatus.created,
      moves: 0,
      solved: false, //
    );
    notifyListeners(); // to update the list
  }

  void reset() {
    _timer?.cancel();
    time.value = 0;
    _state = state.copyWith(
      puzzle: state.initialPuzzle,
      status: GameStatus.created,
      moves: 0,
      solved: false,
    );
    notifyListeners();
  }

  void togglePuzzleMode() {
    _state = state.copyWith(
      puzzleMode: state.puzzleMode == PuzzleMode.numeric
          ? PuzzleMode.image
          : PuzzleMode.numeric,
    );
    notifyListeners();
  }

  void selectImagePath(String selectedImagePath) {
    _state = state.copyWith(selectedImagePath: selectedImagePath);
    notifyListeners();
  }

  Future<void> pickFromGallery() async {
    final path = await _imagePickerService.pickFromGallery();
    if (path != null) {
      selectImagePath(path);
    }
  }

  Future<void> pickFromCamera() async {
    final path = await _imagePickerService.pickFromCamera();
    if (path != null) {
      selectImagePath(path);
    }
  }

  void variableGrid(int crossAxisCount) {
    _timer?.cancel();
    time.value = 0;
    final puzzle = Puzzle.create(crossAxisCount);
    final newState = GameState(
      crossAxisCount: crossAxisCount,
      puzzle: puzzle,
      initialPuzzle: puzzle,
      solved: false,
      moves: 0,
      status: GameStatus.created,
      puzzleMode: state.puzzleMode,
      selectedImagePath: state.selectedImagePath,
    );
    _state = newState;
    notifyListeners();
  }

  bool get canResolve {
    return (state.crossAxisCount == 3) &&
        !state.puzzle.isSolved() &&
        state.status != GameStatus.solved &&
        state.status != GameStatus.resolving;
  }

  Future<void> resolve() async {
    if (!canResolve) return;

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
    _timer?.cancel();
    notifyListeners();
    _streamController.sink.add(null);
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      time.value++;
    });
  }

  @override
  void dispose() {
    _streamController.close();
    _timer?.cancel();
    super.dispose();
  }
}
