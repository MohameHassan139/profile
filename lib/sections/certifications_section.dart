import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/certificate_model.dart';
import '../theme/portfolio_colors.dart';
import '../widgets/three_d_tilt_widget.dart';
import '../widgets/glass_container.dart';

class CertificationsSection extends StatelessWidget {
  const CertificationsSection({super.key});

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

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Row(
            children: [
              Text(
                '05. ',
                style: TextStyle(
                  fontFamily: 'Orbitron',
                  fontSize: isMobile ? 18 : 22,
                  color: PortfolioColors.neonCyan,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'CREDENTIALS & KNOWLEDGE',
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

          // Layout Split: Certifications on Left, Education & Reading on Right
          Flex(
            direction: size.width < 992 ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Certifications grid list
              Expanded(
                flex: size.width < 992 ? 0 : 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Professional Certifications',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            color: Colors.white,
                            fontSize: isMobile ? 16 : 18,
                            fontFamily: 'Orbitron',
                          ),
                    ),
                    const SizedBox(height: 24),
                    ...certificateList.map((cert) => Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: ThreeDTiltWidget(
                            child: GlassContainer(
                              padding: const EdgeInsets.all(20),
                              hasGlow: true,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              cert.name,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: isMobile ? 14 : 16,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              cert.organization,
                                              style: const TextStyle(
                                                color: PortfolioColors.neonCyan,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      // Verify Button
                                      MouseRegion(
                                        cursor: SystemMouseCursors.click,
                                        child: GestureDetector(
                                          onTap: () => _launchUrl(cert.credential),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: PortfolioColors.neonMint.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(10),
                                              border: Border.all(
                                                color: PortfolioColors.neonMint.withOpacity(0.3),
                                              ),
                                            ),
                                            child: const Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(Icons.verified_user_rounded, color: PortfolioColors.neonMint, size: 12),
                                                SizedBox(width: 4),
                                                Text(
                                                  'Verify',
                                                  style: TextStyle(
                                                    color: PortfolioColors.neonMint,
                                                    fontSize: 10,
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
                                  const SizedBox(height: 12),
                                  // Skills tag list inside cert card
                                  Text(
                                    'Skills: ${cert.skills}',
                                    style: TextStyle(
                                      color: PortfolioColors.textSecondary,
                                      fontSize: 12,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Align(
                                    alignment: Alignment.bottomRight,
                                    child: Text(
                                      cert.date,
                                      style: TextStyle(
                                        color: PortfolioColors.textMuted,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Orbitron',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )),
                  ],
                ),
              ),

              if (size.width >= 992) const SizedBox(width: 40),
              if (size.width < 992) const SizedBox(height: 48),

              // Education and Reading List on Right
              Expanded(
                flex: size.width < 992 ? 0 : 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Education Section
                    Text(
                      'Education',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            color: Colors.white,
                            fontSize: isMobile ? 16 : 18,
                            fontFamily: 'Orbitron',
                          ),
                    ),
                    const SizedBox(height: 24),
                    ...educationList.map((edu) => Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: GlassContainer(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  edu.degree,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  edu.institution,
                                  style: TextStyle(
                                    color: PortfolioColors.textSecondary,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  edu.field,
                                  style: const TextStyle(
                                    color: PortfolioColors.neonCyan,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Align(
                                  alignment: Alignment.bottomRight,
                                  child: Text(
                                    edu.duration,
                                    style: TextStyle(
                                      color: PortfolioColors.textMuted,
                                      fontSize: 11,
                                      fontFamily: 'Orbitron',
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        )),
                    
                    const SizedBox(height: 36),

                    // Reading List Section
                    Text(
                      'Technical Reading Shelf',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            color: Colors.white,
                            fontSize: isMobile ? 16 : 18,
                            fontFamily: 'Orbitron',
                          ),
                    ),
                    const SizedBox(height: 24),
                    ...bookList.map((book) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: GlassContainer(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Book Icon decoration
                                const Icon(Icons.menu_book_rounded, color: PortfolioColors.neonIndigo, size: 24),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        book.title,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                      Text(
                                        'by ${book.author}',
                                        style: TextStyle(
                                          color: PortfolioColors.neonCyan.withOpacity(0.8),
                                          fontSize: 11,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        book.takeaway,
                                        style: TextStyle(
                                          color: PortfolioColors.textSecondary,
                                          fontSize: 12,
                                          height: 1.4,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
