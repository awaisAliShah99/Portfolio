import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../shared/cards/glass_panel.dart';
import '../../shared/widgets/reveal_on_visible.dart';
import '../../shared/widgets/section_heading.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 112),
    child: RevealOnVisible(
      id: 'about',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'A little about me',
            title: 'Curious by nature.\nEngineer by choice.',
            description: 'Computer Science student passionate about Java, Spring Boot, Flutter, Apache Spark, Big Data, and Software Engineering. Interested in Backend Development, Distributed Systems, Data Engineering, and Mobile Application Development.',
          ),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth > 760;
              final copy = GlassPanel(
                padding: const EdgeInsets.all(30),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Turning complex ideas into clear, reliable software.',
                      style: TextStyle(
                        fontSize: 20,
                        height: 1.4,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -.5,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      'Computer Science student passionate about Java, Spring Boot, Flutter, Apache Spark, Big Data, and Software Engineering. Interested in Backend Development, Distributed Systems, Data Engineering, and Mobile Application Development.',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 14,
                        height: 1.9,
                      ),
                    ),
                  ],
                ),
              );
              final interests = Column(
                children: const [
                  _InterestTile(
                    icon: Icons.account_tree_outlined,
                    title: 'Backend & distributed systems',
                    subtitle: 'Thoughtful APIs. Reliable foundations.',
                    color: AppColors.primary,
                  ),
                  SizedBox(height: 12),
                  _InterestTile(
                    icon: Icons.insights_rounded,
                    title: 'Data engineering',
                    subtitle: 'Making large-scale data useful.',
                    color: AppColors.accent,
                  ),
                  SizedBox(height: 12),
                  _InterestTile(
                    icon: Icons.phone_android_rounded,
                    title: 'Mobile applications',
                    subtitle: 'Useful experiences, on every screen.',
                    color: AppColors.secondary,
                  ),
                ],
              );
              return wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: copy),
                        const SizedBox(width: 18),
                        Expanded(child: interests),
                      ],
                    )
                  : Column(
                      children: [copy, const SizedBox(height: 14), interests],
                    );
            },
          ),
        ],
      ),
    ),
  );
}

class _InterestTile extends StatelessWidget {
  const _InterestTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  @override
  Widget build(BuildContext context) => GlassPanel(
    padding: const EdgeInsets.all(17),
    borderRadius: 16,
    child: Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: color.withValues(alpha: .13),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, size: 19, color: color),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(color: AppColors.muted, fontSize: 10),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
