import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:personal_profile_app/main.dart';

void main() {
  testWidgets(
    'Welcome screen shows 3D animated character and opens Personal Profile',
    (WidgetTester tester) async {
      await tester.pumpWidget(const PersonalProfileApp());

      expect(find.text("Hi, I'm Warda Mehmood"), findsOneWidget);
      expect(find.text('Software Engineering Student'), findsOneWidget);
      expect(find.byType(Image), findsOneWidget);
      expect(find.text('Explore Profile'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 300));

      await tester.ensureVisible(find.text('Explore Profile'));
      await tester.tap(find.text('Explore Profile'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('Personal Profile'), findsOneWidget);
      expect(find.text('Warda Mehmood'), findsOneWidget);
      expect(find.text('About Me'), findsOneWidget);
      expect(find.text('Skills & Interests'), findsOneWidget);
      expect(find.text('SEO (Search Engine Optimization)'), findsOneWidget);
      expect(find.text('Digital Marketing'), findsOneWidget);
      expect(find.byType(SkillTile), findsAtLeastNWidgets(3));
      expect(find.byType(Row), findsWidgets);
      expect(find.byType(Column), findsWidgets);

      await tester.ensureVisible(find.text('Say Hello'));
      await tester.tap(find.text('Say Hello'));
      await tester.pump();
      expect(
        find.text('Hello! Thanks for checking out my profile.'),
        findsOneWidget,
      );

      await tester.ensureVisible(find.text('Contact Me'));
      await tester.tap(find.text('Contact Me'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('github.com/WardaMehmood'), findsOneWidget);

      await tester.tap(find.text('Close'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('github.com/WardaMehmood'), findsNothing);
    },
  );
}
