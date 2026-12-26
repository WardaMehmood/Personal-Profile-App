import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const PersonalProfileApp());
}

/// Root widget configuring the Material 3 theme and opening welcome screen.
class PersonalProfileApp extends StatelessWidget {
  const PersonalProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D7377),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F7F9),
      ),
      home: const WelcomeScreen(),
    );
  }
}

/// Opening welcome screen featuring an interactive 3D-animated character.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Offset _dragTilt = Offset.zero;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openProfile() {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const PersonalProfileScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.06),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A1F26),
              Color(0xFF0F2A33),
              Color(0xFF174554),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const RoleBadge(
                      label: 'Software Engineering Student',
                      icon: Icons.auto_awesome,
                      darkSurface: true,
                    ),
                    const SizedBox(height: 24),
                    GestureDetector(
                      onPanUpdate: (details) {
                        setState(() {
                          _dragTilt = Offset(
                            (_dragTilt.dx + details.delta.dx * 0.01)
                                .clamp(-0.35, 0.35),
                            (_dragTilt.dy + details.delta.dy * 0.01)
                                .clamp(-0.25, 0.25),
                          );
                        });
                      },
                      onPanEnd: (_) => setState(() => _dragTilt = Offset.zero),
                      child: AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          final wave = math.sin(_controller.value * math.pi * 2);
                          final floatY = wave * 10.0;
                          final autoRotateY =
                              math.sin(_controller.value * math.pi) * 0.14 - 0.07;
                          final autoRotateX =
                              math.cos(_controller.value * math.pi) * 0.06 - 0.03;

                          final matrix = Matrix4.identity()
                            ..setEntry(3, 2, 0.0014)
                            ..rotateY(autoRotateY + _dragTilt.dx)
                            ..rotateX(autoRotateX - _dragTilt.dy);

                          return Transform.translate(
                            offset: Offset(0, floatY),
                            child: Transform(
                              alignment: Alignment.center,
                              transform: matrix,
                              child: child,
                            ),
                          );
                        },
                        child: Container(
                          width: 240,
                          height: 260,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(36),
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFF4FD1C5),
                                Color(0xFF38B2AC),
                                Color(0xFF667EEA),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF4FD1C5)
                                    .withValues(alpha: 0.35),
                                blurRadius: 34,
                                spreadRadius: 2,
                                offset: const Offset(0, 14),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Image.asset(
                              'assets/images/profile_3d_character.jpg',
                              fit: BoxFit.cover,
                              semanticLabel:
                                  '3D animated character of Warda Mehmood waving hello',
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Drag character to rotate in 3D',
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.white60,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      "Hi, I'm Warda Mehmood",
                      style: textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Building clean Flutter apps while growing brands with '
                      'SEO & Digital Marketing.',
                      style: textTheme.bodyLarge?.copyWith(
                        color: Colors.white.withValues(alpha: 0.82),
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _openProfile,
                        icon: const Icon(Icons.arrow_forward_rounded),
                        label: const Text('Explore Profile'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF38B2AC),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          textStyle: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Main personal profile screen displaying bio, skills, and interactive actions.
class PersonalProfileScreen extends StatelessWidget {
  const PersonalProfileScreen({super.key});

  static const List<
      ({String title, String subtitle, String tag, IconData icon, Color accent})>
      _skills = [
    (
      title: 'SEO (Search Engine Optimization)',
      subtitle: 'Keyword research, on-page SEO & ranking optimization',
      tag: 'Growth',
      icon: Icons.trending_up_rounded,
      accent: Color(0xFF0D9488),
    ),
    (
      title: 'Digital Marketing',
      subtitle: 'Social media strategy, content planning & campaign growth',
      tag: 'Marketing',
      icon: Icons.campaign_outlined,
      accent: Color(0xFF4F46E5),
    ),
    (
      title: 'Flutter & Dart',
      subtitle: 'Building clean cross-platform mobile interfaces',
      tag: 'Mobile',
      icon: Icons.phone_android_rounded,
      accent: Color(0xFF0284C7),
    ),
    (
      title: 'UI / UX Layout',
      subtitle: 'Responsive layouts using Row, Column, Cards & spacing',
      tag: 'Design',
      icon: Icons.design_services_outlined,
      accent: Color(0xFF7C3AED),
    ),
    (
      title: 'Git & GitHub',
      subtitle: 'Version control, branches & collaborative repositories',
      tag: 'Tools',
      icon: Icons.code_rounded,
      accent: Color(0xFF0F766E),
    ),
  ];

  void _showSayHelloSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Hello! Thanks for checking out my profile.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _showContactDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Contact Me'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Software Engineering Student open to Flutter, SEO & Digital '
              'Marketing collaborations.',
            ),
            SizedBox(height: 14),
            Row(
              children: [
                Icon(Icons.link, size: 18),
                SizedBox(width: 8),
                Expanded(child: Text('github.com/WardaMehmood')),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Profile'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0F2A33),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF0F2A33),
                        Color(0xFF155E63),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0F2A33).withValues(alpha: 0.22),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Color(0xFF4FD1C5), Color(0xFF818CF8)],
                          ),
                        ),
                        child: const CircleAvatar(
                          radius: 48,
                          backgroundImage: AssetImage(
                            'assets/images/profile_3d_character.jpg',
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Warda Mehmood',
                        style: textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      const RoleBadge(
                        label: 'Software Engineering Student',
                        icon: Icons.school_outlined,
                        darkSurface: true,
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 14,
                        runSpacing: 6,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 16,
                                color: Colors.white70,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Pakistan',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.bolt_outlined,
                                size: 16,
                                color: Color(0xFF4FD1C5),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Flutter • SEO • Marketing',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Row(
                  children: [
                    Expanded(
                      child: ProfileStatItem(label: 'Degree', value: 'BS SE'),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ProfileStatItem(label: 'Skills', value: '5+'),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ProfileStatItem(
                        label: 'Focus',
                        value: 'Apps & SEO',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const SectionHeader(
                  title: 'About Me',
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 10),
                Card(
                  elevation: 0,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(color: colorScheme.outlineVariant),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Text(
                      'I am a Software Engineering student passionate about '
                      'building responsive Flutter apps alongside practicing '
                      'SEO and Digital Marketing. I enjoy blending clean code '
                      'with growth strategies to create impactful digital '
                      'experiences.',
                      style: textTheme.bodyLarge?.copyWith(
                        height: 1.55,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const SectionHeader(
                  title: 'Skills & Interests',
                  icon: Icons.star_outline_rounded,
                ),
                const SizedBox(height: 10),
                ..._skills.map(
                  (skill) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: SkillTile(
                      title: skill.title,
                      subtitle: skill.subtitle,
                      tag: skill.tag,
                      icon: skill.icon,
                      accentColor: skill.accent,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _showSayHelloSnackBar(context),
                        icon: const Icon(Icons.waving_hand_outlined),
                        label: const Text('Say Hello'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0D7377),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _showContactDialog(context),
                        icon: const Icon(Icons.mail_outline),
                        label: const Text('Contact Me'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF0F2A33),
                          side: const BorderSide(color: Color(0xFF0D7377)),
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Reusable pill badge displaying role or academic track.
class RoleBadge extends StatelessWidget {
  const RoleBadge({
    super.key,
    required this.label,
    required this.icon,
    this.darkSurface = false,
  });

  final String label;
  final IconData icon;
  final bool darkSurface;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: darkSurface
            ? Colors.white.withValues(alpha: 0.14)
            : Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: darkSurface
              ? Colors.white.withValues(alpha: 0.24)
              : Colors.transparent,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: darkSurface
                ? const Color(0xFF4FD1C5)
                : Theme.of(context).colorScheme.onPrimaryContainer,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelLarge?.copyWith(
                color: darkSurface
                    ? Colors.white
                    : Theme.of(context).colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Reusable section heading with a leading icon.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF0D7377)),
        const SizedBox(width: 8),
        Text(
          title,
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF0F2A33),
          ),
        ),
      ],
    );
  }
}

/// Reusable compact highlight card used in the stats row.
class ProfileStatItem extends StatelessWidget {
  const ProfileStatItem({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF0D7377),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Reusable card displaying a single skill, description, and category tag.
class SkillTile extends StatelessWidget {
  const SkillTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.icon,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final String tag;
  final IconData icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 22, color: accentColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF0F172A),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          tag,
                          style: textTheme.labelSmall?.copyWith(
                            color: accentColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
