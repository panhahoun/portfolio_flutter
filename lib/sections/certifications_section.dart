import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_flutter/data.dart';
import 'package:portfolio_flutter/controllers/settings_controller.dart';
import 'package:portfolio_flutter/theme.dart';
import 'package:portfolio_flutter/widgets.dart';

class CertificationsSection extends StatelessWidget {
  const CertificationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = SettingsController.to;
    final colors = context.colors;
    final padH = (MediaQuery.sizeOf(context).width * 0.09).clamp(24.0, 140.0);

    return Padding(
      padding: EdgeInsets.fromLTRB(padH, 100, padH, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RevealOnScroll(
            child: SectionLabel(text: settings.t('nav.certifications')),
          ),
          const SizedBox(height: 14),
          RevealOnScroll(child: SectionTitle(text: settings.t('cert.title'))),
          const SizedBox(height: 10),
          RevealOnScroll(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Text(
                settings.t('cert.intro'),
                style: poppins(size: 15, height: 1.7)
                    .copyWith(color: colors.muted),
              ),
            ),
          ),
          const SizedBox(height: 28),
          for (final cert in kCertifications)
            RevealOnScroll(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _CertCard(cert: cert, colors: colors),
              ),
            ),
        ],
      ),
    );
  }
}

class _CertCard extends StatelessWidget {
  const _CertCard({required this.cert, required this.colors});

  final Certification cert;
  final PortfolioColors colors;

  @override
  Widget build(BuildContext context) {
    final settings = SettingsController.to;
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.cardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: kAccent.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: const FaIcon(
              FontAwesomeIcons.award,
              color: kAccent,
              size: 19,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  settings.t(cert.titleKey),
                  style: poppins(size: 16.5, weight: FontWeight.w700),
                ),
                const SizedBox(height: 3),
                Text(
                  settings.t(cert.issuerKey),
                  style: poppins(size: 13.5, weight: FontWeight.w500)
                      .copyWith(color: kAccent),
                ),
                const SizedBox(height: 6),
                Text(
                  settings.t(cert.noteKey),
                  style: poppins(size: 13.5, height: 1.55)
                      .copyWith(color: colors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
