import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/constants/app_assets.dart';

class DnaScoreCard extends StatelessWidget {
  final int score;
  final String title;
  final String subtitle;
  final String aboutPrefix;
  final String aboutHighlight;
  final String aboutText;

  const DnaScoreCard({
    super.key,
    this.score = 95,
    this.title = 'Hyperprolactinemia Score',
    this.subtitle = 'From all projects',
    this.aboutPrefix = 'ABOUT ',
    this.aboutHighlight = 'Hyperprolactinemia',
    this.aboutText =
        'This condition is characterized by abnormally high levels of prolactin in the blood, which can result from various factors, including dopamine dysfunction, certain medications, or tumors of the pituitary gland (prolactinomas).',
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left Side: Score Graphic Card
        Expanded(flex: 11, child: _buildScoreGraphicCard()),
        const SizedBox(width: 12),
        // Right Side: About Info
        Expanded(flex: 12, child: _buildAboutInfo()),
      ],
    );
  }

  Widget _buildScoreGraphicCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0C1217),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E2832), width: 1.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              title,
              maxLines: 1,
              style: GoogleFonts.orbitron(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                letterSpacing: 0.2,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: GoogleFonts.inter(
              fontSize: 8.5,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF7A8B9E),
            ),
          ),
          const SizedBox(height: 8),
          // 3D DNA Image
          Center(
            child: SizedBox(
              height: 75,
              child: Image.asset(
                AppAssets.dna,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) =>
                    Image.asset(AppAssets.dnaHelix, fit: BoxFit.contain),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Progress Bar Pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF080E14),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF14202B)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  '0%',
                  style: GoogleFonts.inter(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF6B7C90),
                  ),
                ),
                const SizedBox(width: 2),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '$score%',
                          style: GoogleFonts.orbitron(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.5,
                            height: 1.1,
                          ),
                        ),
                      ),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Based on Hormone',
                          maxLines: 1,
                          style: GoogleFonts.inter(
                            fontSize: 7.5,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF8A99AD),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 2),
                Text(
                  '100%',
                  style: GoogleFonts.inter(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF6B7C90),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RichText(
          text: TextSpan(
            style: GoogleFonts.inter(fontSize: 14.5, color: Colors.white),
            children: [
              TextSpan(
                text: aboutPrefix,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
              TextSpan(
                text: aboutHighlight,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          aboutText,
          style: GoogleFonts.inter(
            fontSize: 10.5,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF9EACB8),
            height: 1.35,
            letterSpacing: 0.1,
          ),
        ),
      ],
    );
  }
}
