import 'package:codivex_news/features/news/domain/entities/story.dart';
import 'package:codivex_news/features/news/domain/repositories/stories_repository.dart';
import 'package:codivex_news/features/news/presentation/top_stories_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

class _FakeStoriesRepository implements StoriesRepository {
  _FakeStoriesRepository({this.fail = false});

  bool fail;

  @override
  Future<List<Story>> getTopStories({int count = 10}) async {
    if (fail) {
      throw Exception('offline');
    }
    return [
      Story(
        id: 1,
        title: 'first story',
        by: 'adam',
        score: 42,
        time: DateTime.fromMillisecondsSinceEpoch(1796763512 * 1000),
        commentCount: 7,
      ),
    ];
  }
}

void main() {
  tearDown(Get.reset);

  test('controller loads stories on init', () async {
    final controller = TopStoriesController(_FakeStoriesRepository());
    Get.put(controller);

    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(controller.isLoading.value, false);
    expect(controller.stories.single.title, 'first story');
    expect(controller.error.value, isNull);
  });

  test('controller exposes an error message on failure', () async {
    final controller = TopStoriesController(_FakeStoriesRepository(fail: true));
    Get.put(controller);

    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(controller.stories, isEmpty);
    expect(controller.error.value, isNotNull);
  });

  testWidgets('a failed refresh keeps the loaded stories', (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: Scaffold()));
    final repository = _FakeStoriesRepository();
    final controller = TopStoriesController(repository);
    Get.put(controller);
    await tester.pump(const Duration(milliseconds: 50));

    repository.fail = true;
    await controller.fetchTopStories();
    await tester.pump();

    expect(controller.stories.single.title, 'first story');
    expect(controller.error.value, isNull);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });
}
