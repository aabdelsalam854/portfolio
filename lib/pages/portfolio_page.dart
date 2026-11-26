import 'package:flutter/material.dart';

import '../models/portfolio_models.dart';
import '../sections/contact_section.dart';
import '../sections/experience_section.dart';
import '../sections/footer_section.dart';
import '../sections/hero_section.dart';
import '../sections/portfolio_app_bar.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';
import '../widgets/section_container.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final Map<PortfolioSection, GlobalKey> _keys = {
    for (final s in PortfolioSection.values) s: GlobalKey(debugLabel: s.name),
  };

  void _scrollTo(PortfolioSection section) {
    final target = _keys[section]?.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  Widget _section(PortfolioSection s, Widget child, {double vPad = 40}) =>
      SectionContainer(key: _keys[s], verticalPadding: vPad, child: child);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PortfolioAppBar(onNavigate: _scrollTo),
      endDrawer: PortfolioDrawer(onNavigate: _scrollTo),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _section(
              PortfolioSection.about,
              HeroSection(
                onContactTap: () => _scrollTo(PortfolioSection.contact),
                onProjectsTap: () => _scrollTo(PortfolioSection.projects),
              ),
              vPad: 48,
            ),
            _section(PortfolioSection.projects, const ProjectsSection()),
            _section(PortfolioSection.skills, const SkillsSection()),
            _section(PortfolioSection.experience, const ExperienceSection()),
            _section(PortfolioSection.contact, const ContactSection()),
            const FooterSection(),
          ],
        ),
      ),
    );
  }
}
