import 'package:flutter/foundation.dart';
import 'package:puzzle_app/src/domain/models/puzzle.dart';
import 'package:puzzle_app/src/domain/models/tile.dart';
import 'package:puzzle_app/src/ui/pages/game/controller/game_state.dart';

class GameController extends ChangeNotifier {
  GameState _state = GameState(
    crossAxisCount: 4,
    puzzle: Puzzle.create(4),
    solved: false,
    moves: 0,
    status: GameStatus.created,
  );

  GameState get state => _state;

  Puzzle get puzzle => _state.puzzle; //*

  void onTileTapped(Tile tile) {
    final canMove = state.puzzle.canMove(tile.position);

    if (canMove) {
      _state = state.copyWith(
        puzzle: puzzle.move(tile), //*
      );
      notifyListeners();
    }
  }

  

}
