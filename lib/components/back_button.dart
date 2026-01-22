import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/theme.dart';

/// Terminal-style back button
class TerminalBackButton extends StatefulWidget {
  final String? customRoute;
  final String label;

  const TerminalBackButton({
    super.key,
    this.customRoute,
    this.label = '< back',
  });

  @override
  State<TerminalBackButton> createState() => _TerminalBackButtonState();
}

class _TerminalBackButtonState extends State<TerminalBackButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          if (widget.customRoute != null) {
            context.go(widget.customRoute!);
          } else {
            context.pop();
          }
        },
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 150),
          style: TextStyle(
            fontFamily: 'JetBrains Mono',
            fontSize: 14,
            color: _isHovered ? AppColors.accentTeal : AppColors.accentBlue,
          ),
          child: Text(widget.label),
        ),
      ),
    );
  }
}
