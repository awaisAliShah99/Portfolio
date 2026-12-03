import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/launch_link.dart';
import '../../shared/buttons/action_button.dart';
import '../../shared/cards/glass_panel.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    required this.onNavigate,
    required this.resumeAvailable,
    required this.profileAvailable,
    super.key,
  });

  final ValueChanged<String> onNavigate;
  final bool resumeAvailable;
  final bool profileAvailable;

  Future<void> _openResume() async {
    final uri = Uri.base.resolve('assets/${AppConstants.resumeAsset}');
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched) throw StateError('Could not open the resume.');
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final narrow = constraints.maxWidth < 760;
      return Padding(
        padding: EdgeInsets.only(top: narrow ? 58 : 100, bottom: 92),
        child: narrow
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HeroCopy(
                    onNavigate: onNavigate,
                    resumeAvailable: resumeAvailable,
                    openResume: _openResume,
                  ),
                  const SizedBox(height: 54),
                  _PortraitCard(
                    width: constraints.maxWidth < 390
                        ? constraints.maxWidth
                        : 390,
                    profileAvailable: profileAvailable,
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 6,
                    child: _HeroCopy(
                      onNavigate: onNavigate,
                      resumeAvailable: resumeAvailable,
                      openResume: _openResume,
                    ),
                  ),
                  const SizedBox(width: 68),
                  Expanded(
                    flex: 5,
                    child: _PortraitCard(
                      width: 390,
                      profileAvailable: profileAvailable,
                    ),
                  ),
                ],
              ),
      );
    },
  );
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.onNavigate,
    required this.resumeAvailable,
    required this.openResume,
  });

  final ValueChanged<String> onNavigate;
  final bool resumeAvailable;
  final VoidCallback openResume;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.accent.withValues(alpha: .08),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.accent.withValues(alpha: .2)),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.circle, size: 7, color: AppColors.accent),
            SizedBox(width: 8),
            Text(
              'COMPUTER SCIENCE STUDENT',
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 500.ms).slideX(begin: -.08),
      const SizedBox(height: 27),
      Text(
        'Building systems\nthat scale, and\nexperiences that feel.',
        style: Theme.of(context).textTheme.displaySmall?.copyWith(
          fontSize: MediaQuery.sizeOf(context).width < 420 ? 40 : 52,
          height: 1.08,
          fontWeight: FontWeight.w800,
          letterSpacing: -2.7,
        ),
      ).animate().fadeIn(delay: 100.ms, duration: 700.ms).slideY(begin: .12),
      const SizedBox(height: 18),
      Wrap(
        spacing: 4,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const Text(
            'I work across ',
            style: TextStyle(color: AppColors.muted, fontSize: 15),
          ),
          AnimatedTextKit(
            repeatForever: true,
            pause: const Duration(milliseconds: 900),
            animatedTexts: [
              for (final role in [
                'Java Backend Developer',
                'Spring Boot Developer',
                'Flutter Developer',
              ])
                TypewriterAnimatedText(
                  role,
                  speed: const Duration(milliseconds: 55),
                  textStyle: const TextStyle(
                    color: AppColors.text,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
            ],
          ),
        ],
      ).animate().fadeIn(delay: 260.ms),
      const SizedBox(height: 17),
      ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 545),
        child: Text(
          'Building Scalable Backend Systems, Mobile Applications, and Data-Driven Solutions.',
          style: TextStyle(color: AppColors.muted, fontSize: 15, height: 1.8),
        ),
      ).animate().fadeIn(delay: 330.ms),
      const SizedBox(height: 28),
      Wrap(
        spacing: 11,
        runSpacing: 11,
        children: [
          ActionButton(
            label: 'Explore my work',
            icon: Icons.arrow_downward_rounded,
            primary: true,
            onPressed: () => onNavigate('projects'),
          ),
          ActionButton(
            label: resumeAvailable ? 'Download Resume' : 'Resume - Coming Soon',
            icon: resumeAvailable
                ? Icons.download_rounded
                : Icons.hourglass_empty_rounded,
            enabled: resumeAvailable,
            onPressed: resumeAvailable ? openResume : null,
          ),
        ],
      ).animate().fadeIn(delay: 420.ms).slideY(begin: .15),
      const SizedBox(height: 29),
      Wrap(
        spacing: 22,
        runSpacing: 10,
        children: [
          _SocialLink(
            icon: const FaIcon(
              FontAwesomeIcons.github,
              size: 14,
              color: AppColors.muted,
            ),
            label: 'GitHub',
            url: AppConstants.githubUrl,
          ),
          _SocialLink(
            icon: const FaIcon(
              FontAwesomeIcons.linkedinIn,
              size: 14,
              color: AppColors.muted,
            ),
            label: 'LinkedIn',
            url: AppConstants.linkedInUrl,
          ),
        ],
      ).animate().fadeIn(delay: 520.ms),
    ],
  );
}

