import 'package:equatable/equatable.dart';
import 'package:puzzle_app/src/domain/models/position.dart';
import 'package:puzzle_app/src/domain/models/tile.dart';
import 'dart:math' as math;

class Puzzle extends Equatable {
  final List<Tile>
  tiles; // parte en la que se podra colocar la imagen segmentada
  // final int crossAxisCount; // Valor elevado al cuadrado -1
  final Position emptyPosition;
  // ._ es un constructor privado
  const Puzzle._({required this.tiles, required this.emptyPosition});

  bool canMove(Position tilePosition) {
    if (tilePosition.x == emptyPosition.x ||
        tilePosition.y == emptyPosition.y) {
      return true;
    }
    return false;
  }

  Puzzle move(Tile tile) {
    final copy = [...tiles];

    // Izquierda o derecha
    if (tile.position.y == emptyPosition.y) {
      final row = tiles.where(
        (element) => element.position.y == emptyPosition.y,
      );

      // derercha
      if (tile.position.x < emptyPosition.x) {
        for (final element in row) {
          if (element.position.x < tile.position.x ||
              element.position.x > emptyPosition.x) {
            continue;
          }

          copy[element.value - 1] = element.move(
            Position(x: element.position.x + 1, y: element.position.y),
          );
        }
      } else {
        // izquierda
        for (final element in row) {
          if (element.position.x > tile.position.x ||
              element.position.x < emptyPosition.x) {
            continue;
          }

          copy[element.value - 1] = element.move(
            Position(x: element.position.x - 1, y: element.position.y),
          );
        }
      }
    } else {
      // Arriba o abajo
      final column = tiles.where(
        (element) => element.position.x == emptyPosition.x,
      );
      // Arriba
      if (tile.position.y > emptyPosition.y) {
        for (final element in column) {
          if (element.position.y > tile.position.y ||
              element.position.y < emptyPosition.y) {
            continue;
          }

          copy[element.value - 1] = element.move(
            Position(x: element.position.x, y: element.position.y - 1),
          );
        }
      } else {
        // Abajo
        for (final element in column) {
          if (element.position.y < tile.position.y ||
              element.position.y > emptyPosition.y) {
            continue;
          }

          copy[element.value - 1] = element.move(
            Position(x: element.position.x, y: element.position.y + 1),
          );
        }
      }
    }
    return Puzzle._(tiles: copy, emptyPosition: tile.position);
  }

  factory Puzzle.create(int crossAxisCount) {
    int value = 1;
    final tiles = <Tile>[]; // lista de tipo 'tiles' vacia
    final emptyPosition = Position(x: crossAxisCount, y: crossAxisCount);

    for (int y = 1; y <= crossAxisCount; y++) {
      for (int x = 1; x <= crossAxisCount; x++) {
        final add = !(x == crossAxisCount && y == crossAxisCount);
        // Mientras no nos encontremos en la ultima posicion se siguen aniadiendo 'tiles'
        if (add) {
          final position = Position(x: x, y: y);
          final tile = Tile(
            value: value,
            position: position,
            correctPosition: position,
          );
          tiles.add(tile);
          value++;
        }
      }
    }

    return Puzzle._(tiles: tiles, emptyPosition: emptyPosition);
  }

  Puzzle shuffle() {
    // tiles.shuffle(); // Randomly reorders the element of a list in place

    final values = List.generate(
      tiles.length,
      (index) => index + 1,
    ); // index + 1 ya que el array se genera desde 1
    values.add(0);
    values.shuffle();

    // Se debe validar la lista resultante para casos irresolubles
    if (!_solvable(values)) {
      return shuffle();
    } else {
      int x = 1, y = 1;
      late Position emptyPosition;
      final copy = [...tiles];
      final int crossAxisCount = math.sqrt(values.length).toInt();
      for (int i = 0; i < values.length; i++) {
        final value = values[i];
        final position = Position(x: x, y: y);
        if (value == 0) {
          emptyPosition = position;
        } else {
          copy[value - 1] = copy[value - 1].move(position);
        }

        if ((i + 1) % crossAxisCount == 0) {
          y++;
          x = 1;
        } else {
          x++;
        }
      }

      return Puzzle._(tiles: copy, emptyPosition: emptyPosition);
    }
  }

  bool _solvable(List<int> values) {
    final n = math.sqrt(values.length).toInt();
    // numero de inversiones
    int countInv = 0;
    int y = 1;
    int emptyPositionFila = 1;

    for (int i = 0; i < values.length; i++) {
      if (i > 0 && (i % n) == 0) {
        y++;
      }

      final currentElement = values[i];

      if (currentElement == 1 || currentElement == 0) {
        if (currentElement == 0) {
          emptyPositionFila = y;
        }
        continue;
      }

      for (var j = i + 1; j < values.length; j++) {
        final nextElement = values[j];

        if (currentElement > nextElement && nextElement != 0) {
          countInv++;
        }
      }
    }

    // print('Inversions $countInv');

    if (n % 2 != 0) {
      return countInv % 2 == 0;
    } else {
      final yFromBottom = n - emptyPositionFila + 1;
      if (yFromBottom % 2 == 0) {
        return countInv % 2 != 0;
      } else {
        return countInv % 2 == 0;
      }
    }
  }

  bool isSolved() {
    final int crossAxisCount = math.sqrt(tiles.length + 1).toInt();
    if (emptyPosition.x == crossAxisCount &&
        emptyPosition.y == crossAxisCount) {
      for (final tile in tiles) {
        if (tile.position != tile.correctPosition) {
          return false;
        }
      }
      return true;
    }

    return false;
  }

  @override
  List<Object?> get props => [tiles, emptyPosition];
}
