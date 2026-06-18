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
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton.icon(
            onPressed: controller.shuffle,
            icon: const Icon(Icons.replay_circle_filled_outlined),
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(Colors.green.shade400),
            ),
            label: Text(
              state.status == GameStatus.created ? 'START' : 'RESET',
  
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.brightness_auto_sharp),
            label: Text('Resolve'),
          ),
          DropdownButton<int>(
            items: [3, 4, 5, 6]
                .map(
                  (element) => DropdownMenuItem(
                    value: element,
                    child: Text('$element * $element'),
                  ),
                )
                .toList(),
            onChanged: (crossAxisCount) {
              if (crossAxisCount != null &&
                  crossAxisCount != state.crossAxisCount) {
                controller.variableGrid(crossAxisCount);
              }
            },
            value: state.crossAxisCount,
          ),

          // TextButton.icon(
          //   onPressed: () {
          //     ;
          //   },
          //   icon: const Icon(Icons.grid_3x3),
          //   label: Text('${state.crossAxisCount} * ${state.crossAxisCount}'),
          // ),
        ],
      ),
    );
  }
}
