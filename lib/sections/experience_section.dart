import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/portfolio_colors.dart';
import '../widgets/glass_container.dart';

class ExperienceItem {
  final String role;
  final String company;
  final String duration;
  final List<String> details;
  final List<String> tags;

  ExperienceItem({
    required this.role,
    required this.company,
    required this.duration,
    required this.details,
    required this.tags,
  });
}

class ExperienceSection extends StatelessWidget {
  ExperienceSection({super.key});

  final List<ExperienceItem> _experiences = [
    ExperienceItem(
      role: 'Freelance Mobile Developer',
      company: 'Mostaql.com (مستقل) • Jan 2024 – Present',
      duration: 'Present',
      details: [
        'Delivered 6+ Flutter apps; configured CI/CD via GitHub Actions, cutting release deployment time by ~40%.',
        'Published "Saboba" (OLX-style buy/sell marketplace) on Google Play and App Store — reaching 1,000+ installs with a 4.5-star rating.',
        'Architected 3+ apps with MVVM/Bloc; reduced post-release bug rates by ~30% via robust unit testing and peer code reviews.',
        'Integrated payment gateways (Paymob), Firebase, push notifications, and complex REST APIs; applied App Store Optimization (ASO) best practices to boost store visibility.',
        'Owned full delivery cycle: design review → coding → testing → CI/CD pipeline → App Store & Play Store submission.',
      ],
      tags: ['Flutter', 'Bloc', 'CI/CD', 'Paymob', 'Firebase', 'ASO'],
    ),
    ExperienceItem(
      role: 'Mobile Developer Intern',
      company: 'Intern2Grow • Aug 2023 – Oct 2023',
      duration: '3 Months',
      details: [
        'Completed a virtual mobile development internship program focusing on Flutter cross-platform architecture.',
        'Successfully built and delivered 3 projects covering complex state management, REST API integration, and rendering optimization.',
        'Earned official certification and recognition for outstanding performance and cohort-leading project deliveries.',
      ],
      tags: ['Flutter', 'Dart', 'API Integration', 'State Management'],
    ),
    ExperienceItem(
      role: 'Volunteer Teaching Assistant – Flutter Development',
      company: 'ICPC Minya University Community • 2022 – 2023',
      duration: '1 Year',
      details: [
        'Mentored 20+ junior students in Flutter basics, state management systems, and Git workflows during community workshops.',
        'Organized and presented 3 coding sessions focusing on clean architecture patterns and SOLID principles, directly improving code quality for contest submissions.',
      ],
      tags: ['Mentoring', 'Clean Architecture', 'SOLID Principles', 'Git'],
    ),
    ExperienceItem(
      role: 'Competitive Programmer',
      company: 'ICPC Minya University Community • Nov 2021 – May 2023',
      duration: '1 yr 7 mo',
      details: [
        'Mastered graph theory, dynamic programming, and computational geometry; applied rigorous algorithmic thinking to Flutter performance profiling and Riverpod state configurations.',
        'Collaborated in a 3-person team to solve 200+ contest problems, refining communication, quick time management, and cross-functional team debugging under strict deadlines.',
      ],
      tags: ['Data Structures', 'Algorithms', 'Teamwork', 'C++ / Python'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Row(
            children: [
              Text(
                '03. ',
                style: TextStyle(
                  fontFamily: 'Orbitron',
                  fontSize: isMobile ? 18 : 22,
                  color: PortfolioColors.neonCyan,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'CAREER TIMELINE',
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

          const SizedBox(height: 48),

          // Timeline List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _experiences.length,
            itemBuilder: (context, index) {
              final exp = _experiences[index];
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Timeline indicator column
                    Column(
                      children: [
                        // Timeline Dot
                        Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            color: PortfolioColors.neonCyan,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 2.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: PortfolioColors.neonCyan.withOpacity(0.6),
                                blurRadius: 8,
                                spreadRadius: 1,
                              )
                            ],
                          ),
                        ),
                        // Timeline Line
                        if (index < _experiences.length - 1)
                          Expanded(
                            child: Container(
                              width: 2.0,
                              color: PortfolioColors.neonCyan.withOpacity(0.25),
                            ),
                          )
                        else
                          const SizedBox(height: 24), // spacing at bottom
                      ],
                    ),
                    const SizedBox(width: 20),
                    
                    // Card Content
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 32),
                        child: GlassContainer(
                          padding: const EdgeInsets.all(24),
                          hasGlow: true,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Header
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          exp.role,
                                          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                                color: Colors.white,
                                                fontSize: isMobile ? 16 : 20,
                                              ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          exp.company,
                                          style: TextStyle(
                                            color: PortfolioColors.neonCyan,
                                            fontSize: isMobile ? 12 : 14,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Orbitron',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Floating duration badge
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: PortfolioColors.neonIndigo.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: PortfolioColors.neonIndigo.withOpacity(0.25),
                                      ),
                                    ),
                                    child: Text(
                                      exp.duration,
                                      style: TextStyle(
                                        color: PortfolioColors.neonIndigo,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Orbitron',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(height: 24),
                              
                              // Bullet list
                              ...exp.details.map((detail) => Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Padding(
                                          padding: EdgeInsets.only(top: 5.5),
                                          child: Icon(
                                            Icons.arrow_forward_rounded,
                                            color: PortfolioColors.neonCyan,
                                            size: 11,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            detail,
                                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                  height: 1.5,
                                                  color: PortfolioColors.textSecondary,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )),
                              
                              const SizedBox(height: 16),
                              
                              // Tags footer
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: exp.tags.map((tag) => Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: PortfolioColors.neonIndigo.withOpacity(0.05),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: PortfolioColors.neonIndigo.withOpacity(0.15),
                                        ),
                                      ),
                                      child: Text(
                                        tag,
                                        style: TextStyle(
                                          color: PortfolioColors.neonIndigo.withOpacity(0.9),
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    )).toList(),
                              )
                            ],
                          ),
                        ).animate().fadeIn(duration: 600.ms).slideX(begin: 0.05, end: 0.0),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
