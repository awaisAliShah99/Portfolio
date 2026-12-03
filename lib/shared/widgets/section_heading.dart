import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/app_constants.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    required this.eyebrow,
    required this.title,
    this.description,
    super.key,
  });

  final String eyebrow;
  final String title;
  final String? description;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            eyebrow.toUpperCase(),
            style: const TextStyle(
              color: AppColors.accent,
              fontSize: 11,
              letterSpacing: 2.4,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 13),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.5,
                ),
          ),
          if (description != null) ...[
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Text(
                description!,
                style: const TextStyle(
                  color: AppColors.muted,
                  height: 1.8,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ],
      ).animate().fadeIn(duration: 500.ms).slideY(begin: .12);
}
