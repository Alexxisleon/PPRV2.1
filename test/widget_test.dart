import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:prvp2_1/main.dart';

void main() {
  testWidgets('renders Instagram inspired home feed', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const InstagramFeedApp());

    expect(find.text('Instagram'), findsOneWidget);
    expect(find.byKey(const Key('stories_list')), findsOneWidget);
    expect(find.byKey(const Key('posts_list')), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsWidgets);
    expect(find.byIcon(Icons.search), findsOneWidget);
    expect(find.byIcon(Icons.home_filled), findsOneWidget);
  });

  testWidgets('allows liking and selecting profile nav', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const InstagramFeedApp());

    await tester.ensureVisible(find.byKey(const Key('like_button_0')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('like_button_0')));
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.byKey(const Key('profile_nav_item')));
    await tester.pump();

    final profileContainer = tester.widget<Container>(
      find.byKey(const Key('profile_nav_container')),
    );
    final decoration = profileContainer.decoration! as BoxDecoration;

    expect(decoration.border, isNotNull);
    expect(decoration.border!.top.color, Colors.black);
  });
}
