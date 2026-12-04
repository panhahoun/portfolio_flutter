import 'package:flutter/material.dart';
import 'package:portfolio_flutter/data.dart';
import 'package:portfolio_flutter/controllers/settings_controller.dart';
import 'package:portfolio_flutter/theme.dart';
import 'package:portfolio_flutter/widgets.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final settings = SettingsController.to;
    final width = MediaQuery.sizeOf(context).width;
    final padH = (width * 0.09).clamp(24.0, 140.0);
    final isDesktop = width > 995;

    return Padding(
      padding: EdgeInsets.fromLTRB(padH, 100, padH, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RevealOnScroll(child: SectionLabel(text: settings.t('nav.skills'))),
          const SizedBox(height: 14),
          RevealOnScroll(child: SectionTitle(text: settings.t('skills.title'))),
          const SizedBox(height: 40),
          RevealOnScroll(
            child: Text(
              settings.t('skills.techTitle'),
              style: poppins(size: 22, weight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 6),
          RevealOnScroll(
            child: Text(
              settings.t('skills.techIntro'),
              style: poppins(size: 15, height: 1.65)
                  .copyWith(color: colors.muted),
            ),
          ),
          const SizedBox(height: 24),
          for (final group in kTechnicalSkillGroups)
            RevealOnScroll(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: _SkillGroupView(group: group, colors: colors),
              ),
            ),
          const SizedBox(height: 18),
          RevealOnScroll(
            child: Text(
              settings.t('skills.bizTitle'),
              style: poppins(size: 22, weight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 6),
          RevealOnScroll(
            child: Text(
              settings.t('skills.bizIntro'),
              style: poppins(size: 15, height: 1.65)
                  .copyWith(color: colors.muted),
            ),
          ),
          const SizedBox(height: 22),
          RevealOnScroll(
            child: _BusinessGrid(
              isDesktop: isDesktop,
              settings: settings,
              colors: colors,
            ),
          ),
          const SizedBox(height: 16),
          RevealOnScroll(
            child: Text(
              settings.t('skills.bizEvidence'),
              style: poppins(size: 13.5, height: 1.5).copyWith(
                color: colors.muted,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillGroupView extends StatelessWidget {
  const _SkillGroupView({required this.group, required this.colors});

  final SkillGroup group;
  final PortfolioColors colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 13),
          child: Row(
            children: [
              Flexible(
                child: Text(
                  SettingsController.to.t(group.titleKey).toUpperCase(),
                  style: poppins(
                    size: 14,
                    weight: FontWeight.w700,
                    spacing: 1.4,
                  ).copyWith(color: kAccent),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(height: 1, color: colors.cardBorder),
              ),
            ],
          ),
        ),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [for (final chip in group.items) SkillChip(item: chip)],
        ),
      ],
    );
  }
}

class _BusinessGrid extends StatelessWidget {
  const _BusinessGrid({
    required this.isDesktop,
    required this.settings,
    required this.colors,
  });

  final bool isDesktop;
  final SettingsController settings;
  final PortfolioColors colors;

  @override
  Widget build(BuildContext context) {
    final cards = [
      for (final area in kBusinessAreas)
        _BusinessCard(
          title: settings.t(area.titleKey),
          description: settings.t(area.descKey),
          colors: colors,
        ),
    ];

    if (!isDesktop) {
      return Column(
        children: [
          for (final card in cards)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: card,
            ),
        ],
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 14.0;
        final itemWidth = (constraints.maxWidth - gap) / 2;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final card in cards) SizedBox(width: itemWidth, child: card),
          ],
        );
      },
    );
  }
}

class _BusinessCard extends StatelessWidget {
  const _BusinessCard({
    required this.title,
    required this.description,
    required this.colors,
  });

  final String title;
  final String description;
  final PortfolioColors colors;

  @override
  Widget build(BuildContext context) {
    return CardHover(
      builder: (context, hovering) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.all(20),
          transform: hovering
              ? Matrix4.translationValues(0, -3, 0)
              : Matrix4.identity(),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: hovering ? kAccent : colors.cardBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(top: 6),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: kAccent,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: poppins(size: 15.5, weight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: poppins(size: 13.5, height: 1.6)
                    .copyWith(color: colors.muted),
              ),
            ],
          ),
        );
      },
    );
  }
}
