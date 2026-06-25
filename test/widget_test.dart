import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:phishing_front/widgets/custom_app_bar.dart';

void main() {
  testWidgets('CustomAppBar displays the title and centers it', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          appBar: CustomAppBar(title: 'Test Title'),
        ),
      ),
    );

    // Verify title text is rendered
    expect(find.text('Test Title'), findsOneWidget);

    // Find the AppBar widget and verify centerTitle is true
    final AppBar appBar = tester.widget(find.byType(AppBar));
    expect(appBar.centerTitle, isTrue);
  });

  testWidgets('CustomAppBar does not show a back button if Navigator cannot pop', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          appBar: CustomAppBar(title: 'Test Title'),
        ),
      ),
    );

    // Since it's the root screen, Navigator.canPop should be false and no back button shown
    expect(find.byIcon(Icons.arrow_back), findsNothing);
  });

  testWidgets('CustomAppBar shows a back button and pops if Navigator can pop', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        onGenerateRoute: (settings) {
          if (settings.name == '/second') {
            return MaterialPageRoute(
              builder: (context) => const Scaffold(
                appBar: CustomAppBar(title: 'Second Screen'),
              ),
            );
          }
          return MaterialPageRoute(
            builder: (context) => Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/second'),
                  child: const Text('Go'),
                ),
              ),
            ),
          );
        },
      ),
    );

    // Navigate to second screen
    await tester.tap(find.text('Go'));
    await tester.pumpAndSettle();

    // Verify second screen CustomAppBar shows back button
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);

    // Tap back button and verify pop occurs
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    expect(find.text('Second Screen'), findsNothing);
  });
}
