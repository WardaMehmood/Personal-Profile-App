import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:personal_profile_app/data/profile_data.dart';
import 'package:personal_profile_app/screens/contact_screen.dart';
import 'package:personal_profile_app/widgets/profile_widgets.dart';

/// Interactive animated emoji greeting screen opened by the Say Hello button.
class SayHelloScreen extends StatefulWidget {
  const SayHelloScreen({super.key});

  @override
  State<SayHelloScreen> createState() => _SayHelloScreenState();
}

class _SayHelloScreenState extends State<SayHelloScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _waveController;
  int _selectedMoodIndex = 0;
  int _waveCount = 1;
  bool _pulse = false;

  static const List<({String emoji, String label, String message, Color color})>
      _moods = [
    (
      emoji: '👋',
      label: 'Wave',
      message: 'Assalam-o-Alaikum & Hello! So glad you visited my profile.',
      color: Color(0xFF0D9488),
    ),
    (
      emoji: '😊',
      label: 'Smile',
      message: 'Wishing you a bright, productive day ahead!',
      color: Color(0xFF4F46E5),
    ),
    (
      emoji: '🚀',
      label: 'Build',
      message: "Let's build amazing Flutter apps & grow ideas together!",
      color: Color(0xFF0284C7),
    ),
    (
      emoji: '✨',
      label: 'Sparkle',
      message: 'Thank you for checking out my Software Engineering work!',
      color: Color(0xFF7C3AED),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  void _sendWave() {
    setState(() {
      _waveCount++;
      _pulse = !_pulse;
    });
  }

  @override
  Widget build(BuildContext context) {
    final mood = _moods[_selectedMoodIndex];
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Say Hello'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0F2A33),
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 680;
          return SingleChildScrollView(
            padding: EdgeInsets.all(isWide ? 28 : 20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 580),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeOutCubic,
                      padding: EdgeInsets.symmetric(
                        vertical: _pulse ? 36 : 30,
                        horizontal: 22,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFF0F2A33),
                            mood.color,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: mood.color.withValues(alpha: 0.28),
                            blurRadius: 24,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          AnimatedBuilder(
                            animation: _waveController,
                            builder: (context, child) {
                              final angle =
                                  math.sin(_waveController.value * math.pi) *
                                      0.24 -
                                  0.12;
                              final dy =
                                  math.cos(_waveController.value * math.pi) *
                                      6.0;
                              return Transform.translate(
                                offset: Offset(0, dy),
                                child: Transform.rotate(
                                  angle: angle,
                                  child: child,
                                ),
                              );
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: _pulse ? 132 : 120,
                              height: _pulse ? 132 : 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withValues(alpha: 0.16),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.35),
                                  width: 2,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 280),
                                transitionBuilder: (child, anim) =>
                                    ScaleTransition(scale: anim, child: child),
                                child: Text(
                                  mood.emoji,
                                  key: ValueKey(mood.emoji),
                                  style: const TextStyle(fontSize: 64),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'Hello from ${ProfileData.name}!',
                            style: textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            child: Text(
                              mood.message,
                              key: ValueKey(mood.message),
                              style: textTheme.bodyLarge?.copyWith(
                                color: Colors.white.withValues(alpha: 0.88),
                                height: 1.45,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'Waves sent: $_waveCount',
                              style: textTheme.labelLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      'Choose an Animated Mood',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 10,
                      runSpacing: 10,
                      children: List.generate(_moods.length, (index) {
                        final item = _moods[index];
                        final selected = index == _selectedMoodIndex;
                        return ChoiceChip(
                          label: Text('${item.emoji} ${item.label}'),
                          selected: selected,
                          onSelected: (_) {
                            setState(() => _selectedMoodIndex = index);
                          },
                        );
                      }),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _sendWave,
                            icon: const Icon(Icons.waving_hand_outlined),
                            label: const Text('Wave Back!'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: mood.color,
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
                            onPressed: () {
                              Navigator.of(context).push(
                                smoothPageRoute(const ContactScreen()),
                              );
                            },
                            icon: const Icon(Icons.mail_outline),
                            label: const Text('Contact Me'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: colorScheme.primary,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ),
                      ],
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
