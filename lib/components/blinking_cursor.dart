import 'package:flutter/material.dart';
import '../constants/theme.dart';

/// Blinking terminal cursor animation
class BlinkingCursor extends StatefulWidget {
  final Color? color;
  final double fontSize;

  const BlinkingCursor({super.key, this.color, this.fontSize = 14});

  @override
  State<BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<BlinkingCursor>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.2, end: 0.8).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Opacity(
          opacity: _animation.value,
          child: Text(
            '█',
            style: TextStyle(
              color: widget.color ?? AppColors.secondaryText,
              fontSize: widget.fontSize,
            ),
          ),
        );
      },
    );
  }
}
