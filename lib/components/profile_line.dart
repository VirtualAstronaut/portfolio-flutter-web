import 'package:flutter/material.dart';
import '../constants/theme.dart';

/// A single profile key-value line in terminal style
class ProfileLine extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isHighlighted;

  const ProfileLine({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.secondaryText,
                fontSize: 14,
              ),
            ),
          ),
          const Text(
            ':',
            style: TextStyle(color: AppColors.dimText, fontSize: 14),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color:
                    valueColor ??
                    (isHighlighted
                        ? AppColors.accentTeal
                        : AppColors.primaryText),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
