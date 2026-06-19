import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:puzzle_app/src/domain/models/puzzle.dart';

class AStarSolver {
  const AStarSolver();

  List<Puzzle> solve(Puzzle start, {int maxIterations = 100000}) {
    final gridSize = _gridSize(start);
    if (gridSize != 3 && gridSize != 4) {
      return [];
    }

    final open = PriorityQueue<_Node>((a, b) => a.f.compareTo(b.f));
    final cameFrom = <Puzzle, Puzzle>{};
    final gScore = <Puzzle, int>{start: 0};
    open.add(_Node(start, g: 0, f: _manhattan(start)));

    final closedSet = <Puzzle>{};
    var iterations = 0;

    while (open.isNotEmpty) {
      if (++iterations > maxIterations) {
        return [];
      }

      final current = open.removeFirst();
      final currentPuzzle = current.puzzle;

      if (current.g > gScore[currentPuzzle]!) {
        continue;
      }

      if (currentPuzzle.isSolved()) {
        return _reconstructPath(cameFrom, currentPuzzle);
      }

      closedSet.add(currentPuzzle);

      for (final neighbor in _neighbors(currentPuzzle)) {
        if (closedSet.contains(neighbor)) {
          continue;
        }

        final tentativeGScore = gScore[currentPuzzle]! + 1;
        final neighborG = gScore[neighbor];

        if (neighborG == null || tentativeGScore < neighborG) {
          cameFrom[neighbor] = currentPuzzle;
          gScore[neighbor] = tentativeGScore;
          final f = tentativeGScore + _manhattan(neighbor);
          open.add(_Node(neighbor, g: tentativeGScore, f: f));
        }
      }
    }

    return [];
  }

  List<Puzzle> _reconstructPath(Map<Puzzle, Puzzle> cameFrom, Puzzle current) {
    final path = <Puzzle>[current];
    while (cameFrom.containsKey(current)) {
      current = cameFrom[current]!;
      path.insert(0, current);
    }
    return path;
  }

  Iterable<Puzzle> _neighbors(Puzzle puzzle) sync* {
    for (final tile in puzzle.tiles) {
      final distanceToEmpty =
          (tile.position.x - puzzle.emptyPosition.x).abs() +
          (tile.position.y - puzzle.emptyPosition.y).abs();

      if (distanceToEmpty == 1) {
        yield puzzle.move(tile);
      }
    }
  }

  static int _gridSize(Puzzle puzzle) {
    return math.sqrt(puzzle.tiles.length + 1).toInt();
  }

  static int _manhattan(Puzzle puzzle) {
    return puzzle.tiles.fold<int>(
      0,
      (sum, tile) =>
          sum +
          (tile.position.x - tile.correctPosition.x).abs() +
          (tile.position.y - tile.correctPosition.y).abs(),
    );
  }
}

class _Node {
  final Puzzle puzzle;
  final int g;
  final int f;

  _Node(this.puzzle, {required this.g, required this.f});
}
