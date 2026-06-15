import 'package:equatable/equatable.dart';
import 'package:puzzle_app/src/domain/models/tile.dart';

class Puzzle extends Equatable {
  final List<Tile>
  tiles; // parte en la que se podra colocar la imagen segmentada
  final int crossAxisCount;

  const Puzzle._({required this.tiles, required this.crossAxisCount});

  factory Puzzle.create(int crossAxisCount) {
    return Puzzle._(tiles: tiles, crossAxisCount: crossAxisCount);
  }

  @override
  List<Object?> get props => [];
}
