import 'package:equatable/equatable.dart';
import 'package:puzzle_app/src/domain/models/position.dart';
import 'package:puzzle_app/src/domain/models/tile.dart';

class Puzzle extends Equatable {
  final List<Tile>
  tiles; // parte en la que se podra colocar la imagen segmentada
  // final int crossAxisCount; // Valor elevado al cuadrado -1
  final Position emptyPosition;
  // ._ es un constructor privado
  const Puzzle._({required this.tiles, required this.emptyPosition});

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

  @override
  List<Object?> get props => [tiles, emptyPosition];
}
