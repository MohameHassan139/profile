import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/portfolio_colors.dart';
import '../widgets/terminal_cli_widget.dart';
import '../widgets/glass_container.dart';

class TerminalSection extends StatelessWidget {
  const TerminalSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 992;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Row(
            children: [
              Text(
                '01. ',
                style: TextStyle(
                  fontFamily: 'Orbitron',
                  fontSize: isMobile ? 18 : 22,
                  color: PortfolioColors.neonCyan,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'ICPC ALGORITHMIC SHELL',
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

          // Content Layout
          Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Text description on the left
              Expanded(
                flex: isMobile ? 0 : 5,
                child: Padding(
                  padding: EdgeInsets.only(right: isMobile ? 0 : 32, bottom: isMobile ? 32 : 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Algorithmic Thinking & Optimization',
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                              color: Colors.white,
                              fontSize: isMobile ? 18 : 22,
                            ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'During my 1 year and 7 months training as a Competitive Programmer in the ICPC Minya University Community, I solved 200+ contest problems under strict deadlines, mastering:',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      _buildBulletPoint(context, 'Graph Theory & Networks (Dijkstra, MST, Flows)'),
                      _buildBulletPoint(context, 'Dynamic Programming & Memoization state machines'),
                      _buildBulletPoint(context, 'Computational Geometry (Sweep-lines, Convex Hull)'),
                      _buildBulletPoint(context, 'Advanced Data Structures (Segment Trees, Priority Heaps)'),
                      const SizedBox(height: 20),
                      Text(
                        'I apply this exact algorithmic foundation to optimize Flutter app rendering cycles, model parsing, and local databases (Hive/SQLite) for maximum execution speed.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontStyle: FontStyle.italic,
                              color: PortfolioColors.textSecondary,
                            ),
                      ),
                      const SizedBox(height: 24),
                      // Tip label
                      GlassContainer(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        borderRadius: 12,
                        borderColor: PortfolioColors.neonAmber.withOpacity(0.3),
                        child: Row(
                          children: [
                            const Icon(Icons.lightbulb_outline_rounded, color: PortfolioColors.neonAmber, size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Pro-Tip: Click inside the terminal on the right and type "solve_contest_problem" or "skills" to see live calculations.',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: PortfolioColors.neonAmber,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),

              // Terminal CLI on the right
              Expanded(
                flex: isMobile ? 0 : 6,
                child: SizedBox(
                  height: 380,
                  child: const TerminalCliWidget().animate().fadeIn(delay: 200.ms, duration: 800.ms),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildBulletPoint(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6.0),
            child: Icon(
              Icons.arrow_forward_ios_rounded,
              color: PortfolioColors.neonCyan,
              size: 10,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withOpacity(0.9),
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
