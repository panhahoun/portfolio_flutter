import 'package:flutter/material.dart';
import 'package:portfolio_flutter/data.dart';
import 'package:portfolio_flutter/controllers/settings_controller.dart';
import 'package:portfolio_flutter/theme.dart';
import 'package:portfolio_flutter/widgets.dart';

class AcademicSection extends StatelessWidget {
  const AcademicSection({super.key});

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
          RevealOnScroll(child: SectionLabel(text: settings.t('nav.academic'))),
          const SizedBox(height: 14),
          RevealOnScroll(
            child: SectionTitle(text: settings.t('academic.title')),
          ),
          const SizedBox(height: 10),
          RevealOnScroll(
            child: Text(
              settings.t('academic.intro'),
              style: poppins(size: 15, height: 1.7)
                  .copyWith(color: colors.muted),
            ),
          ),
          const SizedBox(height: 28),
          for (final item in kEduItems)
            RevealOnScroll(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _EduCard(item: item),
              ),
            ),
          const SizedBox(height: 8),
          RevealOnScroll(
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final tag in kEduTags)
                  ProjectTag(text: settings.t(tag)),
              ],
            ),
          ),
          const SizedBox(height: 40),
          RevealOnScroll(
            child: Text(
              settings.t('academic.courseworkTitle'),
              style: poppins(size: 22, weight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 18),
          RevealOnScroll(
            child: _CourseworkGrid(
              isDesktop: isDesktop,
              settings: settings,
              colors: colors,
            ),
          ),
          const SizedBox(height: 16),
          RevealOnScroll(
            child: Text(
              settings.t('academic.note'),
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

class _EduCard extends StatelessWidget {
  const _EduCard({required this.item});

  final EduItem item;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final settings = SettingsController.to;

    return CardHover(
      builder: (context, hovering) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          transform: hovering
              ? Matrix4.translationValues(0, -3, 0)
              : Matrix4.identity(),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: hovering ? kAccent : colors.cardBorder,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      settings.t(item.degreeKey),
                      style: poppins(size: 18, weight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      settings.t(item.schoolKey),
                      style: poppins(size: 14.5)
                          .copyWith(color: colors.muted),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: kAccent,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  settings.t(item.dateKey),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CourseworkGrid extends StatelessWidget {
  const _CourseworkGrid({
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
      for (final year in kCourseYears)
        _YearCard(year: year, settings: settings, colors: colors),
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

class _YearCard extends StatelessWidget {
  const _YearCard({
    required this.year,
    required this.settings,
    required this.colors,
  });

  final CourseYear year;
  final SettingsController settings;
  final PortfolioColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            settings.t(year.labelKey).toUpperCase(),
            style: poppins(
              size: 13,
              weight: FontWeight.w700,
              spacing: 1.4,
            ).copyWith(color: kAccent),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final course in year.courses)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: kAccent.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    course,
                    style: poppins(size: 12.5, height: 1.3)
                        .copyWith(color: colors.text),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
