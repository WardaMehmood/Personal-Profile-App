import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:personal_profile_app/data/profile_data.dart';
import 'package:personal_profile_app/screens/personal_profile_screen.dart';
import 'package:personal_profile_app/screens/say_hello_screen.dart';
import 'package:personal_profile_app/widgets/profile_widgets.dart';

/// Opening screen featuring a 3D-animated character and smooth navigation.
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
    Navigator.of(context).push(smoothPageRoute(const PersonalProfileScreen()));
  }

  void _openSayHello() {
    Navigator.of(context).push(smoothPageRoute(const SayHelloScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final screenWidth = MediaQuery.sizeOf(context).width;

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
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 720;
              final avatarWidth = isWide
                  ? 260.0
                  : (screenWidth < 380 ? 190.0 : 230.0);
              final avatarHeight = avatarWidth * 1.08;

              final characterCard = Column(
                mainAxisSize: MainAxisSize.min,
                children: [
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
                      child: Hero(
                        tag: 'profile-avatar',
                        child: Container(
                          width: avatarWidth,
                          height: avatarHeight,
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
                              ProfileData.characterAsset,
                              fit: BoxFit.cover,
                              semanticLabel:
                                  '3D animated character of ${ProfileData.name}',
                            ),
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
                ],
              );

              final introContent = Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: isWide
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.center,
                children: [
                  const RoleBadge(
                    label: ProfileData.role,
                    icon: Icons.auto_awesome,
                    darkSurface: true,
                  ),
                  const SizedBox(height: 18),
                  Text(
                    "Hi, I'm ${ProfileData.name}",
                    style: textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: isWide ? TextAlign.start : TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Building clean Flutter apps while growing brands with '
                    'SEO & Digital Marketing.',
                    style: textTheme.bodyLarge?.copyWith(
                      color: Colors.white.withValues(alpha: 0.82),
                      height: 1.5,
                    ),
                    textAlign: isWide ? TextAlign.start : TextAlign.center,
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _openProfile,
                          icon: const Icon(Icons.arrow_forward_rounded),
                          label: const Text('Explore Profile'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF38B2AC),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            textStyle: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton.icon(
                        onPressed: _openSayHello,
                        icon: const Text('👋', style: TextStyle(fontSize: 18)),
                        label: const Text('Say Hello'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.35),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );

              return Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 28,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isWide ? 820 : 460,
                    ),
                    child: isWide
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              characterCard,
                              const SizedBox(width: 40),
                              Expanded(child: introContent),
                            ],
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              characterCard,
                              const SizedBox(height: 24),
                              introContent,
                            ],
                          ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
