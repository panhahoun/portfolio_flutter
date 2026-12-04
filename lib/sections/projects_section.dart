import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio_flutter/data.dart';
import 'package:portfolio_flutter/controllers/settings_controller.dart';
import 'package:portfolio_flutter/theme.dart';
import 'package:portfolio_flutter/widgets.dart';
import 'package:url_launcher/url_launcher.dart';

void openProjectLink(String url) {
  launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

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
          RevealOnScroll(child: SectionLabel(text: settings.t('nav.projects'))),
          const SizedBox(height: 14),
          RevealOnScroll(
            child: SectionTitle(text: settings.t('projects.title')),
          ),
          const SizedBox(height: 8),
          RevealOnScroll(
            child: Text(
              settings.t('projects.intro'),
              style: poppins(size: 15, height: 1.6)
                  .copyWith(color: colors.muted),
            ),
          ),
          const SizedBox(height: 32),
          Column(
            children: [
              for (final project in kProjects)
                RevealOnScroll(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: _ProjectCard(project: project),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final settings = SettingsController.to;
    final link = project.link;

    return CardHover(
      builder: (context, hovering) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          transform: hovering
              ? Matrix4.translationValues(0, -5, 0)
              : Matrix4.identity(),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: hovering ? kAccent : colors.cardBorder,
            ),
            boxShadow: hovering
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 32,
                      offset: const Offset(0, 14),
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                settings.t(project.titleKey),
                style: poppins(size: 20, weight: FontWeight.w700),
              ),
              const SizedBox(height: 3),
              Text(
                settings.t(project.taglineKey),
                style: poppins(size: 13.5, weight: FontWeight.w500)
                    .copyWith(color: colors.muted),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _Badge(text: settings.t(project.roleKey)),
                  if (project.statusKey != null)
                    _Badge(
                      text: settings.t(project.statusKey!),
                      filled: false,
                      color: kAccent,
                    ),
                ],
              ),
              const SizedBox(height: 18),
              for (final bodyKey in project.bodyKeys)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.only(top: 8),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: kAccent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          settings.t(bodyKey),
                          style: poppins(size: 15, height: 1.7)
                              .copyWith(color: colors.muted),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final tag in project.tags) ProjectTag(text: tag),
                ],
              ),
              if (link != null) ...[
                const SizedBox(height: 20),
                CardHover(
                  onTap: () => openProjectLink(link),
                  builder: (context, _) => RichText(
                    text: TextSpan(
                      children: [
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: FaIcon(
                            FontAwesomeIcons.github,
                            size: 16,
                            color: kAccent,
                          ),
                        ),
                        const WidgetSpan(child: SizedBox(width: 10)),
                        const TextSpan(
                          text: 'GitHub',
                          style: TextStyle(
                            color: kAccent,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.text,
    this.filled = true,
    this.color = kAccent,
  });

  final String text;
  final bool filled;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
      decoration: BoxDecoration(
        color: filled ? color : Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: filled ? Colors.white : color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
