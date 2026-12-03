import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/launch_link.dart';
import '../../data/models/portfolio_project.dart';
import '../../shared/cards/glass_panel.dart';
import '../../shared/widgets/reveal_on_visible.dart';
import '../../shared/widgets/section_heading.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({required this.projects, super.key});

  final List<PortfolioProject> projects;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 112),
    child: RevealOnVisible(
      id: 'projects',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'Selected work',
            title: 'Projects with purpose.',
            description: 'A selection of ideas spanning connected applications, analytics, and scalable data systems.',
          ),
          const SizedBox(height: 34),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 850
                  ? 2
                  : constraints.maxWidth > 560
                  ? 2
                  : 1;
              const spacing = 18.0;
              final width =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (final project in projects)
                    SizedBox(
                      width: project.isFeatured ? constraints.maxWidth : width,
                      child: _ProjectCard(project: project),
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

class _ProjectCard extends StatefulWidget {
  const _ProjectCard({required this.project});

  final PortfolioProject project;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final accent = Color(widget.project.accent);
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, _hovered ? -5 : 0, 0),
        child: GlassPanel(
          padding: const EdgeInsets.all(17),
          borderRadius: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.project.isFeatured) ...[
                const _FeaturedBadge(),
                const SizedBox(height: 15),
              ],
              _ProjectPreview(title: widget.project.title, accent: accent),
              const SizedBox(height: 21),
              Text(
                widget.project.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.project.description,
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 12,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 15),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: [
                  for (final technology in widget.project.technologies)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: .1),
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(
                          color: accent.withValues(alpha: .16),
                        ),
                      ),
                      child: Text(
                        technology,
                        style: TextStyle(
                          color: accent,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              const Divider(color: AppColors.border, height: 1),
              const SizedBox(height: 12),
              Row(
                children: [
                  _LinkPlaceholder(
                    icon: FaIcon(
                      FontAwesomeIcons.github,
                      size: 12,
                      color: AppColors.muted,
                    ),
                    label: 'GitHub',
                    url: widget.project.githubUrl,
                  ),
                  const SizedBox(width: 18),
                  _LinkPlaceholder(
                    icon: Icon(
                      Icons.open_in_new_rounded,
                      size: 12,
                      color: AppColors.muted,
                    ),
                    label: widget.project.demoUrl.isEmpty
                        ? 'Live Demo: Coming Soon'
                        : 'Live Demo',
                    url: widget.project.demoUrl,
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.arrow_outward_rounded,
                    size: 15,
                    color: AppColors.muted,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeaturedBadge extends StatelessWidget {
  const _FeaturedBadge();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
    decoration: BoxDecoration(
      color: AppColors.secondary.withValues(alpha: .14),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.secondary.withValues(alpha: .35)),
    ),
    child: const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.auto_awesome_rounded, size: 12, color: AppColors.secondary),
        SizedBox(width: 7),
        Text(
          'FINAL YEAR PROJECT · FYP',
          style: TextStyle(
            color: AppColors.secondary,
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.1,
          ),
        ),
      ],
    ),
  );
}

class _ProjectPreview extends StatelessWidget {
  const _ProjectPreview({required this.title, required this.accent});

  final String title;
  final Color accent;

  @override
  Widget build(BuildContext context) => Container(
    height: 165,
    width: double.infinity,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(13),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          accent.withValues(alpha: .23),
          const Color(0xFF141A27),
          const Color(0xFF0F1722),
        ],
      ),
      border: Border.all(color: accent.withValues(alpha: .18)),
    ),
    child: Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(painter: _PreviewGridPainter(accent)),
        ),
        Positioned(
          right: 24,
          top: 28,
          child: Container(
            width: 92,
            height: 102,
            decoration: BoxDecoration(
              color: const Color(0xFF0B0F19).withValues(alpha: .62),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withValues(alpha: .1)),
              boxShadow: [
                BoxShadow(color: accent.withValues(alpha: .22), blurRadius: 30),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.dashboard_customize_rounded,
                  color: accent,
                  size: 27,
                ),
                const SizedBox(height: 10),
                for (var index = 0; index < 3; index++)
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 3),
                    width: 47 - index * 6,
                    height: 3,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: .38 - index * .07),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 18,
          bottom: 17,
          right: 125,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'PROJECT PREVIEW',
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 8,
                  letterSpacing: 1.8,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _PreviewGridPainter extends CustomPainter {
  const _PreviewGridPainter(this.accent);

  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = accent.withValues(alpha: .07)
      ..strokeWidth = 1;
    for (var x = 0.0; x < size.width; x += 22) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y < size.height; y += 22) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _PreviewGridPainter oldDelegate) =>
      oldDelegate.accent != accent;
}

class _LinkPlaceholder extends StatelessWidget {
  const _LinkPlaceholder({
    required this.icon,
    required this.label,
    required this.url,
  });

  final Widget icon;
  final String label;
  final String url;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: label,
    child: TextButton.icon(
      onPressed: url.isEmpty
          ? null
          : () {
              launchLink(url);
            },
      icon: icon,
      label: Text(label),
      style: TextButton.styleFrom(
        foregroundColor: AppColors.muted,
        padding: EdgeInsets.zero,
        minimumSize: const Size(0, 30),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
      ),
    ),
  );
}
