import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:puzzle_app/src/ui/pages/game/controller/game_controller.dart';
import 'package:puzzle_app/src/ui/pages/game/controller/game_state.dart';

class GameButtons extends StatelessWidget {
  const GameButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GameController>();
    final state = controller.state;
    return Padding(
      padding: EdgeInsets.all(35),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextButton.icon(
            onPressed:
              controller.shuffle,
            icon: const Icon(Icons.replay_circle_filled_outlined),
            label: Text(state.status == GameStatus.created ? 'START' : 'RESET'),
          ),
        ],   
      ),
    );
  }
}
