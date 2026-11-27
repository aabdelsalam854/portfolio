import 'package:material_ui/material_ui.dart';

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
  final GlobalKey _viewportKey = GlobalKey(debugLabel: 'portfolio-viewport');
  final Set<PortfolioSection> _revealedSections = {PortfolioSection.about};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _revealVisibleSections());
  }

  void _scrollTo(PortfolioSection section) {
    final target = _keys[section]?.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  Widget _section(PortfolioSection s, Widget child, {double vPad = 40}) {
    return _SectionEntrance(
      visible: _revealedSections.contains(s),
      child: SectionContainer(key: _keys[s], verticalPadding: vPad, child: child),
    );
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification.metrics.axis == Axis.vertical &&
        (notification is ScrollUpdateNotification ||
            notification is ScrollStartNotification)) {
      _revealVisibleSections();
    }
    return false;
  }

  void _revealVisibleSections() {
    if (!mounted) return;
    final viewport = _viewportKey.currentContext?.findRenderObject();
    if (viewport is! RenderBox || !viewport.hasSize) return;

    final viewportTop = viewport.localToGlobal(Offset.zero).dy;
    final viewportBottom = viewportTop + viewport.size.height;
    final newlyVisible = <PortfolioSection>{};

    for (final section in PortfolioSection.values) {
      if (_revealedSections.contains(section)) continue;
      final renderObject = _keys[section]?.currentContext?.findRenderObject();
      if (renderObject is! RenderBox || !renderObject.hasSize) continue;

      final sectionTop = renderObject.localToGlobal(Offset.zero).dy;
      final sectionBottom = sectionTop + renderObject.size.height;
      if (sectionBottom > viewportTop + 24 && sectionTop < viewportBottom - 24) {
        newlyVisible.add(section);
      }
    }

    if (newlyVisible.isNotEmpty) {
      setState(() => _revealedSections.addAll(newlyVisible));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PortfolioAppBar(onNavigate: _scrollTo),
      endDrawer: PortfolioDrawer(onNavigate: _scrollTo),
      body: NotificationListener<ScrollNotification>(
        onNotification: _onScrollNotification,
        child: SingleChildScrollView(
          key: _viewportKey,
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
      ),
    );
  }
}

class _SectionEntrance extends StatelessWidget {
  const _SectionEntrance({required this.visible, required this.child});

  final bool visible;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !visible,
      child: ExcludeSemantics(
        excluding: !visible,
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: const Duration(milliseconds: 520),
          curve: Curves.easeOutCubic,
          child: AnimatedSlide(
            offset: visible ? Offset.zero : const Offset(0, .07),
            duration: const Duration(milliseconds: 520),
            curve: Curves.easeOutCubic,
            child: child,
          ),
        ),
      ),
    );
  }
}
