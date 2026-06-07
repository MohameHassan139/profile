import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/portfolio_colors.dart';
import '../widgets/three_d_tag_cloud.dart';
import '../widgets/glass_container.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  final List<String> _tagList = const [
    'Flutter', 'Dart', 'Kotlin', 'Android', 'iOS', 'Bloc', 'Cubit', 
    'GetX', 'Provider', 'MVVM', 'MVC', 'Clean Arch', 'Firebase', 
    'REST API', 'SQLite', 'Dio', 'SOLID', 'Design Patterns', 
    'Git', 'GitHub', 'CI/CD', 'Agile', 'ICPC', 'Algorithms', 
    'Data Structures', 'C++', 'Python', 'ASO'
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 992;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Row(
            children: [
              Text(
                '02. ',
                style: TextStyle(
                  fontFamily: 'Orbitron',
                  fontSize: isMobile ? 18 : 22,
                  color: PortfolioColors.neonCyan,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'TECH SPECTRUM',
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

          // Layout Split
          Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 3D Tag Cloud Sphere (Centered on Mobile, left on desktop)
              if (isMobile) ...[
                Center(
                  child: ThreeDTagCloud(tags: _tagList, radius: 130)
                      .animate()
                      .scale(duration: 600.ms, curve: Curves.easeOutBack),
                ),
                const SizedBox(height: 48),
              ] else ...[
                Expanded(
                  flex: 5,
                  child: Center(
                    child: ThreeDTagCloud(tags: _tagList, radius: 170)
                        .animate()
                        .scale(duration: 600.ms, curve: Curves.easeOutBack),
                  ),
                ),
                const SizedBox(width: 32),
              ],

              // Categorized Skills Directory (Right on desktop, bottom on mobile)
              Expanded(
                flex: isMobile ? 0 : 7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSkillCategory(
                      context,
                      'Mobile Development',
                      ['Flutter', 'Dart', 'Kotlin', 'Responsive UI', 'ASO'],
                    ),
                    const SizedBox(height: 16),
                    _buildSkillCategory(
                      context,
                      'Architecture & State Management',
                      ['Bloc / Cubit', 'GetX', 'Provider', 'MVC / MVVM / Clean Architecture'],
                    ),
                    const SizedBox(height: 16),
                    _buildSkillCategory(
                      context,
                      'Backend & Database',
                      ['REST APIs', 'Firebase', 'SQLite', 'Dio / HTTP', 'Postman'],
                    ),
                    const SizedBox(height: 16),
                    _buildSkillCategory(
                      context,
                      'Engineering Practices & Tools',
                      ['SOLID Principles', 'Design Patterns', 'Unit Testing', 'Git & GitHub', 'CI/CD (Actions)'],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCategory(BuildContext context, String categoryName, List<String> skills) {
    return GlassContainer(
      padding: const EdgeInsets.all(20),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            categoryName,
            style: TextStyle(
              fontFamily: 'Orbitron',
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              shadows: [
                BoxShadow(
                  color: PortfolioColors.neonIndigo.withOpacity(0.3),
                  blurRadius: 6,
                )
              ]
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: skills.map((skill) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: PortfolioColors.neonCyan.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: PortfolioColors.neonCyan.withOpacity(0.15),
                    width: 1.0,
                  ),
                ),
                child: Text(
                  skill,
                  style: TextStyle(
                    color: PortfolioColors.textPrimary.withOpacity(0.95),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