class _SocialLink extends StatelessWidget {
  const _SocialLink({
    required this.icon,
    required this.label,
    required this.url,
  });

  final Widget icon;
  final String label;
  final String url;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: url.isEmpty ? 'Profile link will be added later' : label,
    child: InkWell(
      onTap: url.isEmpty ? null : () => launchLink(url),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            icon,
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _PortraitCard extends StatelessWidget {
  const _PortraitCard({required this.width, required this.profileAvailable});

  final double width;
  final bool profileAvailable;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    height: width * 1.08,
    child: Stack(
      alignment: Alignment.center,
      children: [
        Container(
              width: 315,
              height: 315,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: .28),
                    blurRadius: 100,
                    spreadRadius: 15,
                  ),
                ],
              ),
            )
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .scale(
              begin: const Offset(.92, .92),
              end: const Offset(1.05, 1.05),
              duration: 2400.ms,
            ),
        GlassPanel(
              padding: const EdgeInsets.all(14),
              borderRadius: 32,
              child: SizedBox(
                width: width * .69,
                height: width * .82,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(23),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF252452),
                              Color(0xFF111827),
                              Color(0xFF13323B),
                            ],
                          ),
                        ),
                      ),
                      if (profileAvailable)
                        Image.asset(
                          AppConstants.imageAsset,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const _ProfilePlaceholder(),
                        )
                      else
                        const _ProfilePlaceholder(),
                      const Align(
                        alignment: Alignment.bottomCenter,
                        child: _ProfileCaption(),
                      ),
                    ],
                  ),
                ),
              ),
            )
            .animate()
            .fadeIn(delay: 220.ms, duration: 800.ms)
            .scale(
              begin: const Offset(.9, .9),
              duration: 800.ms,
              curve: Curves.easeOutBack,
            ),
        Positioned(
          top: width * .07,
          right: width * .02,
          child:
              _FloatingTag(
                    icon: Icons.code_rounded,
                    label: 'Backend',
                    color: AppColors.primary,
                  )
                  .animate(
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .moveY(begin: -5, end: 5, duration: 1800.ms),
        ),
        Positioned(
          bottom: width * .11,
          left: 0,
          child:
              _FloatingTag(
                    icon: Icons.bolt_rounded,
                    label: 'Data + Mobile',
                    color: AppColors.accent,
                  )
                  .animate(
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .moveY(begin: 5, end: -5, duration: 2100.ms),
        ),
      ],
    ),
  );
}

class _ProfilePlaceholder extends StatelessWidget {
  const _ProfilePlaceholder();

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF29275A), Color(0xFF101722), Color(0xFF14323B)],
      ),
    ),
    child: Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          top: 35,
          right: 32,
          child: Icon(
            Icons.add,
            size: 24,
            color: Colors.white.withValues(alpha: .18),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 94,
              height: 94,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: .08),
                border: Border.all(color: Colors.white.withValues(alpha: .2)),
              ),
              child: const Text(
                'AS',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'PROFILE PHOTO',
              style: TextStyle(
                color: AppColors.muted,
                fontSize: 9,
                letterSpacing: 2,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'assets/images/profile.jpg',
              style: TextStyle(color: AppColors.muted, fontSize: 8),
            ),
          ],
        ),
      ],
    ),
  );
}

class _ProfileCaption extends StatelessWidget {
  const _ProfileCaption();

  @override
  Widget build(BuildContext context) => Container(
    height: 90,
    padding: const EdgeInsets.fromLTRB(19, 34, 19, 14),
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.transparent, Color(0xDD0B0F19)],
      ),
    ),
    child: const Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Icon(Icons.auto_awesome, color: AppColors.accent, size: 16),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            'Thoughtful engineering',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    ),
  );
}

class _FloatingTag extends StatelessWidget {
  const _FloatingTag({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => GlassPanel(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
    borderRadius: 14,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    ),
  );
}
