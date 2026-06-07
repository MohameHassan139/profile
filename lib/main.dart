import 'package:flutter/material.dart';
import 'sections/hero_section.dart';
import 'sections/terminal_section.dart';
import 'sections/skills_section.dart';
import 'sections/experience_section.dart';
import 'sections/projects_section.dart';
import 'sections/certifications_section.dart';
import 'sections/contact_section.dart';
import 'theme/portfolio_theme.dart';
import 'theme/portfolio_colors.dart';
import 'widgets/custom_nav_bar.dart';
import 'widgets/three_d_particle_bg.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mohamed Hassan — Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: PortfolioTheme.darkTheme,
      home: const PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final ScrollController _scrollController = ScrollController();
  String _activeSection = 'Hero';

  // Section keys for scroll-to navigation
  final GlobalKey _heroKey          = GlobalKey();
  final GlobalKey _terminalKey      = GlobalKey();
  final GlobalKey _skillsKey        = GlobalKey();
  final GlobalKey _experienceKey    = GlobalKey();
  final GlobalKey _projectsKey      = GlobalKey();
  final GlobalKey _certificationsKey = GlobalKey();
  final GlobalKey _contactKey       = GlobalKey();

  late final Map<String, GlobalKey> _sectionKeys;

  @override
  void initState() {
    super.initState();
    _sectionKeys = {
      'Hero':           _heroKey,
      'Terminal':       _terminalKey,
      'Skills':         _skillsKey,
      'Experience':     _experienceKey,
      'Projects':       _projectsKey,
      'Certifications': _certificationsKey,
      'Contact':        _contactKey,
    };

    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    for (final entry in _sectionKeys.entries) {
      final ctx = entry.value.currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null) continue;
      final pos = box.localToGlobal(Offset.zero);
      // Mark as active when the section top crosses the upper third of the screen
      if (pos.dy <= MediaQuery.of(context).size.height * 0.4 &&
          pos.dy > -box.size.height * 0.7) {
        if (_activeSection != entry.key) {
          setState(() => _activeSection = entry.key);
        }
        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PortfolioColors.bgDarker,
      body: Stack(
        children: [
          // ── Animated particle background ──────────────────────────────
          const Positioned.fill(child: ThreeDParticleBg()),

          // ── Scrollable content ────────────────────────────────────────
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              // Sticky nav bar
              SliverPersistentHeader(
                pinned: true,
                delegate: _NavBarDelegate(
                  sectionKeys: _sectionKeys,
                  activeSection: _activeSection,
                ),
              ),

              SliverList(
                delegate: SliverChildListDelegate([
                  KeyedSubtree(
                    key: _heroKey,
                    child: HeroSection(
                      projectsKey: _projectsKey,
                      contactKey: _contactKey,
                    ),
                  ),
                  KeyedSubtree(
                    key: _terminalKey,
                    child: const TerminalSection(),
                  ),
                  KeyedSubtree(
                    key: _skillsKey,
                    child: const SkillsSection(),
                  ),
                  KeyedSubtree(
                    key: _experienceKey,
                    child: ExperienceSection(),
                  ),
                  KeyedSubtree(
                    key: _projectsKey,
                    child: const ProjectsSection(),
                  ),
                  KeyedSubtree(
                    key: _certificationsKey,
                    child: const CertificationsSection(),
                  ),
                  KeyedSubtree(
                    key: _contactKey,
                    child: const ContactSection(),
                  ),
                ]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Persistent header delegate for the sticky nav bar ─────────────────────────
class _NavBarDelegate extends SliverPersistentHeaderDelegate {
  final Map<String, GlobalKey> sectionKeys;
  final String activeSection;

  _NavBarDelegate({required this.sectionKeys, required this.activeSection});

  @override
  double get minExtent => 80;

  @override
  double get maxExtent => 80;

  @override
  bool shouldRebuild(_NavBarDelegate old) =>
      old.activeSection != activeSection;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return CustomNavBar(
      sectionKeys: sectionKeys,
      activeSection: activeSection,
    );
  }
}
