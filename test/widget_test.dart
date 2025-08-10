import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:task_flutter_forge/main.dart';

void main() {
  testWidgets('App initializes correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TaskForgeApp());

    // Verify that the app loads with a loading screen initially
    expect(find.byType(CupertinoActivityIndicator), findsAtLeastNWidgets(1));
  });
}
