import 'package:material_ui/material_ui.dart';

enum PortfolioSection {
  about('About & Bio'),
  projects('Featured Projects'),
  skills('Technical Skills'),
  experience('Experience'),
  contact('Contact');

  const PortfolioSection(this.label);
  final String label;
}

class Project {
  const Project({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.badge,
    required this.badgeIcon,
    required this.bannerLeft,
    required this.bannerRight,
    required this.summary,
    required this.description,
    required this.tags,
    required this.links,
    this.images = const [],
  });

  final String title, subtitle, badge, bannerLeft, bannerRight, summary;
  final String description;
  final IconData icon, badgeIcon;
  final Color accent;
  final List<String> tags;
  final List<ProjectLink> links;
  final List<String> images;
}

class ProjectLink {
  const ProjectLink({required this.label, required this.url});

  final String label, url;
}

class SkillCategory {
  const SkillCategory({
    required this.title,
    required this.description,
    required this.badge,
    required this.icon,
    required this.color,
    required this.chips,
  });

  final String title, description, badge;
  final IconData icon;
  final Color color;
  final List<String> chips;
}

class Job {
  const Job({
    required this.initials,
    required this.role,
    required this.project,
    required this.description,
    required this.color,
    required this.highlights,
    required this.link,
  });

  final String initials, role, project, description;
  final Color color;
  final List<String> highlights;
  final ProjectLink link;
}

class HeroStat {
  const HeroStat({
    required this.label,
    required this.value,
    required this.caption,
    required this.icon,
    required this.labelColor,
    required this.captionColor,
  });

  final String label, value, caption;
  final IconData icon;
  final Color labelColor, captionColor;
}
