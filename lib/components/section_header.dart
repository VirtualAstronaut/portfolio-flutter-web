import 'package:flutter/material.dart';
import '../constants/theme.dart';

/// Terminal-style section header with ">" prompt and title
class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, top: 30),
      child: Row(
        children: [
          const Text(
            '>',
            style: TextStyle(
              color: AppColors.accentGreen,
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.accentGold,
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
