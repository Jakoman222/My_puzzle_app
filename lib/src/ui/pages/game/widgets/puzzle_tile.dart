import 'package:flutter/material.dart';
import '../../../../domain/models/tile.dart';

class PuzzleTile extends StatelessWidget {
  final Tile tile;
  final double size;
  final VoidCallback onTap;

  const PuzzleTile({
    super.key,
    required this.tile,
    required this.size,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: Duration(milliseconds: 200),
      left: (tile.position.x - 1) * size,
      top: (tile.position.y - 1) * size,

      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.all(1.5),
          color: Colors.blueGrey,
          width: size - 2.5,
          height: size - 2.5,
          alignment: Alignment.center,
          child: Text(tile.value.toString(), style: TextStyle(fontSize: 20)),
        ),
      ),
    );
  }
}
