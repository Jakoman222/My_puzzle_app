import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:puzzle_app/src/ui/pages/game/controller/game_controller.dart';
import 'package:puzzle_app/src/ui/utils/time_parser.dart';

class TimerAndMoveCounter extends StatelessWidget {
  const TimerAndMoveCounter({super.key});

  @override
  Widget build(BuildContext context) {
    final time = Provider.of<GameController>(context, listen: false).time;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ValueListenableBuilder<int>(
          valueListenable: time,
          builder: (_, time, icon) {
            return Row(children: [icon!, Text(parseTime(time))]);
          },
          child: Icon(Icons.timer),
        ),
        Selector<GameController, int>(
          builder: (_, moves, _) {
            return Text('Moves: $moves');
          },
          selector: (_, controller) => controller.state.moves,
        ),
      ],
    );
  }
}
