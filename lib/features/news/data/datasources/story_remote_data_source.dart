import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/story_model.dart';

class StoryRemoteDataSource {
  StoryRemoteDataSource(this._client);

  final http.Client _client;

  static const _base = 'https://hacker-news.firebaseio.com/v0';

  Future<List<int>> fetchTopStoryIds() async {
    final response = await _client.get(Uri.parse('$_base/topstories.json'));
    if (response.statusCode != 200) {
      throw Exception('failed to load top stories');
    }
    return (jsonDecode(response.body) as List).cast<int>();
  }

  Future<StoryModel> fetchStory(int id) async {
    final response = await _client.get(Uri.parse('$_base/item/$id.json'));
    if (response.statusCode != 200) {
      throw Exception('failed to load story $id');
    }
    return StoryModel.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
    );
  }
}
