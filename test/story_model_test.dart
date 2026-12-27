import 'dart:convert';
import 'dart:io';

import 'package:codivex_news/features/news/data/models/story_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fromJson parses a real API response', () {
    final json = jsonDecode(
      File('test/fixtures/story.json').readAsStringSync(),
    ) as Map<String, dynamic>;

    final story = StoryModel.fromJson(json);

    expect(story.id, 50814491);
    expect(story.title, 'After the Lead Detonation in Iowa');
    expect(story.by, 'maxall4');
    expect(story.score, 246);
    expect(story.commentCount, 139);
    expect(
      story.url,
      'https://www.science.org/content/blog-post/after-lead-detonation-iowa',
    );
    expect(
      story.time,
      DateTime.fromMillisecondsSinceEpoch(1796763512 * 1000),
    );
  });

  test('fromJson tolerates a story without url or comments', () {
    final story = StoryModel.fromJson(const {
      'id': 1,
      'title': 'Ask HN: example',
      'by': 'adam',
      'score': 2,
      'time': 1796763512,
      'type': 'story',
    });

    expect(story.url, isNull);
    expect(story.commentCount, 0);
  });
}
