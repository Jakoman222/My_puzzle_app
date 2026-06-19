import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:puzzle_app/src/ui/pages/game/controller/game_controller.dart';
import 'package:puzzle_app/src/ui/pages/game/controller/game_state.dart';
import 'package:puzzle_app/src/ui/pages/game/widgets/buttons.dart';
import 'package:puzzle_app/src/ui/pages/game/widgets/goal_preview.dart';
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
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: const Color(0xFFF3F8F7),
            appBar: AppBar(
              backgroundColor: const Color(0xFF0F766E),
              foregroundColor: Colors.white,
              title: const TimerAndMoveCounter(),
              actions: [
                IconButton(
                  tooltip: 'Select Puzzle Image',
                  onPressed: () => _showImageSelectionSheet(context),
                  icon: const Icon(Icons.photo_library),
                ),
                IconButton(
                  tooltip: 'Toggle image mode',
                  onPressed: () =>
                      context.read<GameController>().togglePuzzleMode(),
                  icon: Icon(
                    context.watch<GameController>().state.puzzleMode ==
                            PuzzleMode.image
                        ? Icons.looks_one
                        : Icons.image,
                  ),
                ),
              ],
            ),
            body: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const GoalPreview(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(36, 24, 36, 24),
                    child: AspectRatio(aspectRatio: 1, child: PuzzleInteractor()),
                  ),
                  const ResolveButton(),
                ],
              ),
            ),
            bottomNavigationBar: const GameButtons(),
          );
        }
      ),
    );
  }

  void _showImageSelectionSheet(BuildContext context) {
    final controller = context.read<GameController>();
    final selectedPath = controller.state.selectedImagePath;
    final assetImages = [
      'assets/img/landscape1.jpg',
      'assets/img/landscape2.jpg',
      'assets/img/landscape3.jpg',
      'assets/img/landscape4.jpg',
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) {
        return DefaultTabController(
          length: 2,
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 16),
                const TabBar(
                  tabs: [
                    Tab(text: 'Assets'),
                    Tab(text: 'Upload'),
                  ],
                ),
                SizedBox(
                  height: 360,
                  child: TabBarView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: GridView.count(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          children: assetImages.map((assetPath) {
                            final isSelected = selectedPath == assetPath;
                            return GestureDetector(
                              onTap: () {
                                controller.selectImagePath(assetPath);
                                Navigator.pop(context);
                              },
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: Image.asset(
                                      assetPath,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  if (isSelected)
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.black26,
                                        borderRadius: BorderRadius.circular(14),
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 3,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 28,
                        ),
                        child: Column(
                          children: [
                            ElevatedButton.icon(
                              onPressed: controller.pickFromGallery,
                              icon: const Icon(Icons.photo),
                              label: const Text('Pick from Gallery'),
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size.fromHeight(48),
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              onPressed: controller.pickFromCamera,
                              icon: const Icon(Icons.camera_alt),
                              label: const Text('Take a Photo'),
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size.fromHeight(48),
                              ),
                            ),
                            const SizedBox(height: 24),
                            if (!selectedPath.startsWith('assets/'))
                              Text(
                                'Current selection: ${selectedPath.split('/').last}',
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 14),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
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
