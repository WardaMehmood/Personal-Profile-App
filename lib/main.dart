import 'package:material_ui/material_ui.dart';

import 'package:personal_profile_app/screens/welcome_screen.dart';

void main() {
  runApp(const PersonalProfileApp());
}

/// Root widget configuring Material 3 theme and opening welcome screen.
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
