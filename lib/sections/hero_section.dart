import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/portfolio_colors.dart';
import '../widgets/glowing_button.dart';

class HeroSection extends StatelessWidget {
  final GlobalKey projectsKey;
  final GlobalKey contactKey;

  const HeroSection({
    super.key,
    required this.projectsKey,
    required this.contactKey,
  });

  void _scrollToKey(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;

    return Container(
      constraints: BoxConstraints(minHeight: size.height * 0.85),
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Floating badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: PortfolioColors.neonCyan.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: PortfolioColors.neonCyan.withOpacity(0.2),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: PortfolioColors.neonMint,
                      shape: BoxShape.circle,
                    ),
                  ).animate(onPlay: (controller) => controller.repeat())
                   .fadeIn(duration: 500.ms)
                   .fadeOut(delay: 500.ms, duration: 500.ms),
                  const SizedBox(width: 8),
                  Text(
                    'Available for Freelance & Full-time Roles',
                    style: TextStyle(
                      fontFamily: 'Orbitron',
                      fontSize: 12,
                      color: PortfolioColors.neonMint.withOpacity(0.9),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.2, end: 0.0),

            const SizedBox(height: 24),

            // Main Greeting
            Text(
              "Hi, I'm Mohamed Hassan",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: isMobile ? 32 : 56,
                    height: 1.1,
                  ),
            ).animate().fadeIn(delay: 200.ms, duration: 800.ms).slideY(begin: 0.2, end: 0.0),

            const SizedBox(height: 16),

            // Animated Typing Title
            const TypingTitleWidget()
                .animate()
                .fadeIn(delay: 400.ms, duration: 800.ms),

            const SizedBox(height: 24),

            // Summary description
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Text(
                'Results-driven Flutter Mobile Developer with 2+ years of experience building and publishing cross-platform applications for Android and iOS. Strong algorithmic foundation from ICPC competitive programming. Proficient in clean architecture (MVC, MVVM, Bloc), Firebase, RESTful APIs, and SOLID principles.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: isMobile ? 14 : 17,
                      height: 1.6,
                      color: PortfolioColors.textSecondary,
                    ),
              ),
            ).animate().fadeIn(delay: 600.ms, duration: 800.ms),

            const SizedBox(height: 40),

            // Call to action buttons
            Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: [
                GlowingButton(
                  text: 'Explore Work',
                  icon: Icons.grid_view_rounded,
                  onPressed: () => _scrollToKey(projectsKey),
                ),
                GlowingButton(
                  text: 'Contact Me',
                  icon: Icons.send_rounded,
                  isOutline: true,
                  onPressed: () => _scrollToKey(contactKey),
                ),
              ],
            ).animate().fadeIn(delay: 800.ms, duration: 800.ms),
            
            const SizedBox(height: 48),

            // Quick Social Links
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialIcon(FontAwesomeIcons.github, 'https://github.com/MohameHassan139'),
                const SizedBox(width: 24),
                _buildSocialIcon(FontAwesomeIcons.linkedin, 'https://linkedin.com/in/mohamed-hassan-03bb63379'),
                const SizedBox(width: 24),
                _buildSocialIcon(FontAwesomeIcons.envelope, 'mailto:mohassen011@gmail.com'),
                const SizedBox(width: 24),
                _buildSocialIcon(FontAwesomeIcons.phone, 'tel:+201005083126'),
              ],
            ).animate().fadeIn(delay: 1000.ms, duration: 800.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () async {
          final uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          }
        },
        child: Icon(
          icon,
          size: 22,
          color: PortfolioColors.textSecondary,
        ).animate(onPlay: (controller) => controller.repeat(reverse: true))
         .tint(color: PortfolioColors.neonCyan, duration: 2.seconds),
      ),
    );
  }
}

class TypingTitleWidget extends StatefulWidget {
  const TypingTitleWidget({super.key});

  @override
  State<TypingTitleWidget> createState() => _TypingTitleWidgetState();
}

class _TypingTitleWidgetState extends State<TypingTitleWidget> {
  final List<String> _titles = [
    'Flutter Mobile Developer',
    'ICPC Competitive Programmer',
    'Mostaql Freelancer',
    'Clean Architect Enthusiast',
  ];

  int _titleIndex = 0;
  String _currentText = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _startTypingLoop();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _startTypingLoop() async {
    // Yield execution to allow build phase to complete first
    await Future.delayed(Duration.zero);

    const typingSpeed = Duration(milliseconds: 100);
    const deletingSpeed = Duration(milliseconds: 50);
    const pauseBeforeDelete = Duration(seconds: 2);
    const pauseBeforeType = Duration(milliseconds: 500);

    while (mounted) {
      final fullText = _titles[_titleIndex];

      // Typing state
      for (int i = 0; i <= fullText.length; i++) {
        if (!mounted) return;
        setState(() {
          _currentText = fullText.substring(0, i);
        });
        await Future.delayed(typingSpeed);
      }

      // Pause before deleting
      await Future.delayed(pauseBeforeDelete);

      // Deleting state
      for (int i = fullText.length; i >= 0; i--) {
        if (!mounted) return;
        setState(() {
          _currentText = fullText.substring(0, i);
        });
        await Future.delayed(deletingSpeed);
      }

      // Switch to next text and pause briefly
      await Future.delayed(pauseBeforeType);
      if (!mounted) return;
      _titleIndex = (_titleIndex + 1) % _titles.length;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _currentText,
          style: TextStyle(
            color: PortfolioColors.neonCyan,
            fontSize: MediaQuery.of(context).size.width < 768 ? 18 : 28,
            fontWeight: FontWeight.bold,
            fontFamily: 'Orbitron',
            letterSpacing: 1.0,
            shadows: [
              BoxShadow(
                color: PortfolioColors.neonCyan.withOpacity(0.5),
                blurRadius: 10,
              )
            ],
          ),
        ),
        // Blinking cursor
        Text(
          '|',
          style: TextStyle(
            color: PortfolioColors.neonCyan,
            fontSize: MediaQuery.of(context).size.width < 768 ? 18 : 28,
            fontWeight: FontWeight.bold,
          ),
        ).animate(onPlay: (controller) => controller.repeat())
         .fadeIn(duration: 400.ms)
         .fadeOut(duration: 400.ms),
      ],
    );
  }
}
