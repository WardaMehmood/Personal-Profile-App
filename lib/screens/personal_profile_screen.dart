import 'package:material_ui/material_ui.dart';

import 'package:personal_profile_app/data/profile_data.dart';
import 'package:personal_profile_app/models/skill.dart';
import 'package:personal_profile_app/screens/contact_screen.dart';
import 'package:personal_profile_app/screens/say_hello_screen.dart';
import 'package:personal_profile_app/screens/skill_detail_screen.dart';
import 'package:personal_profile_app/widgets/profile_widgets.dart';

enum SkillFilter { all, tech, marketing }

/// Responsive main profile screen adapting between mobile and tablet layouts.
class PersonalProfileScreen extends StatefulWidget {
  const PersonalProfileScreen({super.key});

  @override
  State<PersonalProfileScreen> createState() => _PersonalProfileScreenState();
}

class _PersonalProfileScreenState extends State<PersonalProfileScreen> {
  bool _contentVisible = false;
  bool _isBioExpanded = false;
  SkillFilter _selectedFilter = SkillFilter.all;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        setState(() => _contentVisible = true);
      }
    });
  }

  List<Skill> get _filteredSkills {
    switch (_selectedFilter) {
      case SkillFilter.all:
        return ProfileData.skills;
      case SkillFilter.tech:
        return ProfileData.skills
            .where((skill) => skill.category == SkillCategory.tech)
            .toList();
      case SkillFilter.marketing:
        return ProfileData.skills
            .where((skill) => skill.category == SkillCategory.marketing)
            .toList();
    }
  }

  void _openSkillDetail(Skill skill) {
    Navigator.of(context).push(smoothPageRoute(SkillDetailScreen(skill: skill)));
  }

  void _openSayHello() {
    Navigator.of(context).push(smoothPageRoute(const SayHelloScreen()));
  }

  void _openContact() {
    Navigator.of(context).push(smoothPageRoute(const ContactScreen()));
  }

  void _showInfoSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Profile'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0F2A33),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'Say Hello',
            onPressed: _openSayHello,
            icon: const Icon(Icons.waving_hand_outlined),
          ),
          IconButton(
            tooltip: 'Contact Me',
            onPressed: _openContact,
            icon: const Icon(Icons.mail_outline),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 760;

          return AnimatedOpacity(
            opacity: _contentVisible ? 1 : 0,
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeOut,
            child: SingleChildScrollView(
              padding: EdgeInsets.all(isWide ? 28 : 20),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isWide ? 1040 : 540),
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _buildHeroCard(context),
                                  const SizedBox(height: 20),
                                  _buildAboutSection(context),
                                  const SizedBox(height: 20),
                                  _buildActionButtons(),
                                ],
                              ),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              flex: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  _buildStatsRow(),
                                  const SizedBox(height: 24),
                                  _buildSkillsSection(context, useGrid: true),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildHeroCard(context),
                            const SizedBox(height: 20),
                            _buildStatsRow(),
                            const SizedBox(height: 24),
                            _buildAboutSection(context),
                            const SizedBox(height: 24),
                            _buildSkillsSection(context, useGrid: false),
                            const SizedBox(height: 16),
                            _buildActionButtons(),
                            const SizedBox(height: 12),
                          ],
                        ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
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
          Hero(
            tag: 'profile-avatar',
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFF4FD1C5), Color(0xFF818CF8)],
                ),
              ),
              child: const CircleAvatar(
                radius: 48,
                backgroundImage: AssetImage(ProfileData.characterAsset),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            ProfileData.name,
            style: textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const RoleBadge(
            label: ProfileData.role,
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
                  Flexible(
                    child: Text(
                      ProfileData.location,
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white70,
                      ),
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
                  Flexible(
                    child: Text(
                      ProfileData.tagline,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: ProfileStatItem(
            label: 'Degree',
            value: ProfileData.degree,
            onTap: () => _showInfoSnackBar(
              'Studying BS Software Engineering.',
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ProfileStatItem(
            label: 'Skills',
            value: '${ProfileData.skills.length}',
            onTap: () {
              setState(() => _selectedFilter = SkillFilter.all);
              _showInfoSnackBar(
                'Showing all ${ProfileData.skills.length} skills. Tap any card for details!',
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ProfileStatItem(
            label: 'Projects',
            value: '3+ Apps',
            onTap: _openContact,
          ),
        ),
      ],
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(title: 'About Me', icon: Icons.person_outline),
        const SizedBox(height: 10),
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _isBioExpanded
                  ? colorScheme.primary
                  : colorScheme.outlineVariant,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: Text(
                  _isBioExpanded
                      ? ProfileData.extendedAbout
                      : ProfileData.shortAbout,
                  key: ValueKey(_isBioExpanded),
                  style: textTheme.bodyLarge?.copyWith(
                    height: 1.55,
                    color: const Color(0xFF1E293B),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () =>
                      setState(() => _isBioExpanded = !_isBioExpanded),
                  icon: Icon(
                    _isBioExpanded ? Icons.expand_less : Icons.expand_more,
                  ),
                  label: Text(_isBioExpanded ? 'Show Less' : 'Read More'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsSection(BuildContext context, {required bool useGrid}) {
    final skills = _filteredSkills;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: 'Skills & Interests',
          icon: Icons.star_outline_rounded,
          trailing: Text(
            'Tap a card',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _FilterChipButton(
              label: 'All (${ProfileData.skills.length})',
              selected: _selectedFilter == SkillFilter.all,
              onTap: () => setState(() => _selectedFilter = SkillFilter.all),
            ),
            _FilterChipButton(
              label: 'Tech',
              selected: _selectedFilter == SkillFilter.tech,
              onTap: () => setState(() => _selectedFilter = SkillFilter.tech),
            ),
            _FilterChipButton(
              label: 'Marketing & SEO',
              selected: _selectedFilter == SkillFilter.marketing,
              onTap: () =>
                  setState(() => _selectedFilter = SkillFilter.marketing),
            ),
          ],
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: useGrid
              ? LayoutBuilder(
                  key: ValueKey('grid-${_selectedFilter.name}'),
                  builder: (context, gridConstraints) {
                    const spacing = 12.0;
                    final cardWidth = (gridConstraints.maxWidth - spacing) / 2;
                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: skills
                          .map(
                            (skill) => SizedBox(
                              width: cardWidth,
                              child: SkillCard(
                                skill: skill,
                                onTap: () => _openSkillDetail(skill),
                              ),
                            ),
                          )
                          .toList(),
                    );
                  },
                )
              : Column(
                  key: ValueKey('list-${_selectedFilter.name}'),
                  children: skills
                      .map(
                        (skill) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: SkillCard(
                            skill: skill,
                            onTap: () => _openSkillDetail(skill),
                          ),
                        ),
                      )
                      .toList(),
                ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _openSayHello,
            icon: const Text('👋', style: TextStyle(fontSize: 18)),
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
            onPressed: _openContact,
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
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF0D7377) : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected
                ? const Color(0xFF0D7377)
                : colorScheme.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: selected ? Colors.white : const Color(0xFF334155),
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}
