import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/theme.dart';

/// Project card with hover effects and terminal styling
class ProjectCard extends StatefulWidget {
  final String title;
  final String? location;
  final String description;
  final List<String> features;
  final String url;

  const ProjectCard({
    super.key,
    required this.title,
    this.location,
    required this.description,
    required this.features,
    required this.url,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  Future<void> _launchUrl() async {
    final uri = Uri.parse(widget.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 24),
        padding: const EdgeInsets.only(left: 16),
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              color: _isHovered
                  ? AppColors.accentBlue
                  : AppColors.terminalBorder,
              width: 2,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title row
            Row(
              children: [
                const Text(
                  '::',
                  style: TextStyle(
                    color: AppColors.accentPurple,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  widget.title,
                  style: const TextStyle(
                    color: AppColors.accentGreen,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                if (widget.location != null) ...[
                  const SizedBox(width: 8),
                  Text(
                    '(${widget.location})',
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 13,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            // Description
            Text(
              widget.description,
              style: const TextStyle(
                color: AppColors.accentTeal,
                fontStyle: FontStyle.italic,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 10),
            // Features
            ...widget.features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '—',
                      style: TextStyle(color: AppColors.dimText, fontSize: 13),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        feature,
                        style: const TextStyle(
                          color: AppColors.primaryText,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            // URL
            GestureDetector(
              onTap: _launchUrl,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: Text(
                  widget.url,
                  style: TextStyle(
                    color: _isHovered
                        ? AppColors.accentTeal
                        : AppColors.accentBlue,
                    fontSize: 12,
                    decoration: TextDecoration.underline,
                    decorationColor: _isHovered
                        ? AppColors.accentTeal
                        : AppColors.accentBlue,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
