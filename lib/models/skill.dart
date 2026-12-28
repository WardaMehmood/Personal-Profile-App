import 'package:material_ui/material_ui.dart';

/// Category used to filter skills on the Personal Profile screen.
enum SkillCategory { tech, marketing }

/// Immutable data model describing a single skill or interest.
class Skill {
  const Skill({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.category,
    required this.icon,
    required this.accentColor,
    required this.proficiency,
    required this.overview,
    required this.highlights,
  });

  final String id;
  final String title;
  final String subtitle;
  final String tag;
  final SkillCategory category;
  final IconData icon;
  final Color accentColor;

  /// Value between 0.0 and 1.0 representing current skill confidence.
  final double proficiency;
  final String overview;
  final List<String> highlights;
}
