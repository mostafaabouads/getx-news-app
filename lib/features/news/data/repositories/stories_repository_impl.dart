import '../../domain/entities/story.dart';
import '../../domain/repositories/stories_repository.dart';
import '../datasources/story_remote_data_source.dart';

class StoriesRepositoryImpl implements StoriesRepository {
  StoriesRepositoryImpl(this._remote);

  final StoryRemoteDataSource _remote;

  @override
  Future<List<Story>> getTopStories({int count = 10}) async {
    final ids = await _remote.fetchTopStoryIds();
    return Future.wait(ids.take(count).map(_remote.fetchStory));
  }
}
