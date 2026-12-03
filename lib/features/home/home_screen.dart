import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../data/repositories/portfolio_repository.dart';
import '../../shared/widgets/particles_background.dart';
import '../../shared/widgets/portfolio_navbar.dart';
import '../about/about_section.dart';
import '../contact/contact_section.dart';
import '../education/education_section.dart';
import '../projects/projects_section.dart';
import '../skills/skills_section.dart';
import 'hero_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    ],
  );

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  final _sectionKeys = {
    'hero': GlobalKey(),
    'about': GlobalKey(),
    'skills': GlobalKey(),
    'projects': GlobalKey(),
    'education': GlobalKey(),
    'contact': GlobalKey(),
  };
  final _repository = const PortfolioRepository();
  bool _resumeAvailable = false;
  bool _profileAvailable = false;

  @override
  void initState() {
    super.initState();
    _checkAssets();
  }

  Future<void> _checkAssets() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    if (!mounted) return;
    final assets = manifest.listAssets().toSet();
    setState(() {
      _profileAvailable = assets.contains(AppConstants.imageAsset);
      _resumeAvailable = assets.contains(AppConstants.resumeAsset);
    });
  }

  void _navigateTo(String section) {
    final context = _sectionKeys[section]?.currentContext;
    if (context == null) return;
    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
      alignment: section == 'hero' ? 0 : .04,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              const Positioned.fill(child: ParticlesBackground()),
              Column(
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1200),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: PortfolioNavbar(onNavigate: _navigateTo),
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1200),
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 28),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                HeroSection(
                                  key: _sectionKeys['hero'],
                                  onNavigate: _navigateTo,
                                  resumeAvailable: _resumeAvailable,
                                  profileAvailable: _profileAvailable,
                                ),
                                AboutSection(key: _sectionKeys['about']),
                                SkillsSection(
                                  key: _sectionKeys['skills'],
                                  skills: _repository.skills,
                                ),
                                ProjectsSection(
                                  key: _sectionKeys['projects'],
                                  projects: _repository.projects,
                                ),
                                EducationSection(
                                  key: _sectionKeys['education'],
                                ),
                                ContactSection(
                                  key: _sectionKeys['contact'],
                                ),
                                const _Footer(),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 28),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            const name = Text(
              'AWAIS ALI SHAH',
              style: TextStyle(
                color: AppColors.muted,
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.8,
              ),
            );
            const note = Text(
              'Designed with intention.',
              style: TextStyle(color: AppColors.muted, fontSize: 11),
            );
            return constraints.maxWidth < 480
                ? const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [name, SizedBox(height: 8), note],
                  )
                : const Row(
                    children: [name, Spacer(), note],
                  );
          },
        ),
      );
}
