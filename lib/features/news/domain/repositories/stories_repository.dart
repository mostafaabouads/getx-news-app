import '../entities/story.dart';

abstract class StoriesRepository {
  Future<List<Story>> getTopStories({int count = 10});
}
