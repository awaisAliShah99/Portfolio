import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../data/models/skill.dart';
import '../../shared/cards/glass_panel.dart';
import '../../shared/widgets/reveal_on_visible.dart';
import '../../shared/widgets/section_heading.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({required this.skills, super.key});

  final List<Skill> skills;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 112),
        child: RevealOnVisible(
          id: 'skills',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeading(
                eyebrow: 'The toolkit',
                title: 'Skills & technologies',
                description:
                    'A growing toolkit for building across backend, mobile, data, and developer infrastructure.',
              ),
              const SizedBox(height: 32),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth > 940
                      ? 4
                      : constraints.maxWidth > 600
                          ? 3
                          : constraints.maxWidth > 400
                              ? 2
                              : 1;
                  const spacing = 12.0;
                  final width =
                      (constraints.maxWidth - spacing * (columns - 1)) /
                          columns;
                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (final skill in skills)
                        SizedBox(
                          width: width,
                          child: _SkillCard(skill: skill),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      );
}

class _SkillCard extends StatefulWidget {
  const _SkillCard({required this.skill});

  final Skill skill;

  @override
  State<_SkillCard> createState() => _SkillCardState();
}

class _SkillCardState extends State<_SkillCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) => MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
          child: GlassPanel(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
            borderRadius: 16,
            child: Row(
              children: [
                Icon(
                  widget.skill.icon,
                  size: 19,
                  color: _hovered ? AppColors.accent : AppColors.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.skill.name,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  widget.skill.group,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
