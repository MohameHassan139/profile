import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/project_model.dart';
import '../theme/portfolio_colors.dart';
import '../widgets/three_d_tilt_widget.dart';
import '../widgets/glass_container.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  String _activeFilter = 'All';
  final List<String> _filters = ['All', 'Featured', 'Architecture', 'Utility'];

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;

    // Filter projects list
    final filteredProjects = projectsList.where((p) {
      if (_activeFilter == 'All') return true;
      return p.category.toLowerCase() == _activeFilter.toLowerCase();
    }).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Row(
            children: [
              Text(
                '04. ',
                style: TextStyle(
                  fontFamily: 'Orbitron',
                  fontSize: isMobile ? 18 : 22,
                  color: PortfolioColors.neonCyan,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'PROJECT SHOWROOM',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontSize: isMobile ? 20 : 24,
                    ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  height: 1.5,
                  color: PortfolioColors.neonCyan.withOpacity(0.2),
                ),
              )
            ],
          ).animate().fadeIn(duration: 600.ms),

          const SizedBox(height: 36),

          // Filters Tab Bar
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _filters.map((filter) {
                final isActive = _activeFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => setState(() => _activeFilter = filter),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: isActive 
                              ? PortfolioColors.neonCyan.withOpacity(0.1) 
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isActive 
                                ? PortfolioColors.neonCyan 
                                : PortfolioColors.textMuted.withOpacity(0.3),
                            width: 1.5,
                          ),
                          boxShadow: isActive
                              ? [
                                  BoxShadow(
                                    color: PortfolioColors.neonCyan.withOpacity(0.2),
                                    blurRadius: 10,
                                    spreadRadius: -2,
                                  )
                                ]
                              : [],
                        ),
                        child: Text(
                          filter,
                          style: TextStyle(
                            fontFamily: 'Orbitron',
                            color: isActive ? Colors.white : PortfolioColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 48),

          // Projects Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredProjects.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: size.width < 600 ? 1 : (size.width < 992 ? 2 : 3),
              crossAxisSpacing: 24,
              mainAxisSpacing: 28,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              final project = filteredProjects[index];
              return ThreeDTiltWidget(
                child: GlassContainer(
                  padding: const EdgeInsets.all(24),
                  hasGlow: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Folder Icon and links top row
                      Row(
                        children: [
                          Icon(
                            Icons.folder_open_rounded,
                            color: PortfolioColors.neonCyan,
                            size: isMobile ? 32 : 40,
                          ),
                          const Spacer(),
                          // Live Indicator
                          if (project.isLive)
                            Container(
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: PortfolioColors.neonMint.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: PortfolioColors.neonMint.withOpacity(0.3)),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: const BoxDecoration(
                                      color: PortfolioColors.neonMint,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  const Text(
                                    'LIVE',
                                    style: TextStyle(
                                      color: PortfolioColors.neonMint,
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Orbitron',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          
                          // Launch Links
                          if (project.githubLink != null)
                            _buildLinkIconButton(FontAwesomeIcons.github, project.githubLink!),
                          if (project.googlePlayLink != null)
                            _buildLinkIconButton(FontAwesomeIcons.googlePlay, project.googlePlayLink!),
                          if (project.appStoreLink != null)
                            _buildLinkIconButton(FontAwesomeIcons.apple, project.appStoreLink!),
                        ],
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Project Title
                      Text(
                        project.title,
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                              color: Colors.white,
                              fontSize: isMobile ? 18 : 22,
                            ),
                      ),
                      
                      const SizedBox(height: 12),
                      
                      // Description
                      Expanded(
                        child: SingleChildScrollView(
                          child: Text(
                            project.description,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  height: 1.5,
                                  color: PortfolioColors.textSecondary,
                                ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Tech Stack Badges
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: project.techStack.map((tech) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: PortfolioColors.bgDarker,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: PortfolioColors.neonIndigo.withOpacity(0.12),
                              ),
                            ),
                            child: Text(
                              tech,
                              style: TextStyle(
                                color: PortfolioColors.textSecondary,
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLinkIconButton(IconData icon, String url) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => _launchUrl(url),
          child: Icon(
            icon,
            size: 20,
            color: PortfolioColors.textSecondary,
          ).animate(onPlay: (controller) => controller.repeat(reverse: true))
           .tint(color: PortfolioColors.neonCyan, duration: 2.seconds),
        ),
      ),
    );
  }
}
