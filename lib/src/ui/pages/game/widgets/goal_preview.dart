import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:puzzle_app/src/ui/pages/game/controller/game_controller.dart';

class GoalPreview extends StatelessWidget {
  const GoalPreview({super.key});

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = context.select<GameController, int>(
      (controller) => controller.state.crossAxisCount,
    );
    final tileCount = crossAxisCount * crossAxisCount;

    return Container(
      width: 132,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFEFFAF8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFB7E4DD)),
      ),
      child: AspectRatio(
        aspectRatio: 1,
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: tileCount,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 2,
            crossAxisSpacing: 2,
          ),
          itemBuilder: (context, index) {
            final isEmpty = index == tileCount - 1;
            return DecoratedBox(
              decoration: BoxDecoration(
                color: isEmpty
                    ? const Color(0xFFD7E8E5)
                    : const Color(0xFF0F766E),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: isEmpty
                    ? null
                    : Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
            );
          },
        ),
      ),
    );
  }
}
