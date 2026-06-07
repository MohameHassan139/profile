import 'package:flutter/material.dart';
import '../theme/portfolio_colors.dart';
import 'glass_container.dart';

class CustomNavBar extends StatelessWidget {
  final Map<String, GlobalKey> sectionKeys;
  final String activeSection;

  const CustomNavBar({
    super.key,
    required this.sectionKeys,
    required this.activeSection,
  });

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;

    return SizedBox(
      height: 80,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        child: GlassContainer(
          height: 64,
          borderRadius: 24,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          blur: 15,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            // Logo
            Row(
              children: [
                Text(
                  'Mohamed',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                  ),
                ),
                const Text(
                  '.H',
                  style: TextStyle(
                    color: PortfolioColors.neonCyan,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            
            // Nav Links
            if (!isMobile)
              Row(
                children: sectionKeys.entries.map((entry) {
                  final title = entry.key;
                  final key = entry.value;
                  final isActive = activeSection.toLowerCase() == title.toLowerCase();

                  return MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => _scrollToSection(key),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                color: isActive ? Colors.white : PortfolioColors.textSecondary,
                                fontSize: 13,
                                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                                fontFamily: 'Orbitron',
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              height: 2.5,
                              width: isActive ? 20 : 0,
                              decoration: BoxDecoration(
                                color: PortfolioColors.neonCyan,
                                borderRadius: BorderRadius.circular(2),
                                boxShadow: [
                                  BoxShadow(
                                    color: PortfolioColors.neonCyan.withOpacity(0.5),
                                    blurRadius: 4,
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              )
            else
              // Compact Nav icon indicator for mobile
              PopupMenuButton<String>(
                icon: const Icon(Icons.menu, color: PortfolioColors.neonCyan),
                color: PortfolioColors.bgCard.withOpacity(0.95),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                onSelected: (title) {
                  final key = sectionKeys[title];
                  if (key != null) _scrollToSection(key);
                },
                itemBuilder: (context) => sectionKeys.keys.map((title) {
                  return PopupMenuItem<String>(
                    value: title,
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontFamily: 'Orbitron',
                        fontSize: 13,
                        color: Colors.white,
                      ),
                    ),
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    ),
  );
}
}
