import '../engraving.dart';

import 'package:flutter/material.dart';

import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/resume_data.dart';
import '../../../core/theme/witcher_colors.dart';
import '../../../core/theme/witcher_typography.dart';
import '../../tier_badge.dart';
import '../witcher_book_theme.dart';
import '../witcher_parchment_page.dart';

class GlossarySpread extends StatelessWidget {
  final bool isDesktop;
  final VoidCallback onTurnPrevious;
  final VoidCallback onTurnToBeginning;

  const GlossarySpread({
    super.key,
    required this.isDesktop,
    required this.onTurnPrevious,
    required this.onTurnToBeginning,
  });

  @override
  Widget build(BuildContext context) {
    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left Page: Academic Bastions (Exact 50% split)
          Expanded(
            child: WitcherParchmentPage(
              isLeftPage: true,
              chapterHeader: "My years of study",
              folioNumber: "Page 9",
              onTurnPage: onTurnPrevious,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: _buildAcademicLeaf(context),
              ),
            ),
          ),

          // Right Page: Official Accreditations & Trophies (Exact 50% split)
          Expanded(
            child: WitcherParchmentPage(
              isRightPage: true,
              chapterHeader: "Honours & certificates",
              folioNumber: "Page 10",
              onTurnPage: onTurnToBeginning,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: _buildAccreditationsLeaf(context),
              ),
            ),
          ),
        ],
      );
    } else {
      // Mobile Single Page Spread
      return WitcherParchmentPage(
        chapterHeader: "My years of study",
        folioNumber: "Page 9",
        onTurnPage: onTurnToBeginning,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            children: [
              _buildAcademicLeaf(context),
              const SizedBox(height: 18),
              WitcherBookTheme.buildOrnamentalDivider(symbol: '📜', height: 20),
              const SizedBox(height: 18),
              _buildAccreditationsLeaf(context),
            ],
          ),
        ),
      );
    }
  }

  // Left Page: Education Lineage
  Widget _buildAcademicLeaf(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WitcherBookTheme.buildDropCap("A", "cademic Lineages & Bastions"),
        const SizedBox(height: 8),
        WitcherBookTheme.passage(
          Text(
            "Rigorous foundational training and computational alchemy forged across premier institutions of higher learning.",
            style: WitcherTypography.parchmentBody.copyWith(
              fontSize: 12.5,
              color: WitcherColors.inkMuted,
            ),
          ),
        ),
        const SizedBox(height: 14),

        const Engraving(5, size: 185),
        // VIT Vellore Bastion
        ...ResumeData.education.map((edu) {
          final isVit = edu.institution.contains("Vellore");

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              border: Border(
                left: BorderSide(color: WitcherColors.inkGold, width: 2),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        edu.institution.toUpperCase(),
                        style: WitcherTypography.parchmentHeading.copyWith(
                          fontSize: 13.5,
                          color: isVit
                              ? WitcherColors.inkCrimson
                              : WitcherColors.inkPrimary,
                        ),
                      ),
                    ),
                    Text(
                      edu.period,
                      style: WitcherTypography.parchmentFolio.copyWith(
                        fontSize: 10,
                        color: WitcherColors.inkGold,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  edu.degree,
                  style: WitcherTypography.parchmentSubheading.copyWith(
                    fontSize: 12,
                    color: WitcherColors.inkPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  edu.details,
                  style: WitcherTypography.parchmentBody.copyWith(
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                if (isVit) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: const [
                      _EducationPill("Neural Networks"),
                      _EducationPill("Deep Learning"),
                      _EducationPill("Distributed Systems"),
                      _EducationPill("Data Structures"),
                    ],
                  ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }

  // Right Page: Certifications & Honors
  Widget _buildAccreditationsLeaf(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "OFFICIAL GUILD ACCREDITATIONS",
          style: WitcherTypography.parchmentFolio.copyWith(
            color: WitcherColors.inkGold,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),

        const Icon(
          Icons.workspace_premium,
          size: 54,
          color: WitcherColors.inkGold,
        ),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 345),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0xff462419),
                border: Border.all(color: WitcherColors.inkGold, width: 3),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    offset: Offset(0, 4),
                    blurRadius: 7,
                  ),
                ],
              ),
              child: InkWell(
                onTap: () => launchUrl(
                  Uri.base.resolve(
                    'AWS_Certified_Machine_Learning_Engineer_Associate.pdf',
                  ),
                ),
                child: Image.asset(
                  'assets/book/credential.png',
                  semanticLabel: 'View original AWS certificate PDF',
                ),
              ),
            ),
          ),
        ),
        // AWS Certified ML Engineer Card
        ...ResumeData.certifications.map((cert) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: WitcherBookTheme.cardInsetDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        cert.name.toUpperCase(),
                        style: WitcherTypography.parchmentHeading.copyWith(
                          fontSize: 13.5,
                          color: WitcherColors.inkCrimson,
                        ),
                      ),
                    ),
                    TierBadge(tier: cert.tier, compact: true),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  cert.issuer,
                  style: WitcherTypography.parchmentSubheading.copyWith(
                    fontSize: 14,
                    color: WitcherColors.inkGold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  cert.description,
                  style: WitcherTypography.parchmentBody.copyWith(
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    if (cert.credentialId != null)
                      IconButton(
                        tooltip: 'Open AWS certificate',
                        color: WitcherColors.inkCrimson,
                        icon: const Icon(Icons.verified_rounded),
                        onPressed: () => launchUrl(
                          Uri.base.resolve(
                            'AWS_Certified_Machine_Learning_Engineer_Associate.pdf',
                          ),
                        ),
                      ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "STATUS: VERIFIED ON THE PATH",
                            style: WitcherTypography.parchmentFolio.copyWith(
                              fontSize: 9.5,
                              color: const Color(0xFF1E6B38),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if (cert.credentialId != null)
                            Text(
                              "CREDENTIAL: ${cert.credentialId}",
                              style: WitcherTypography.parchmentBody.copyWith(
                                fontSize: 10,
                                color: WitcherColors.inkMuted,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 14),

        // Trophies & Milestones
        Text(
          "TROPHIES & BATTLE HONORS",
          style: WitcherTypography.parchmentFolio.copyWith(
            color: WitcherColors.inkGold,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: WitcherBookTheme.cardInsetDecoration(),
          child: Column(
            children: const [
              _TrophyRow(
                icon: Icons.military_tech_rounded,
                title: "Grandmaster Machine Learning Engineer",
                desc: "Official Associate certification from Amazon Web Services (AWS)",
              ),
              SizedBox(height: 8),
              _TrophyRow(
                icon: Icons.hub_rounded,
                title: "Full-Stack AI Architecture Master",
                desc: "FraudLens & Leaf Compass production deployments",
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EducationPill extends StatelessWidget {
  final String label;

  const _EducationPill(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: WitcherBookTheme.tagFill,
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: const Color(0xFFA6936C), width: 0.8),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: 'Plus Jakarta Sans',
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: WitcherColors.inkPrimary,
        ),
      ),
    );
  }
}

class _TrophyRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const _TrophyRow({
    required this.icon,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: WitcherColors.inkGold),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: WitcherTypography.parchmentHeading.copyWith(
                  fontSize: 12.5,
                  color: WitcherColors.inkPrimary,
                ),
              ),
              Text(
                desc,
                style: WitcherTypography.parchmentBody.copyWith(
                  fontSize: 11,
                  color: WitcherColors.inkMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
