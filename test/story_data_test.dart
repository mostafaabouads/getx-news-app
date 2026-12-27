import 'dart:convert';

import 'package:codivex_news/features/news/data/datasources/story_remote_data_source.dart';
import 'package:codivex_news/features/news/data/repositories/stories_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('fetchTopStoryIds returns the ids from the API', () async {
    final client = MockClient((request) async {
      expect(request.url.path, '/v0/topstories.json');
      return http.Response('[1, 2, 3]', 200);
    });

    final dataSource = StoryRemoteDataSource(client);

    expect(await dataSource.fetchTopStoryIds(), [1, 2, 3]);
  });

  test('fetchStory parses the item response', () async {
    final client = MockClient((request) async {
      expect(request.url.path, '/v0/item/7.json');
      return http.Response(
        jsonEncode({
          'id': 7,
          'title': 'example',
          'by': 'adam',
          'score': 3,
          'time': 1796763512,
          'descendants': 4,
          'url': 'https://example.com',
        }),
        200,
      );
    });

    final story = await StoryRemoteDataSource(client).fetchStory(7);

    expect(story.id, 7);
    expect(story.commentCount, 4);
  });

  test('repository fetches details for the first ids only', () async {
    final client = MockClient((request) async {
      if (request.url.path == '/v0/topstories.json') {
        return http.Response('[1, 2, 3, 4]', 200);
      }
      final id = int.parse(request.url.pathSegments[2].split('.').first);
      return http.Response(
        jsonEncode({
          'id': id,
          'title': 'story $id',
          'by': 'adam',
          'score': id,
          'time': 1796763512,
        }),
        200,
      );
    });

    final repository = StoriesRepositoryImpl(StoryRemoteDataSource(client));
    final stories = await repository.getTopStories(count: 2);

    expect(stories.map((s) => s.id), [1, 2]);
    expect(stories.first.title, 'story 1');
  });
}
