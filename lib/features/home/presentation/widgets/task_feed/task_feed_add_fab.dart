import 'package:flutter/material.dart';
import '../../../../../core/theme/design_tokens.dart';

class TaskFeedAddFab extends StatefulWidget {
  const TaskFeedAddFab({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  State<TaskFeedAddFab> createState() => _TaskFeedAddFabState();
}

class _TaskFeedAddFabState extends State<TaskFeedAddFab> {
  bool _isPressed = false;
  static const _fabSize = 50.0;

  void _setPressed(bool value) {
    if (_isPressed == value) return;
    setState(() => _isPressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final shadowColor = theme.brightness == Brightness.dark
        ? tokens.borderAccent.withValues(alpha: 0.40)
        : tokens.borderAccent.withValues(alpha: 0.28);

    return AnimatedScale(
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      scale: _isPressed ? 0.93 : 1,
      child: GestureDetector(
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        onTap: widget.onTap,
        child: Container(
          width: _fabSize,
          height: _fabSize,
          decoration: BoxDecoration(
            color: tokens.borderAccent,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: shadowColor,
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.add_rounded, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}
