import 'package:flutter/material.dart';
import 'package:portfolio_flutter/data.dart';
import 'package:portfolio_flutter/controllers/settings_controller.dart';
import 'package:portfolio_flutter/theme.dart';
import 'package:portfolio_flutter/widgets.dart';

class CaseStudiesSection extends StatelessWidget {
  const CaseStudiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = SettingsController.to;
    final colors = context.colors;
    final width = MediaQuery.sizeOf(context).width;
    final padH = (width * 0.09).clamp(24.0, 140.0);
    final isDesktop = width > 995;

    return Padding(
      padding: EdgeInsets.fromLTRB(padH, 100, padH, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RevealOnScroll(
            child: SectionLabel(text: settings.t('nav.caseStudies')),
          ),
          const SizedBox(height: 14),
          RevealOnScroll(child: SectionTitle(text: settings.t('case.title'))),
          const SizedBox(height: 10),
          RevealOnScroll(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Text(
                settings.t('case.intro'),
                style: poppins(size: 15, height: 1.7)
                    .copyWith(color: colors.muted),
              ),
            ),
          ),
          const SizedBox(height: 28),
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < kCaseStudies.length; i++) ...[
                  if (i > 0) const SizedBox(width: 14),
                  Expanded(
                    child: RevealOnScroll(
                      child: _CaseCard(study: kCaseStudies[i], colors: colors),
                    ),
                  ),
                ],
              ],
            )
          else
            Column(
              children: [
                for (final study in kCaseStudies)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: RevealOnScroll(
                      child: _CaseCard(study: study, colors: colors),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _CaseCard extends StatelessWidget {
  const _CaseCard({required this.study, required this.colors});

  final CaseStudy study;
  final PortfolioColors colors;

  @override
  Widget build(BuildContext context) {
    final settings = SettingsController.to;
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: kAccent.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              settings.t(study.statusKey),
              style: poppins(size: 11.5, weight: FontWeight.w600)
                  .copyWith(color: kAccent),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            settings.t(study.titleKey),
            style: poppins(size: 16.5, weight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            settings.t(study.descKey),
            style: poppins(size: 13.5, height: 1.6)
                .copyWith(color: colors.muted),
          ),
        ],
      ),
    );
  }
}
