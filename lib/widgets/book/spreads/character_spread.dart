import '../engraving.dart';

import 'package:flutter/material.dart';

import '../../../core/audio/witcher_audio.dart';
import '../../../core/constants/resume_data.dart';
import '../../../core/theme/witcher_colors.dart';
import '../../../core/theme/witcher_typography.dart';

import '../../leetcode_telemetry_card.dart';

import '../witcher_book_theme.dart';
import '../witcher_parchment_page.dart';
import '../witcher_wax_seal.dart';

class CharacterSpread extends StatelessWidget {
  final bool isDesktop;
  final VoidCallback onNavigateToContracts;
  final VoidCallback onNavigateToNoticeBoard;

  const CharacterSpread({
    super.key,
    required this.isDesktop,
    required this.onNavigateToContracts,
    required this.onNavigateToNoticeBoard,
  });

  @override
  Widget build(BuildContext context) {
    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left Page: Witcher Dossier & Vitals (Exact 50% split)
          Expanded(
            child: WitcherParchmentPage(
              isLeftPage: true,
              chapterHeader: "This diary belongs to",
              folioNumber: "Page 1",
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: _buildDossierLeaf(context),
              ),
            ),
          ),

          // Right Page: Lore, Disciplines & LeetCode Telemetry (Exact 50% split)
          Expanded(
            child: WitcherParchmentPage(
              isRightPage: true,
              chapterHeader: "A little about me",
              folioNumber: "Page 2",
              onTurnPage: onNavigateToContracts,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: _buildLoreLeaf(context),
              ),
            ),
          ),
        ],
      );
    } else {
      // Mobile Single Page Spread
      return WitcherParchmentPage(
        chapterHeader: "This diary belongs to",
        folioNumber: "Page 1",
        onTurnPage: onNavigateToContracts,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            children: [
              _buildDossierLeaf(context),
              const SizedBox(height: 18),
              WitcherBookTheme.buildOrnamentalDivider(symbol: '⚔', height: 20),
              const SizedBox(height: 18),
              _buildLoreLeaf(context),
            ],
          ),
        ),
      );
    }
  }

  // Left Page Content: Avatar Crest, Medallion & Witcher Attributes
  Widget _buildDossierLeaf(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Transform.rotate(angle: -.049, child: const Engraving(7, size: 170)),
        const SizedBox(height: 12),
        Text(
          ResumeData.name,
          textAlign: TextAlign.center,
          style: WitcherTypography.parchmentBody.copyWith(
            fontFamily: 'Caveat',
            fontSize: 48,
            height: 1.15,
            fontWeight: FontWeight.bold,
          ),
        ),
        WitcherBookTheme.buildOrnamentalDivider(height: 28),
        Text(
          'AI/ML Engineer · Python Developer',
          textAlign: TextAlign.center,
          style: WitcherTypography.parchmentBody.copyWith(
            fontSize: 22,
            color: WitcherColors.inkCrimson,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'AWS Certified Machine Learning Engineer – Associate',
          textAlign: TextAlign.center,
          style: WitcherTypography.parchmentBody,
        ),
        Text(
          'VIT Vellore  ·  Class of 2027',
          style: WitcherTypography.parchmentBody,
        ),
        const SizedBox(height: 28),
        // Action Wax Seals
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            WitcherWaxSeal(
              size: 46,
              icon: Icons.assignment_rounded,
              label: "Contracts",
              tooltip: "Turn to Chapter II: Contracts Log",
              onTap: onNavigateToContracts,
            ),
            WitcherWaxSeal(
              size: 46,
              icon: Icons.campaign_rounded,
              label: "Notices",
              tooltip: "Turn to Chapter IV: Village Notice Board",
              onTap: onNavigateToNoticeBoard,
            ),
            WitcherWaxSeal(
              size: 46,
              icon: Icons.download_rounded,
              label: "Resume",
              tooltip: "Download resume",
              onTap: () {
                WitcherAudio.downloadResume();
              },
            ),
          ],
        ),
      ],
    );
  }

  // Right Page Content: Lore Biography, Disciplines & Live LeetCode Card
  Widget _buildLoreLeaf(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Drop Cap Lore Narrative
        Transform.rotate(
          angle: -.025,
          child: const Text(
            'On learning to build things…',
            style: TextStyle(
              fontFamily: 'Caveat',
              fontSize: 28,
              color: WitcherColors.inkCrimson,
            ),
          ),
        ),
        const SizedBox(height: 10),
        WitcherBookTheme.passage(
          Text(
            'I’m Anshul Arohi, a computer science student at VIT Vellore (2023–2027). I work on machine learning and Python applications. These pages trace a few questions I’ve explored, from spotting suspicious transactions to recognising disease in a photograph of a leaf.',
            style: WitcherTypography.parchmentBody.copyWith(
              height: 1.6,
              fontSize: 18,
            ),
          ),
        ),
        const SizedBox(height: 12),

        WitcherBookTheme.buildOrnamentalDivider(),
        Wrap(
          alignment: WrapAlignment.spaceEvenly,
          spacing: 22,
          runSpacing: 12,
          children: [
            for (final item in [
              ('0.8589', 'FraudLens • PR-AUC'),
              ('38', 'Leaf Compass • Classes'),
              ('1M+', 'WeatherWise • Records'),
            ])
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    item.$1,
                    style: WitcherTypography.parchmentBody.copyWith(
                      fontSize: 29,
                      fontWeight: FontWeight.bold,
                      color: WitcherColors.inkCrimson,
                    ),
                  ),
                  Text(
                    item.$2,
                    style: WitcherTypography.parchmentBody.copyWith(
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
          ],
        ),
        WitcherBookTheme.buildOrnamentalDivider(height: 32),
        Transform.rotate(
          angle: -.016,
          child: const Text(
            'Tools I keep coming back to',
            style: TextStyle(
              fontFamily: 'Caveat',
              fontSize: 25,
              color: WitcherColors.inkCrimson,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Python, PyTorch and scikit-learn for models. Django, FastAPI and PostgreSQL for services. Flutter for the screens people use.',
          style: WitcherTypography.parchmentBody,
        ),
        const SizedBox(height: 18),
        // Live LeetCode Telemetry Card
        const LeetCodeTelemetryCard(),
      ],
    );
  }
}
