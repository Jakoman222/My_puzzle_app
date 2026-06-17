import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:puzzle_app/src/ui/pages/game/controller/game_controller.dart';
import 'package:puzzle_app/src/ui/pages/game/widgets/buttons.dart';
import 'package:puzzle_app/src/ui/pages/game/widgets/puzzle_interactor.dart';
import 'package:puzzle_app/src/ui/pages/game/widgets/timer_and_move_counter.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GameController(),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TimerAndMoveCounter(),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: AspectRatio(aspectRatio: 1, child: PuzzleInteractor()),
              ),

              GameButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
