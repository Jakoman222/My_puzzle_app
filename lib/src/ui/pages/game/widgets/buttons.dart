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
      color: const Color(0xFF10202A),
      elevation: 12,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: _NavIconButton(
                  onPressed: isResolving ? null : controller.togglePlayPause,
                  tooltip: isPlaying ? 'Pause' : 'Play',
                  icon: isPlaying ? Icons.pause : Icons.play_arrow,
                  backgroundColor: const Color(0xFF14B8A6),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _NavIconButton(
                  onPressed: isResolving ? null : controller.shuffle,
                  tooltip: 'New Game',
                  icon: Icons.shuffle,
                  backgroundColor: const Color(0xFFF59E0B),
                  label: 'New Game',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _NavIconButton(
                  onPressed: isResolving ? null : controller.reset,
                  tooltip: 'Reset',
                  icon: Icons.restart_alt,
                  backgroundColor: const Color(0xFFFB7185),
                  label: 'Reset',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _GridSizeSelector(
                  value: state.crossAxisCount,
                  enabled: !isResolving,
                  onChanged: controller.variableGrid,
                ),
              ),
            ],
          ),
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
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF8B5CF6),
          foregroundColor: Colors.white,
          minimumSize: const Size(148, 46),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 5,
        ),
        onPressed: controller.canResolve ? controller.resolve : null,
        icon: const Icon(Icons.brightness_auto_sharp),
        label: const Text('Solve'),
      ),
    );
  }
}

class _NavIconButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String tooltip;
  final IconData icon;
  final Color backgroundColor;
  final String? label;

  const _NavIconButton({
    required this.onPressed,
    required this.tooltip,
    required this.icon,
    required this.backgroundColor,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: SizedBox(
        height: 54,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: backgroundColor,
            disabledBackgroundColor: const Color(0xFF455A64),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: label == null
              ? Icon(icon, size: 30)
              : FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, size: 24),
                      Text(
                        label!,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class _GridSizeSelector extends StatelessWidget {
  final int value;
  final bool enabled;
  final ValueChanged<int> onChanged;

  const _GridSizeSelector({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: enabled ? const Color(0xFF38BDF8) : const Color(0xFF455A64),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          isExpanded: true,
          alignment: Alignment.center,
          dropdownColor: const Color(0xFFEFFAF8),
          iconEnabledColor: Colors.white,
          value: value,
          selectedItemBuilder: (context) => [3, 4, 5, 6]
              .map(
                (element) => Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.grid_view, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(
                          '${element}x',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
          items: [3, 4, 5, 6]
              .map(
                (element) => DropdownMenuItem(
                  value: element,
                  child: Text('$element x $element'),
                ),
              )
              .toList(),
          onChanged: enabled
              ? (crossAxisCount) {
                  if (crossAxisCount != null && crossAxisCount != value) {
                    onChanged(crossAxisCount);
                  }
                }
              : null,
        ),
      ),
    );
  }
}
