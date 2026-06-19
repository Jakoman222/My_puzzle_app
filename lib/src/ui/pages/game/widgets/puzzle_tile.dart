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
    final color = _tileColor(tile.value);

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 200),
      left: (tile.position.x - 1) * size,
      top: (tile.position.y - 1) * size,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.all(3),
          width: size - 6,
          height: size - 6,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withValues(alpha: 0.72)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.16),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Text(
            tile.value.toString(),
            style: TextStyle(
              color: _textColor(color),
              fontSize: (size * 0.28).clamp(16, 30),
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }

  Color _tileColor(int value) {
    const colors = [
      Color(0xFF0F766E),
      Color(0xFF14B8A6),
      Color(0xFF38BDF8),
      Color(0xFFF59E0B),
      Color(0xFFFB7185),
      Color(0xFF8B5CF6),
    ];
    return colors[(value - 1) % colors.length];
  }

  Color _textColor(Color color) {
    return ThemeData.estimateBrightnessForColor(color) == Brightness.dark
        ? Colors.white
        : const Color(0xFF10202A);
  }
}
