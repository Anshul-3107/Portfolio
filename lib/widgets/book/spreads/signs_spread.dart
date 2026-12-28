import 'dart:math' as math;

import '../engraving.dart';

import 'package:flutter/material.dart';

import '../../../core/audio/witcher_audio.dart';
import '../../../core/constants/resume_data.dart';
import '../../../core/theme/witcher_colors.dart';
import '../../../core/theme/witcher_typography.dart';
import '../../../models/portfolio_models.dart';

import '../witcher_book_theme.dart';
import '../witcher_parchment_page.dart';

class SignsSpread extends StatefulWidget {
  final bool isDesktop;
  final VoidCallback onTurnPrevious;
  final VoidCallback onTurnNext;

  const SignsSpread({
    super.key,
    required this.isDesktop,
    required this.onTurnPrevious,
    required this.onTurnNext,
  });

  @override
  State<SignsSpread> createState() => _SignsSpreadState();
}

class _SignsSpreadState extends State<SignsSpread> {
  final _details = GlobalKey();
  void _showDetails() {
    if (widget.isDesktop) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final target = _details.currentContext;
      if (target != null) {
        Scrollable.ensureVisible(
          target,
          duration: MediaQuery.disableAnimationsOf(target)
              ? Duration.zero
              : const Duration(milliseconds: 250),
        );
      }
    });
  }

  bool listMode = false;
  int _selectedSignIndex = 0;

  void _selectSign(int index) {
    _showDetails();
    WitcherAudio.sign();
    setState(() => _selectedSignIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final signs = ResumeData.skillSigns;
    final selectedSign = signs[_selectedSignIndex];

    if (widget.isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left Page: Interactive Sigils Registry (Exact 50% split)
          Expanded(
            child: WitcherParchmentPage(
              isLeftPage: true,
              chapterHeader: "Tools of my trade",
              folioNumber: "Page 5",
              onTurnPage: widget.onTurnPrevious,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: _buildSignsListLeaf(signs),
              ),
            ),
          ),

          // Right Page: In-depth Combat Showcase & Hierarchy Legend (Exact 50% split)
          Expanded(
            child: WitcherParchmentPage(
              isRightPage: true,
              chapterHeader: "Notes on my craft",
              folioNumber: "Page 6",
              onTurnPage: widget.onTurnNext,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: _buildSignShowcaseLeaf(selectedSign),
              ),
            ),
          ),
        ],
      );
    } else {
      // Mobile Single Page Spread
      return WitcherParchmentPage(
        chapterHeader: "Tools of my trade",
        folioNumber: "Page 5",
        onTurnPage: widget.onTurnNext,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            children: [
              _buildSignsListLeaf(signs),
              const SizedBox(height: 18),
              WitcherBookTheme.buildOrnamentalDivider(symbol: '⚔', height: 20),
              const SizedBox(height: 18),
              KeyedSubtree(
                key: _details,
                child: _buildSignShowcaseLeaf(selectedSign),
              ),
            ],
          ),
        ),
      );
    }
  }

  // Left Page: The 6 Witcher Signs (Aard, Quen, Igni, Axii, Yrden, Alchemy)
  Widget _buildSignsListLeaf(List<SkillSignModel> signs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WitcherBookTheme.buildDropCap("S", "igils of the Neural Grandmaster"),
        const SizedBox(height: 8),
        WitcherBookTheme.passage(
          Text(
            "Choose a sign to see the tools and projects behind each skill.",
            style: WitcherTypography.parchmentBody.copyWith(
              fontSize: 14,
              color: WitcherColors.inkMuted,
            ),
          ),
        ),
        const SizedBox(height: 14),

        if (widget.isDesktop)
          Center(
            child: TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: WitcherColors.inkCrimson,
              ),
              icon: Icon(listMode ? Icons.radar : Icons.list),
              label: Text(listMode ? 'Rune wheel' : 'List view'),
              onPressed: () => setState(() => listMode = !listMode),
            ),
          ),
        if (widget.isDesktop && !listMode)
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: AspectRatio(
                aspectRatio: 1,
                child: LayoutBuilder(
                  builder: (context, c) {
                    final r = c.maxWidth * .36;
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        for (final k in [1.0, .95, .56])
                          Container(
                            width: 2 * r * k,
                            height: 2 * r * k,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: WitcherColors.inkGold),
                            ),
                          ),
                        Engraving(7, size: r * .85),
                        for (int i = 0; i < 6; i++)
                          Transform.translate(
                            offset: Offset(
                              math.sin(i * math.pi / 3) * r,
                              -math.cos(i * math.pi / 3) * r,
                            ),
                            child: Semantics(
                              selected: _selectedSignIndex == i,
                              child: Tooltip(
                                message: signs[i].domainName,
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 220),
                                  width: r * .7,
                                  height: r * .7,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color(0xff301910),
                                    border: Border.all(
                                      color: WitcherColors.inkGold,
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      if (i == _selectedSignIndex)
                                        BoxShadow(
                                          color: signs[i].signColor,
                                          blurRadius: 16,
                                          spreadRadius: 4,
                                        ),
                                    ],
                                  ),
                                  child: TextButton(
                                    onPressed: () => _selectSign(i),
                                    child: FittedBox(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            signs[i].icon,
                                            color: signs[i].signColor,
                                          ),
                                          Text(
                                            signs[i].signName,
                                            style: const TextStyle(
                                              color: Color(0xffffe1ad),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          )
        else
          // Grid / List of Signs
          ...List.generate(signs.length, (index) {
            final sign = signs[index];
            final isSelected = _selectedSignIndex == index;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _SignCard(
                sign: sign,
                isSelected: isSelected,
                onTap: () => _selectSign(index),
              ),
            );
          }),
      ],
    );
  }

  // Right Page: Detailed Weaponry & Tier Hierarchy
  Widget _buildSignShowcaseLeaf(SkillSignModel sign) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Sign Header with Rune
        Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFFBAA77F),
                shape: BoxShape.circle,
                border: Border.all(color: sign.signColor, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: sign.signColor.withValues(alpha: 0.35),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Center(
                child: Icon(sign.icon, size: 20, color: sign.signColor),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "SIGN OF ${sign.signName.toUpperCase()}",
                    style: WitcherTypography.parchmentHeading.copyWith(
                      fontSize: 17,
                      color: WitcherColors.inkCrimson,
                    ),
                  ),
                  Text(
                    sign.domainName.toUpperCase(),
                    style: WitcherTypography.parchmentSubheading.copyWith(
                      fontSize: 11.5,
                      color: WitcherColors.inkGold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        WitcherBookTheme.buildOrnamentalDivider(symbol: '❖', height: 14),
        const SizedBox(height: 8),

        // Lore Description
        WitcherBookTheme.passage(
          Text(
            sign.signDescription,
            style: WitcherTypography.parchmentBody.copyWith(height: 1.55),
          ),
        ),
        const SizedBox(height: 16),

        Text(switch (sign.signName) {
          'Igni' =>
            'FraudLens pairs supervised classification with anomaly detection.',
          'Axii' => 'Leaf Compass serves image predictions through FastAPI. FraudLens stores transaction data in PostgreSQL.',
          'Aard' => 'Flutter powers the FraudLens alert views and the Leaf Compass camera workflow.',
          'Quen' => 'Docker packages Leaf Compass. AWS Certified Machine Learning Engineer – Associate.',
          'Alchemy' => 'WeatherWise uses 1,013,304 records for regression and classification.',
          _ => 'FraudLens uses Python for model scoring and Django REST for transaction ingestion.',
        }, style: WitcherTypography.parchmentBody),
        const SizedBox(height: 16),
        // Inscribed Weapons & Proficiencies
        Text(
          "TOOLS & TECHNIQUES",
          style: WitcherTypography.parchmentFolio.copyWith(
            color: WitcherColors.inkGold,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),

        ...sign.skills.map((skill) {
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: WitcherBookTheme.cardInsetDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  skill.name,
                  style: WitcherTypography.parchmentBody.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (skill.note != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    skill.note!,
                    style: WitcherTypography.parchmentBody.copyWith(
                      fontSize: 14,
                      color: WitcherColors.inkMuted,
                    ),
                  ),
                ],
              ],
            ),
          );
        }),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _SignCard extends StatefulWidget {
  final SkillSignModel sign;
  final bool isSelected;
  final VoidCallback onTap;

  const _SignCard({
    required this.sign,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_SignCard> createState() => _SignCardState();
}

class _SignCardState extends State<_SignCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final sign = widget.sign;
    final isSelected = widget.isSelected;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _isHovered = true);
        WitcherAudio.hover();
      },
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: WitcherBookTheme.cardInsetDecoration(
            isInteractive: true,
            isHovered: _isHovered,
            isSelected: isSelected,
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFCFBE9B),
                  border: Border.all(color: sign.signColor, width: 1.5),
                ),
                child: Center(
                  child: Icon(sign.icon, size: 16, color: sign.signColor),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sign.signName.toUpperCase(),
                      style: WitcherTypography.parchmentHeading.copyWith(
                        fontSize: 13,
                        color: isSelected
                            ? WitcherColors.inkCrimson
                            : WitcherColors.inkPrimary,
                      ),
                    ),
                    Text(
                      sign.domainName,
                      style: WitcherTypography.parchmentBody.copyWith(
                        fontSize: 11,
                        color: WitcherColors.inkMuted,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (isSelected)
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 12,
                  color: WitcherColors.inkCrimson,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
