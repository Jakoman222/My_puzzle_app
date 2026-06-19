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
    final isResolving = state.status == GameStatus.resolving;
    final isPlaying = state.status == GameStatus.playing;

    return BottomAppBar(
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: IconButton(
                onPressed: isResolving ? null : controller.togglePlayPause,
                tooltip: isPlaying ? 'Pause' : 'Play',
                icon: Icon(
                  isPlaying ? Icons.pause : Icons.play_arrow,
                  size: 50,
                ),
              ),
            ),
            Expanded(
              child: IconButton(
                onPressed: isResolving ? null : controller.shuffle,
                icon: const Icon(Icons.shuffle, size: 50),
                // label: const Text('New Game', textAlign: ,),
              ),
            ),
            Expanded(
              child: IconButton(
                onPressed: isResolving ? null : controller.reset,
                icon: const Icon(Icons.restart_alt, size: 50),
              ),
            ),
            Expanded(
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  alignment: Alignment.center,
                  icon: const Icon(Icons.arrow_circle_up_sharp),
                  items: [3, 4, 5, 6]
                      .map(
                        (element) => DropdownMenuItem(
                          value: element,
                          child: Text('$element x $element'),
                        ),
                      )
                      .toList(),
                  onChanged: isResolving
                      ? null
                      : (crossAxisCount) {
                          if (crossAxisCount != null &&
                              crossAxisCount != state.crossAxisCount) {
                            controller.variableGrid(crossAxisCount);
                          }
                        },
                  value: state.crossAxisCount,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResolveButton extends StatelessWidget {
  const ResolveButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GameController>();

    return Center(
      child: ElevatedButton.icon(
        onPressed: controller.canResolve ? controller.resolve : null,
        icon: const Icon(Icons.brightness_auto_sharp),
        label: const Text('Solve'),
      ),
    );
  }
}
