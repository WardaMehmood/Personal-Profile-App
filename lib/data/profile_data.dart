import 'package:material_ui/material_ui.dart';

import 'package:personal_profile_app/models/skill.dart';

/// Static personal profile content displayed across the app screens.
class ProfileData {
  const ProfileData._();

  static const String name = 'Warda Mehmood';
  static const String initials = 'WM';
  static const String role = 'Software Engineering Student';
  static const String degree = 'BS SE';
  static const String location = 'Pakistan';
  static const String tagline = 'Flutter • SEO • Digital Marketing';
  static const String githubHandle = 'github.com/WardaMehmood';
  static const String characterAsset = 'assets/images/profile_3d_character.jpg';

  static const String shortAbout =
      'I am a Software Engineering student passionate about building clean '
      'Flutter apps alongside practicing SEO and Digital Marketing.';

  static const String extendedAbout =
      'I am a Software Engineering student passionate about building clean, '
      'responsive Flutter apps alongside practicing SEO and Digital Marketing. '
      'I enjoy turning ideas into user-friendly mobile interfaces, optimizing '
      'content for search visibility, and combining engineering with digital '
      'growth strategies.';

  static const List<Skill> skills = [
    Skill(
      id: 'seo',
      title: 'SEO (Search Engine Optimization)',
      subtitle: 'Keyword research, on-page SEO & ranking optimization',
      tag: 'Growth',
      category: SkillCategory.marketing,
      icon: Icons.trending_up_rounded,
      accentColor: Color(0xFF0D9488),
      proficiency: 0.88,
      overview:
          'Focused on helping websites and digital products rank higher '
          'organically through structured content, search intent alignment, '
          'and technical on-page best practices.',
      highlights: [
        'Keyword Research & Search Intent',
        'On-Page SEO & Meta Structure',
        'Content Optimization & Auditing',
        'Organic Traffic Growth Tracking',
      ],
    ),
    Skill(
      id: 'digital-marketing',
      title: 'Digital Marketing',
      subtitle: 'Social media strategy, content planning & campaign growth',
      tag: 'Marketing',
      category: SkillCategory.marketing,
      icon: Icons.campaign_outlined,
      accentColor: Color(0xFF4F46E5),
      proficiency: 0.84,
      overview:
          'Designing engaging audience campaigns, clear brand messaging, and '
          'data-informed social media funnels to connect products with the '
          'right users.',
      highlights: [
        'Social Media Content Strategy',
        'Campaign Planning & Copywriting',
        'Audience Engagement & Insights',
        'Brand Positioning & Funnel Basics',
      ],
    ),
    Skill(
      id: 'flutter-dart',
      title: 'Flutter & Dart',
      subtitle: 'Building clean cross-platform mobile interfaces',
      tag: 'Mobile',
      category: SkillCategory.tech,
      icon: Icons.phone_android_rounded,
      accentColor: Color(0xFF0284C7),
      proficiency: 0.82,
      overview:
          'Developing responsive multi-screen Flutter applications using '
          'Material 3 widgets, local storage, REST APIs, and smooth animations.',
      highlights: [
        'Stateless & Stateful Widget Architecture',
        'Responsive UI with LayoutBuilder & MediaQuery',
        'Animations, Forms & Local Persistence',
        'REST API Integration with Dio',
      ],
    ),
    Skill(
      id: 'ui-ux',
      title: 'UI / UX Layout',
      subtitle: 'Responsive layouts using Row, Column, Cards & spacing',
      tag: 'Design',
      category: SkillCategory.tech,
      icon: Icons.design_services_outlined,
      accentColor: Color(0xFF7C3AED),
      proficiency: 0.80,
      overview:
          'Crafting balanced, accessible mobile and web interfaces with clean '
          'visual hierarchy, readable typography, and consistent spacing.',
      highlights: [
        'Adaptive Mobile & Tablet Grids',
        'Material 3 Color & Typography Systems',
        'Interactive Micro-Animations',
        'Clean Card & Component Design',
      ],
    ),
    Skill(
      id: 'git-github',
      title: 'Git & GitHub',
      subtitle: 'Version control, branches & collaborative repositories',
      tag: 'Tools',
      category: SkillCategory.tech,
      icon: Icons.code_rounded,
      accentColor: Color(0xFF0F766E),
      proficiency: 0.78,
      overview:
          'Managing source code cleanly with commits, branches, GitHub Actions '
          'workflows, and organized repository structures.',
      highlights: [
        'Clean Commits & Branch Workflows',
        'GitHub Repositories & Releases',
        'Automated Flutter CI / APK Builds',
        'Collaborative Code Management',
      ],
    ),
  ];
}
