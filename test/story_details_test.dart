import 'package:codivex_news/app/translations.dart';
import 'package:codivex_news/features/news/domain/entities/story.dart';
import 'package:codivex_news/features/news/presentation/story_details_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('details page shows the story fields', (tester) async {
    final story = Story(
      id: 1,
      title: 'a great story',
      by: 'adam',
      score: 42,
      time: DateTime(2026, 1, 5),
      commentCount: 7,
      url: 'https://example.com',
    );

    await tester.pumpWidget(
      GetMaterialApp(
        translations: AppTranslations(),
        locale: const Locale('en', 'US'),
        home: StoryDetailsView(story: story),
      ),
    );

    expect(find.text('a great story'), findsOneWidget);
    expect(find.text('by adam'), findsOneWidget);
    expect(find.text('42 points, 7 comments'), findsOneWidget);
    expect(find.text('posted 5/1/2026'), findsOneWidget);
    expect(find.text('https://example.com'), findsOneWidget);
  });
}
