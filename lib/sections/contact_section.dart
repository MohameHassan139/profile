import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/portfolio_colors.dart';
import '../widgets/glass_container.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  String _copiedType = ''; // 'email' or 'phone' or ''

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void _copyToClipboard(String text, String type) {
    Clipboard.setData(ClipboardData(text: text));
    setState(() {
      _copiedType = type;
    });
    
    // Clear feedback text after 2 seconds
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _copiedType = '';
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Section Title
          Text(
            'GET IN TOUCH',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: isMobile ? 24 : 32,
                  letterSpacing: 2.0,
                ),
          ).animate().fadeIn(duration: 600.ms),
          
          const SizedBox(height: 12),
          
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: Text(
              "I am actively looking for new opportunities. Whether you want to discuss a project, need a custom mobile application, or just want to connect, feel free to drop me a message!",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: PortfolioColors.textSecondary,
                  ),
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 600.ms),

          const SizedBox(height: 48),

          // Contact Cards Grid
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              // Email Card
              _buildContactCard(
                context,
                title: 'Email Address',
                value: 'mohassen011@gmail.com',
                icon: Icons.alternate_email_rounded,
                actionLabel: _copiedType == 'email' ? 'Copied!' : 'Copy',
                actionIcon: _copiedType == 'email' ? Icons.check_circle_rounded : Icons.copy_all_rounded,
                actionColor: _copiedType == 'email' ? PortfolioColors.neonMint : PortfolioColors.neonCyan,
                onTap: () => _copyToClipboard('mohassen011@gmail.com', 'email'),
                onDoubleTap: () => _launchUrl('mailto:mohassen011@gmail.com'),
              ),
              
              // Mobile Card
              _buildContactCard(
                context,
                title: 'Mobile Number',
                value: '+20 100 508 3126',
                icon: Icons.phone_android_rounded,
                actionLabel: _copiedType == 'phone' ? 'Copied!' : 'Copy',
                actionIcon: _copiedType == 'phone' ? Icons.check_circle_rounded : Icons.copy_all_rounded,
                actionColor: _copiedType == 'phone' ? PortfolioColors.neonMint : PortfolioColors.neonCyan,
                onTap: () => _copyToClipboard('01005083126', 'phone'),
                onDoubleTap: () => _launchUrl('tel:+201005083126'),
              ),
              
              // Location Card
              _buildContactCard(
                context,
                title: 'Location',
                value: 'Minya, Egypt',
                icon: Icons.location_on_rounded,
                actionLabel: 'Open Map',
                actionIcon: Icons.map_rounded,
                actionColor: PortfolioColors.neonIndigo,
                onTap: () => _launchUrl('https://maps.google.com/?q=Minya,Egypt'),
              ),
            ],
          ).animate().fadeIn(delay: 400.ms, duration: 800.ms),

          const SizedBox(height: 64),

          // Bottom Footer Socials
          const Divider(),
          const SizedBox(height: 24),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildFooterSocialButton(FontAwesomeIcons.github, 'https://github.com/MohameHassan139'),
              const SizedBox(width: 24),
              _buildFooterSocialButton(FontAwesomeIcons.linkedin, 'https://linkedin.com/in/mohamed-hassan-03bb63379'),
              const SizedBox(width: 24),
              _buildFooterSocialButton(FontAwesomeIcons.globe, 'https://mohamehassan139.github.io/web_app/'),
            ],
          ),
          
          const SizedBox(height: 24),
          
          Text(
            'Designed & Built by Mohamed Hassan © 2026',
            style: TextStyle(
              color: PortfolioColors.textMuted,
              fontSize: 12,
              fontFamily: 'Orbitron',
              letterSpacing: 0.5,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildContactCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required String actionLabel,
    required IconData actionIcon,
    required Color actionColor,
    required VoidCallback onTap,
    VoidCallback? onDoubleTap,
  }) {
    return GlassContainer(
      width: 280,
      padding: const EdgeInsets.all(24),
      hasGlow: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: PortfolioColors.neonIndigo, size: 36),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
              fontFamily: 'Orbitron',
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onDoubleTap: onDoubleTap,
            child: Text(
              value,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: PortfolioColors.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Action Button
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: onTap,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: actionColor.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: actionColor.withOpacity(0.35)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(actionIcon, color: actionColor, size: 13),
                    const SizedBox(width: 6),
                    Text(
                      actionLabel,
                      style: TextStyle(
                        color: actionColor,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Orbitron',
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterSocialButton(IconData icon, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _launchUrl(url),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: PortfolioColors.neonCyan.withOpacity(0.15),
              width: 1.0,
            ),
            color: PortfolioColors.bgGlass,
          ),
          child: Icon(
            icon,
            size: 18,
            color: PortfolioColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
