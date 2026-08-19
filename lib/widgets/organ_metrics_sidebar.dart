import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../models/organ_data_model.dart';

class OrganMetricsSidebar extends StatelessWidget {
  final OrganType selectedOrgan;
  final bool isExpanded;
  final Map<OrganType, OrganDetailData> organDataMap;
  final Function(OrganType) onOrganSelected;
  final VoidCallback onToggleExpand;
  final VoidCallback? onBloodMetricsTap;
  final VoidCallback? onHormoneTap;

  const OrganMetricsSidebar({
    super.key,
    required this.selectedOrgan,
    required this.isExpanded,
    required this.organDataMap,
    required this.onOrganSelected,
    required this.onToggleExpand,
    this.onBloodMetricsTap,
    this.onHormoneTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeInOutCubic,
      width: isExpanded ? 210 : 58,
      decoration: BoxDecoration(
        color: const Color(0xFF22282C).withValues(alpha: 0.95),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(28),
          bottomLeft: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(-4, 4),
          ),
        ],
        border: Border.all(
          color: AppColors.borderSubtle.withValues(alpha: 0.5),
          width: 1.0,
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(28),
          bottomLeft: Radius.circular(28),
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          scrollDirection: Axis.vertical,
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 210,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with Expand/Collapse button
                  SizedBox(
                    height: 52,
                    width: 210,
                    child: GestureDetector(
                      onTap: onToggleExpand,
                      behavior: HitTestBehavior.opaque,
                      child: Stack(
                        alignment: Alignment.centerLeft,
                        children: [
                          // Title with smooth slide and fade
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeInOutCubic,
                            left: isExpanded ? 14 : -120,
                            child: AnimatedOpacity(
                              duration: const Duration(milliseconds: 200),
                              opacity: isExpanded ? 1.0 : 0.0,
                              child: SizedBox(
                                width: 130,
                                child: Text(
                                  'Organ Metrics',
                                  style: GoogleFonts.orbitron(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                    letterSpacing: 0.5,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ),
                          // Toggle arrow button that smoothly positions itself
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeInOutCubic,
                            left: isExpanded ? 166 : 15,
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(0xFF14191D),
                                border: Border.all(
                                  color: AppColors.neonCyan.withValues(
                                    alpha: 0.4,
                                  ),
                                ),
                              ),
                              child: Icon(
                                isExpanded
                                    ? Icons.keyboard_arrow_right
                                    : Icons.keyboard_arrow_left,
                                size: 18,
                                color: AppColors.neonCyan,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Divider(color: Color(0xFF323B42), height: 1),

                  // List of Organs
                  ...OrganType.values.map((organType) {
                    final organData = organDataMap[organType]!;
                    final isSelected = selectedOrgan == organType;

                    return GestureDetector(
                      onTap: () => onOrganSelected(organType),
                      behavior: HitTestBehavior.opaque,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF101518)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          border: isSelected
                              ? Border.all(
                                  color: AppColors.neonGreen.withValues(
                                    alpha: 0.7,
                                  ),
                                  width: 1.5,
                                )
                              : null,
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: AppColors.neonGreen.withValues(
                                      alpha: 0.25,
                                    ),
                                    blurRadius: 10,
                                    offset: const Offset(0, 2),
                                  ),
                                ]
                              : null,
                        ),
                        child: Row(
                          children: [
                            // Organ 3D Icon Container
                            Container(
                              width: 38,
                              height: 38,
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected
                                    ? const Color(0xFF0C241E)
                                    : const Color(0xFF181F24),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: AppColors.neonGreen.withValues(
                                            alpha: 0.4,
                                          ),
                                          blurRadius: 8,
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Image.asset(
                                organData.iconPath,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(
                                      Icons.healing,
                                      color: AppColors.neonCyan,
                                      size: 20,
                                    ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: AnimatedOpacity(
                                duration: const Duration(milliseconds: 200),
                                opacity: isExpanded ? 1.0 : 0.0,
                                child: Text(
                                  organData.name,
                                  style: GoogleFonts.inter(
                                    fontSize: 13.5,
                                    fontWeight: isSelected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: isSelected
                                        ? Colors.white
                                        : AppColors.textSecondary,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  // Action Buttons: Blood Metrics & Hormone
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: isExpanded ? 1.0 : 0.0,
                    child: isExpanded
                        ? Column(
                            children: [
                              const SizedBox(height: 12),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                child: _buildSectionButton(
                                  title: 'Blood Metrics',
                                  onTap: onBloodMetricsTap,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                child: _buildSectionButton(
                                  title: 'Hormone',
                                  onTap: onHormoneTap,
                                ),
                              ),
                              const SizedBox(height: 14),
                            ],
                          )
                        : const SizedBox(height: 14),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionButton({required String title, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF141A1E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF33424A), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            title,
            style: GoogleFonts.orbitron(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0.6,
            ),
          ),
        ),
      ),
    );
  }
}
