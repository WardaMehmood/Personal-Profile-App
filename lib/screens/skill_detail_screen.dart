import 'package:material_ui/material_ui.dart';

import 'package:personal_profile_app/models/skill.dart';

/// Detailed view opened when the user taps any skill card.
class SkillDetailScreen extends StatefulWidget {
  const SkillDetailScreen({super.key, required this.skill});

  final Skill skill;

  @override
  State<SkillDetailScreen> createState() => _SkillDetailScreenState();
}

class _SkillDetailScreenState extends State<SkillDetailScreen> {
  bool _animateBar = false;
  int _endorsementCount = 1;
  bool _isEndorsed = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        setState(() => _animateBar = true);
      }
    });
  }

  void _toggleEndorsement() {
    setState(() {
      _isEndorsed = !_isEndorsed;
      _endorsementCount += _isEndorsed ? 1 : -1;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            _isEndorsed
                ? 'Thanks for endorsing ${widget.skill.title}!'
                : 'Removed endorsement for ${widget.skill.title}.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final skill = widget.skill;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final percent = (skill.proficiency * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: Text(skill.tag),
        centerTitle: true,
        backgroundColor: skill.accentColor,
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 680;
          return SingleChildScrollView(
            padding: EdgeInsets.all(isWide ? 28 : 20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                        side: BorderSide(color: colorScheme.outlineVariant),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          children: [
                            Hero(
                              tag: 'skill-icon-${skill.id}',
                              child: Container(
                                width: 76,
                                height: 76,
                                decoration: BoxDecoration(
                                  color: skill.accentColor.withValues(
                                    alpha: 0.14,
                                  ),
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                child: Icon(
                                  skill.icon,
                                  size: 38,
                                  color: skill.accentColor,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              skill.title,
                              style: textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              skill.subtitle,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Proficiency Level',
                                  style: textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  '$percent%',
                                  style: textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: skill.accentColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            LayoutBuilder(
                              builder: (context, barConstraints) {
                                final targetWidth = _animateBar
                                    ? barConstraints.maxWidth *
                                        skill.proficiency
                                    : 0.0;
                                return Container(
                                  height: 10,
                                  width: barConstraints.maxWidth,
                                  alignment: Alignment.centerLeft,
                                  decoration: BoxDecoration(
                                    color: skill.accentColor.withValues(
                                      alpha: 0.14,
                                    ),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 550),
                                    curve: Curves.easeOutCubic,
                                    width: targetWidth,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      color: skill.accentColor,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Card(
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(color: colorScheme.outlineVariant),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Overview',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              skill.overview,
                              style: textTheme.bodyLarge?.copyWith(height: 1.5),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              'Key Areas',
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...skill.highlights.map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle_rounded,
                                      size: 20,
                                      color: skill.accentColor,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        item,
                                        style: textTheme.bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 280),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _isEndorsed
                            ? skill.accentColor.withValues(alpha: 0.1)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: _isEndorsed
                              ? skill.accentColor
                              : colorScheme.outlineVariant,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Skill Endorsements',
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 250),
                                  child: Text(
                                    '$_endorsementCount people endorsed this skill',
                                    key: ValueKey(_endorsementCount),
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: _toggleEndorsement,
                            icon: Icon(
                              _isEndorsed
                                  ? Icons.thumb_up_alt
                                  : Icons.thumb_up_alt_outlined,
                            ),
                            label: Text(_isEndorsed ? 'Endorsed' : 'Endorse'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _isEndorsed
                                  ? skill.accentColor
                                  : colorScheme.primaryContainer,
                              foregroundColor: _isEndorsed
                                  ? Colors.white
                                  : colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
