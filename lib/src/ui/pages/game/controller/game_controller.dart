import 'package:flutter/foundation.dart';
import 'package:puzzle_app/src/domain/models/puzzle.dart';
import 'package:puzzle_app/src/domain/models/tile.dart';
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

  StreamController<void> _StreamController = StreamController.broadcast();
  Stream<void> get onFinish => _StreamController.stream;
  final ValueNotifier<int> time = ValueNotifier(0);
  Timer? _timer;

  GameState get state => _state;

  Puzzle get puzzle => _state.puzzle; //*

  void onTileTapped(Tile tile) {
    final canMove = state.puzzle.canMove(tile.position);

    if (canMove) {
      _state = state.copyWith(
        puzzle: puzzle.move(tile), //*
        moves: state.moves + 1,
      );
      notifyListeners();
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

  @override
  void dispose() {
    _StreamController.close();
    _timer?.cancel();
    super.dispose();
  }
}
