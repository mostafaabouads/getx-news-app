import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../domain/repositories/stories_repository.dart';
import '../data/datasources/story_remote_data_source.dart';
import '../data/repositories/stories_repository_impl.dart';
import 'top_stories_controller.dart';

class NewsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<StoriesRepository>(
      StoriesRepositoryImpl(StoryRemoteDataSource(http.Client())),
    );
    Get.put(TopStoriesController(Get.find()));
  }
}
