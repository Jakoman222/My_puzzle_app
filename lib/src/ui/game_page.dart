import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:puzzle_app/src/ui/pages/game/controller/game_controller.dart';
import 'package:puzzle_app/src/ui/pages/game/widgets/buttons.dart';
import 'package:puzzle_app/src/ui/pages/game/widgets/puzzle_interactor.dart';
import 'package:puzzle_app/src/ui/pages/game/widgets/timer_and_move_counter.dart';
import 'package:puzzle_app/src/ui/utils/time_parser.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final controller = GameController();
        controller.onFinish.listen((_) {
          Timer(const Duration(milliseconds: 200), () {
            // movement animation time
            _winnerDialog(context, controller);
          });
        });
        return controller;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: TimerAndMoveCounter(),
          // Text('Slide Puzzle', selectionColor: Colors.white60),
          // titleTextStyle: TextStyle(fontSize: 20),
        ),
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(50.0),
                child: AspectRatio(aspectRatio: 1, child: PuzzleInteractor()),
              ),
              ResolveButton(),
            ],
          ),
        ),
        bottomNavigationBar: const GameButtons(),
      ),
    );
  }

  void _winnerDialog(BuildContext context, GameController controller) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Moves: ${controller.state.moves}'),
            Text('Time: ${parseTime(controller.time.value)}'),
            Text('Well Done!'),
            SizedBox(height: 20),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('ok'),
            ),
          ],
        ),
      ),
    );
  }
}
