import 'dart:async';
import 'package:flutter/material.dart';
import '../../constants/theme.dart';
import '../../components/back_button.dart';

/// Terminal typing effect page
class TypingEffectPage extends StatefulWidget {
  const TypingEffectPage({super.key});

  @override
  State<TypingEffectPage> createState() => _TypingEffectPageState();
}

class _TypingEffectPageState extends State<TypingEffectPage> {
  final List<_CommandLine> _lines = [
    _CommandLine(
      command: '\$ whoami',
      output: 'sujal_abhani',
      commandColor: AppColors.primaryText,
      outputColor: AppColors.accentGreen,
    ),
    _CommandLine(
      command: '\$ cat skills.txt',
      output: 'Flutter • Dart • Mobile Architecture',
      commandColor: AppColors.primaryText,
      outputColor: AppColors.accentTeal,
    ),
    _CommandLine(
      command: '\$ echo \$STATUS',
      output: 'Available for hire ✓',
      commandColor: AppColors.primaryText,
      outputColor: AppColors.accentGold,
    ),
    _CommandLine(
      command: '\$ _',
      output: null,
      commandColor: AppColors.primaryText,
      outputColor: null,
    ),
  ];

  int _currentLineIndex = 0;
  int _currentCharIndex = 0;
  bool _showingCommand = true;
  bool _showCursor = true;
  Timer? _typingTimer;
  Timer? _cursorTimer;

  @override
  void initState() {
    super.initState();
    _startTyping();
    _startCursorBlink();
  }

  void _startTyping() {
    _typingTimer = Timer.periodic(const Duration(milliseconds: 80), (timer) {
      if (_currentLineIndex >= _lines.length) {
        timer.cancel();
        return;
      }

      final currentLine = _lines[_currentLineIndex];
      final currentText = _showingCommand
          ? currentLine.command
          : currentLine.output;

      if (currentText == null) {
        timer.cancel();
        return;
      }

      setState(() {
        if (_currentCharIndex < currentText.length) {
          _currentCharIndex++;
        } else {
          // Finished current text
          if (_showingCommand && currentLine.output != null) {
            // Switch to output
            _showingCommand = false;
            _currentCharIndex = 0;
            // Add delay before showing output
            timer.cancel();
            Future.delayed(const Duration(milliseconds: 300), () {
              if (mounted) _startTyping();
            });
          } else {
            // Move to next line
            _currentLineIndex++;
            _currentCharIndex = 0;
            _showingCommand = true;
            // Add delay before next command
            timer.cancel();
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) _startTyping();
            });
          }
        }
      });
    });
  }

  void _startCursorBlink() {
    _cursorTimer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      if (mounted) {
        setState(() {
          _showCursor = !_showCursor;
        });
      }
    });
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    _cursorTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.terminalBg,
      body: Stack(
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.all(40),
              constraints: const BoxConstraints(maxWidth: 700),
              decoration: BoxDecoration(
                color: const Color(0xFF1C1C1E),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Title bar (macOS style)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFF2D2D30),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      ),
                    ),
                    child: Row(
                      children: [
                        // Traffic lights
                        Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF5F56),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFBD2E),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: Color(0xFF27C93F),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const Expanded(
                          child: Text(
                            'sujal@portfolio — zsh',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.secondaryText,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(width: 60), // Balance the traffic lights
                      ],
                    ),
                  ),
                  // Terminal content
                  Container(
                    padding: const EdgeInsets.all(24),
                    constraints: const BoxConstraints(minHeight: 300),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _buildTerminalContent(),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Back button
          const Positioned(
            top: 40,
            left: 40,
            child: TerminalBackButton(customRoute: '/lab', label: '< back'),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildTerminalContent() {
    final widgets = <Widget>[];

    for (int i = 0; i <= _currentLineIndex && i < _lines.length; i++) {
      final line = _lines[i];
      final isCurrentLine = i == _currentLineIndex;

      // Command line
      String commandText;
      if (isCurrentLine && _showingCommand) {
        commandText = line.command.substring(0, _currentCharIndex);
      } else if (i < _currentLineIndex || !_showingCommand) {
        commandText = line.command;
      } else {
        commandText = '';
      }

      widgets.add(
        Row(
          children: [
            Text(
              commandText,
              style: TextStyle(
                color: line.commandColor,
                fontSize: 15,
                height: 1.6,
              ),
            ),
            if (isCurrentLine && _showingCommand && _showCursor)
              Text(
                '█',
                style: TextStyle(
                  color: AppColors.accentGreen.withValues(alpha: 0.8),
                  fontSize: 15,
                ),
              ),
          ],
        ),
      );

      // Output line (if any)
      if (line.output != null && (i < _currentLineIndex || !_showingCommand)) {
        String outputText;
        if (isCurrentLine && !_showingCommand) {
          outputText = line.output!.substring(0, _currentCharIndex);
        } else if (i < _currentLineIndex) {
          outputText = line.output!;
        } else {
          outputText = '';
        }

        widgets.add(
          Row(
            children: [
              Text(
                outputText,
                style: TextStyle(
                  color: line.outputColor,
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
              if (isCurrentLine && !_showingCommand && _showCursor)
                Text(
                  '█',
                  style: TextStyle(
                    color: AppColors.accentGreen.withValues(alpha: 0.8),
                    fontSize: 15,
                  ),
                ),
            ],
          ),
        );
        widgets.add(const SizedBox(height: 8));
      }
    }

    return widgets;
  }
}

class _CommandLine {
  final String command;
  final String? output;
  final Color commandColor;
  final Color? outputColor;

  _CommandLine({
    required this.command,
    this.output,
    required this.commandColor,
    this.outputColor,
  });
}
