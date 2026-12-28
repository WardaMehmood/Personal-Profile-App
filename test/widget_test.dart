import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:personal_profile_app/main.dart';
import 'package:personal_profile_app/screens/personal_profile_screen.dart';
import 'package:personal_profile_app/screens/say_hello_screen.dart';
import 'package:personal_profile_app/widgets/profile_widgets.dart';

void main() {
  testWidgets(
    'Navigates to profile, filters skills, opens skill detail & animated Say Hello screen',
    (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(430, 840));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(const PersonalProfileApp());
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text("Hi, I'm Warda Mehmood"), findsOneWidget);
      expect(find.text('Explore Profile'), findsOneWidget);

      await tester.ensureVisible(find.text('Explore Profile'));
      await tester.tap(find.text('Explore Profile'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 550));

      expect(find.byType(PersonalProfileScreen), findsOneWidget);
      expect(find.byType(SkillCard), findsNWidgets(5));

      // Toggle Read More / Show Less in About Me.
      await tester.ensureVisible(find.text('Read More'));
      await tester.tap(find.text('Read More'));
      await tester.pumpAndSettle();
      expect(find.text('Show Less'), findsOneWidget);

      // Filter skills to Marketing & SEO.
      await tester.ensureVisible(find.text('Marketing & SEO'));
      await tester.tap(find.text('Marketing & SEO'));
      await tester.pumpAndSettle();
      expect(find.byType(SkillCard), findsNWidgets(2));
      expect(find.text('SEO (Search Engine Optimization)'), findsOneWidget);
      expect(find.text('Digital Marketing'), findsOneWidget);
      expect(find.text('Flutter & Dart'), findsNothing);

      // Tap SEO skill card to open SkillDetailScreen and endorse it.
      await tester.ensureVisible(find.text('SEO (Search Engine Optimization)'));
      await tester.tap(find.text('SEO (Search Engine Optimization)'));
      await tester.pumpAndSettle();

      expect(find.text('Key Areas'), findsOneWidget);
      expect(find.text('1 people endorsed this skill'), findsOneWidget);
      await tester.ensureVisible(find.text('Endorse'));
      await tester.tap(find.text('Endorse'));
      await tester.pumpAndSettle();
      expect(find.text('2 people endorsed this skill'), findsOneWidget);

      // Navigate back to PersonalProfileScreen and allow SnackBar to dismiss.
      await tester.pageBack();
      await tester.pumpAndSettle(const Duration(seconds: 5));
      expect(find.byType(PersonalProfileScreen), findsOneWidget);

      // Tap Say Hello button to open animated SayHelloScreen.
      await tester.ensureVisible(find.text('Say Hello'));
      await tester.tap(find.text('Say Hello'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(SayHelloScreen), findsOneWidget);
      expect(find.text('Waves sent: 1'), findsOneWidget);
      await tester.ensureVisible(find.text('Wave Back!'));
      await tester.tap(find.text('Wave Back!'));
      await tester.pump(const Duration(milliseconds: 350));
      expect(find.text('Waves sent: 2'), findsOneWidget);

      // Switch animated emoji mood.
      await tester.ensureVisible(find.text('🚀 Build'));
      await tester.tap(find.text('🚀 Build'));
      await tester.pump(const Duration(milliseconds: 350));
      expect(
        find.text("Let's build amazing Flutter apps & grow ideas together!"),
        findsOneWidget,
      );

      // Open ContactScreen from SayHelloScreen and send a quick note.
      await tester.ensureVisible(find.text('Contact Me'));
      await tester.tap(find.text('Contact Me'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Send a Quick Note'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Your Name'),
        'Ali',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Message'),
        'Great profile app!',
      );
      await tester.ensureVisible(find.text('Send Note'));
      await tester.tap(find.text('Send Note'));
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pumpAndSettle();

      expect(find.text('Message Ready!'), findsOneWidget);
    },
  );

  testWidgets('Adapts PersonalProfileScreen cleanly on wide tablet viewport', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(960, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(home: PersonalProfileScreen()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Warda Mehmood'), findsOneWidget);
    expect(find.byType(SkillCard), findsNWidgets(5));
  });
}
